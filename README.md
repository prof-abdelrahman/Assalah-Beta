# Assalah (الصلاة): beta

Prayer times, athan, iqamah countdown and qibla for the Linux desktop, in 37 languages. This is a test version: please check the times against your mosque.

## Install

It needs **Ubuntu 24.10, Debian 13 or Fedora 41 or newer**, or an up-to-date **Arch Linux** or **openSUSE Tumbleweed**. Ubuntu 24.04 and Linux Mint 22 are too old.

Ubuntu and Debian:

```sh
wget -qO- https://prof-abdelrahman.github.io/Assalah-Beta/setup.sh | sudo sh
```

Fedora, Arch and openSUSE:

```sh
curl -fsSL https://prof-abdelrahman.github.io/Assalah-Beta/setup.sh | sudo sh
```

[The script](https://prof-abdelrahman.github.io/Assalah-Beta/setup.sh) adds the signed beta repository to your package manager and installs `assalah`. Then open **Assalah** from your apps. It starts at login from then on, as it must be running to play the athan; Settings can turn that off. On GNOME outside Ubuntu, the top-bar icon needs the [AppIndicator extension](https://extensions.gnome.org/extension/615/appindicator-support/).

### By hand, on Ubuntu and Debian

```sh
sudo wget -O /etc/apt/keyrings/assalah-beta.asc https://prof-abdelrahman.github.io/Assalah-Beta/key.asc
echo "deb [signed-by=/etc/apt/keyrings/assalah-beta.asc] https://prof-abdelrahman.github.io/Assalah-Beta/deb/ ./" | sudo tee /etc/apt/sources.list.d/assalah-beta.list
sudo apt update
sudo apt install assalah
```

## Features

- **Countdown** to the next prayer, in the app and in the top bar. The top bar adds seconds from the early alert until the iqamah.
- **− and +** tell you where you are: − counts down to the athan, + counts down from the athan to the iqamah.
- **Athan** at each prayer, with 14 recordings to choose from or your own audio file. You can use one for all prayers or a different one for each.
- **Early alert** 0 to 180 minutes before each prayer. It can play "حي على الصلاة" from the recording you choose.
- **Iqamah countdown** after each athan, with your own minutes for each prayer.
- **Daily times** with the Hijri date, for any day you pick from the calendar.
- **Your own reminders** before or after any prayer, daily or on one weekday.
- **Other cities** and their prayer times.
- **Qibla** direction, and how far to turn from the sun.
- **Times to match your mosque**: 15 calculation methods, standard or Hanafi asr, and a correction in minutes for each prayer.
- **Photo themes** of Makkah, Madinah and Al-Aqsa, or your own picture.
- **37 languages**, and 12- or 24-hour time.
- **No music or other tones**: the athan is the only sound.
- **Works offline**, without an account or ads.

## Screenshots

From the early alert until the athan the countdown has a **−**, and from the athan until the iqamah a **+**:

| Before the athan (−) | After the athan, until the iqamah (+) |
|:---:|:---:|
| <img src="screenshots/topbar-before.webp" alt="Top bar: Maghrib −0:09:10" width="200"><br>Top bar | <img src="screenshots/topbar-after.webp" alt="Top bar: Iqamah +0:07:10" width="200"><br>Top bar |
| <img src="screenshots/before.webp" alt="The app counting down to Maghrib with a minus" width="240"><br>App | <img src="screenshots/after.webp" alt="The app counting down to the iqamah with a plus" width="240"><br>App |

| | | |
|:---:|:---:|:---:|
| <img src="screenshots/daily.webp" alt="The day's times" width="240"><br>The day's times | <img src="screenshots/alerts.webp" alt="Alerts for each prayer" width="240"><br>Alerts for each prayer | <img src="screenshots/settings.webp" alt="Settings and themes" width="240"><br>Settings and themes |
| <img src="screenshots/arabic.webp" alt="In Arabic" width="240"><br>In Arabic | <img src="screenshots/cities.webp" alt="Other cities" width="240"><br>Other cities | <img src="screenshots/qibla.webp" alt="Qibla" width="240"><br>Qibla |

## Update

New betas install themselves within a few hours of coming out, and the app then restarts on its own when you are not using it. Only Assalah is updated, by `assalah-update.timer`. **About Assalah** in the menu shows your version, and [Releases](https://github.com/prof-abdelrahman/Assalah-Beta/releases) lists what changed.

To update right away, or on a system without systemd or an image-based one such as Fedora Silverblue, use your normal system updates:

| System | Command |
|---|---|
| Ubuntu, Debian | `sudo apt update && sudo apt upgrade` |
| Fedora | `sudo dnf upgrade --refresh` |
| Arch | `sudo pacman -Syu` |
| openSUSE | `sudo zypper dup` |

To turn automatic updates off: `sudo systemctl mask --now assalah-update.timer`. Use `unmask` to turn them on again.

## Report a problem

[Open an issue](https://github.com/prof-abdelrahman/Assalah-Beta/issues/new) with your version, your system, your city, and what happened. Issues are public. For wrong times, add the calculation method and the time you expected.

## Remove

```sh
curl -fsSL https://prof-abdelrahman.github.io/Assalah-Beta/setup.sh | sudo sh -s -- --remove
```

Without curl, use `wget -qO-` in place of `curl -fsSL`.

## Privacy

Times are calculated on your computer. The app itself goes online only to look for a new version once a day, which you can turn off in Settings. The automatic updates look for a new beta every few hours. If you choose Use My Current Location, your system's location service finds it, and that may go online. Your settings stay on your computer.

## Credits

Athan: [The Adhan, Aaqib Azeez](https://commons.wikimedia.org/wiki/File:The_Adhan_-_Muslim_Call_to_Prayer_-_Aaqib_Azeez.mp3), CC0. The recordings in `sounds/athans/`, and the calls cut from them in `calls/`, come from [abodehq/Athan-MP3](https://github.com/abodehq/Athan-MP3), and are included with permission. Hijri month lengths: Umm al-Qura calendar data from ICU.

Theme photos, cropped and resized (the CC BY-SA 4.0 licence also covers our versions of the photos under it):

- Makkah: [The Kaaba during Hajj](https://commons.wikimedia.org/wiki/File:The_Kaaba_during_Hajj_-_edited.jpg), Adli Wahid, edited by Basile Morin, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
- Madinah: [Green Dome at the Prophet's Mosque](https://commons.wikimedia.org/wiki/File:Close-up_shot_of_the_Green_Dome_at_The_Prophet%27s_Mosque_(Al_Masjid-e-Nabawi).jpg), TheHadiRahim, CC0.
- Al-Aqsa: [Al-Aqsa Mosque](https://commons.wikimedia.org/wiki/File:Jerusalem-2013-Al-Aqsa_Mosque_04.jpg), Andrew Shiva / Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
- Makkah 2: [Golden Door of the Kaaba](https://www.pexels.com/photo/golden-door-of-the-kaaba-in-makkah-during-pilgrimage-36995143/), Afiography, [Pexels licence](https://www.pexels.com/license/).
- Madinah 2: [Masjid an-Nabawi with Clear Blue Sky](https://www.pexels.com/photo/masjid-an-nabawi-with-clear-blue-sky-34987522/), Fahad Puthawala, [Pexels licence](https://www.pexels.com/license/).
- Al-Aqsa 2: [aerial view from the south](https://commons.wikimedia.org/wiki/File:Jerusalem-2013(2)-Aerial-Temple_Mount-(south_exposure).jpg), Andrew Shiva / Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
