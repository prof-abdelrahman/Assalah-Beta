#!/bin/sh
# Adds the Assalah beta repository and installs the app. Later betas are then
# installed by themselves, by assalah-update.timer. Remove everything again with: setup.sh --remove
set -eu

url=${ASSALAH_URL:-https://prof-abdelrahman.github.io/Assalah-Beta/}
fingerprint=C128C405A0BA7C557C9A6AD9D2D76A22634E4852
apt_key=/etc/apt/keyrings/assalah-beta.asc
apt_list=/etc/apt/sources.list.d/assalah-beta.list

say() { printf '%s\n' "$*"; }
fail() { say "$*" >&2; exit 1; }
fetch() {
    if command -v curl >/dev/null; then curl -fsSL "$1"; else wget -qO- "$1"; fi
}
too_old() {
    remove_repo
    fail "Assalah could not be installed. It needs Ubuntu 24.10, Debian 13, Fedora 41 or newer, or an up-to-date Arch Linux or openSUSE Tumbleweed."
}

remove_repo() {
    rm -f "$apt_key" "$apt_list" /etc/yum.repos.d/assalah-beta.repo /etc/zypp/repos.d/assalah-beta.repo
    if [ -f /etc/pacman.conf ]; then
        sed -i '/^# Assalah beta$/,/^# End of Assalah beta$/d' /etc/pacman.conf
    fi
}

# Automatic updates need systemd. Without it, the app tells of new betas.
timer() {
    [ -d /run/systemd/system ] || return 0
    systemctl daemon-reload || true
    systemctl "$1" assalah-update.timer 2>/dev/null || true
}

rpm_repo() {
    rpm --import "$key"
    cat > "$1/assalah-beta.repo" <<EOF
[assalah-beta]
name=Assalah beta
baseurl=${url}rpm/
enabled=1
autorefresh=1
metadata_expire=6h
gpgcheck=1
repo_gpgcheck=1
gpgkey=${url}key.asc
EOF
}

main() {
    [ "$(id -u)" = 0 ] || fail "Please run this with sudo."
    if command -v pacman >/dev/null; then tool=pacman
    elif command -v zypper >/dev/null; then tool=zypper
    elif [ -e /run/ostree-booted ] && command -v rpm-ostree >/dev/null; then tool=rpm-ostree
    elif command -v dnf >/dev/null; then tool=dnf
    elif command -v apt-get >/dev/null; then tool=apt
    else fail "This needs apt, dnf, zypper or pacman."
    fi

    if [ "${1:-}" = --remove ]; then
        timer stop
        case $tool in
            pacman) pacman -R --noconfirm assalah || true ;;
            zypper) zypper --non-interactive remove assalah || true ;;
            rpm-ostree) rpm-ostree uninstall assalah || true ;;
            dnf) dnf remove -y assalah || true ;;
            apt) apt-get remove -y assalah || true ;;
        esac
        remove_repo
        say "Assalah and its beta repository were removed. Your settings are still in ~/.config/assalah."
        exit 0
    fi

    key=$(mktemp)
    trap 'rm -f "$key"' EXIT
    fetch "${url}key.asc" > "$key" || fail "Could not download ${url}key.asc"
    case $tool in
    apt)
        mkdir -p /etc/apt/keyrings
        install -m 644 "$key" "$apt_key"
        echo "deb [signed-by=$apt_key] ${url}deb/ ./" > "$apt_list"
        apt-get update
        apt-get install -y assalah || too_old
        update="sudo apt update && sudo apt upgrade" ;;
    dnf)
        rpm_repo /etc/yum.repos.d
        dnf install -y --refresh assalah || too_old
        update="sudo dnf upgrade --refresh" ;;
    rpm-ostree)
        rpm_repo /etc/yum.repos.d
        rpm-ostree install assalah || too_old
        update="rpm-ostree upgrade, then restart. Restart now to finish installing" ;;
    zypper)
        rpm_repo /etc/zypp/repos.d
        zypper --non-interactive --gpg-auto-import-keys refresh assalah-beta
        zypper --non-interactive install assalah || too_old
        update="sudo zypper dup" ;;
    pacman)
        pacman-key --add "$key"
        pacman-key --lsign-key "$fingerprint"
        remove_repo
        printf '# Assalah beta\n[assalah-beta]\nServer = %sarch\n# End of Assalah beta\n' "$url" >> /etc/pacman.conf
        # Arch only supports full upgrades, so let the user confirm this one.
        if [ -n "${ASSALAH_YES:-}" ]; then
            pacman -Syu --noconfirm assalah
        else
            pacman -Syu assalah < /dev/tty
        fi
        update="sudo pacman -Syu" ;;
    esac
    say ""
    say "Assalah is installed. Open it from your apps; it then also starts at login."
    if [ "$tool" != rpm-ostree ] && [ -d /run/systemd/system ]; then
        timer start
        say "New betas install themselves, within a few hours of coming out."
    else
        say "New betas come with your system updates: $update"
    fi
}

# In a function, so that a download cut short runs nothing.
main "$@"
