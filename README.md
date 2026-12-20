<p align="center">
  <img src="docs/img/banner.jpg" alt="CarDroid" width="100%">
</p>

<h1 align="center">CarDroid</h1>
<p align="center"><b>Android 14 for a Raspberry Pi in your car – shown in your Tesla's browser, with its own LTE, GPS and sound.</b></p>
<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue" alt="GPL-3.0"></a>
  <img src="https://img.shields.io/badge/Android-14-3ddc84" alt="Android 14">
  <img src="https://img.shields.io/badge/Raspberry%20Pi-4-c51a4a" alt="Raspberry Pi 4">
  <img src="https://img.shields.io/badge/modem-SIM7600E--H-555" alt="SIM7600E-H">
</p>
<p align="center"><a href="README.de.md">🇩🇪 Deutsche Version</a> · <a href="https://mitsuworks.com/cardroid/">Website</a></p>

---

> **Not an official Tesla product.** CarDroid is a private hobby project and is not affiliated with, endorsed by or connected to Tesla, Inc. or the Tesla Android project. Nothing on the vehicle is modified – CarDroid only uses the car's regular web browser.

## What it is

CarDroid turns a Raspberry Pi 4 with a 4G HAT into an Android head unit for your Tesla's screen. The Pi runs Android 14, opens its own Wi‑Fi for the car and streams its screen, touch and audio to the Tesla browser.

| | |
|---|---|
| 📶 **Own LTE** | via the Waveshare SIM7600E‑H 4G HAT and your own SIM card |
| 🛰️ **GPS** | the modem's GNSS feeds Android's location – navigation apps work |
| 🔊 **Sound** | music and voice guidance through the car speakers, no Bluetooth needed |
| 👆 **Touch** | use Android directly on the car display |
| 🔒 **https** | real certificate that renews itself automatically, no re‑flashing |
| 🧩 **Open** | all project changes are published here under GPL‑3.0 |

## Hardware

- Raspberry Pi 4 (4 GB or 8 GB)
- Waveshare SIM7600E‑H 4G HAT
- **2× LTE antenna** (MAIN + AUX – both are needed for full download speed) and **1× GPS antenna** (GNSS)
- microSD card, 16 GB minimum, 32 GB A1/A2 recommended
- SIM card with data plan, PIN disabled
- USB‑C power supply, 5 V / 3 A or more

No soldering required.

## Quick start

1. Download the latest image from [Releases](../../releases/latest).
2. Flash it to the microSD card with Raspberry Pi Imager or balenaEtcher.
3. Fit the HAT, antennas and SIM; power the Pi in the car.
4. Wait for the first boot (a few minutes, it restarts once), then connect the Tesla to the Wi‑Fi **CarDroid_…**.
5. Open **`https://cardroid.mitsuworks.com`** in the Tesla browser and save it as a favourite.

Fallback without certificate: open `https://104.248.101.213` and choose *Advanced → Proceed* once.
Stuck on an old page? Clear cache and site data in the Tesla browser.

Full guide: [android14/INSTALL.md](android14/INSTALL.md)

## Repository layout

| Folder | Content |
|---|---|
| `android14/gpl-source/` | source code of the modified Tesla Android files (GPL‑3.0), plus `BASIS.txt` with the exact original versions |
| `docs/` | installation guide |


## Google apps

The image includes the Google Play Store and Play services so you can install your apps as usual. They belong to Google and are not covered by the CarDroid licence. Further apps (Maps, YouTube …) you install yourself from the Play Store after the first start.

## Credits

CarDroid stands on the shoulders of:

- [Tesla Android](https://teslaandroid.com) ([GitHub](https://github.com/tesla-android)) – GPL‑3.0
- [Android Open Source Project](https://source.android.com) – Apache 2.0
- [GloDroid](https://github.com/GloDroidCommunity) – Android for the Raspberry Pi
- Linux kernel – GPL‑2.0

See [NOTICE.md](NOTICE.md).

## License

CarDroid's own work is licensed under the **GNU General Public License v3.0** – see [LICENSE](LICENSE). Third‑party components keep their own licenses.

## Support the project

CarDroid is and stays free. If you'd like to say thanks, there is an optional donation button on the [website](https://mitsuworks.com/cardroid/#spenden).

## Safety

Only operate the display as traffic laws allow. Watch videos or type longer input only while parked or let a passenger do it. Use at your own risk.

## Android 14 / Android 15

- **Android 14**: [android14/](android14/) – releases `a14-v…`
- **Android 15**: [android15/](android15/) – coming soon
