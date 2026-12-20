<p align="center">
  <img src="docs/img/banner.jpg" alt="CarDroid" width="100%">
</p>

<h1 align="center">CarDroid</h1>
<p align="center"><b>Android 14 für einen Raspberry Pi im Auto – angezeigt im Browser deines Tesla, mit eigenem LTE, GPS und Ton.</b></p>
<p align="center"><a href="README.md">🇬🇧 English version</a> · <a href="https://mitsuworks.com/cardroid/">Website</a></p>

---

> **Kein offizielles Tesla‑Produkt.** CarDroid ist ein privates Hobby‑Projekt und steht in keiner Verbindung zu Tesla, Inc. oder dem Tesla‑Android‑Projekt. Am Fahrzeug wird nichts verändert – CarDroid nutzt nur den normalen Browser im Auto.

## Was ist CarDroid?

CarDroid macht aus einem Raspberry Pi 4 mit 4G‑HAT ein Android‑System für das Display deines Tesla. Der Pi läuft mit Android 14, öffnet ein eigenes WLAN für das Auto und überträgt Bild, Touch und Ton in den Tesla‑Browser.

| | |
|---|---|
| 📶 **Eigenes LTE** | über den Waveshare SIM7600E‑H 4G HAT und deine eigene SIM‑Karte |
| 🛰️ **GPS** | der GPS‑Empfänger des Modems liefert den Standort an Android – Navi‑Apps funktionieren |
| 🔊 **Ton** | Musik und Navi‑Ansagen über die Lautsprecher im Auto, ohne Bluetooth |
| 👆 **Touch** | Android direkt auf dem Display bedienen |
| 🔒 **https** | echtes Zertifikat, erneuert sich automatisch, ohne neues Flashen |
| 🧩 **Offen** | alle Änderungen des Projekts liegen hier unter GPL‑3.0 |

## Hardware

- Raspberry Pi 4 (4 GB oder 8 GB)
- Waveshare SIM7600E‑H 4G HAT
- **2× LTE‑Antenne** (MAIN + AUX – beide nötig für vollen Download) und **1× GPS‑Antenne** (GNSS)
- microSD‑Karte, mindestens 16 GB, empfohlen 32 GB A1/A2
- SIM‑Karte mit Datentarif, PIN‑Abfrage aus
- USB‑C‑Netzteil, mindestens 5 V / 3 A

Kein Löten nötig.

## Schnellstart

1. Neuestes Image unter [Releases](../../releases/latest) herunterladen.
2. Mit Raspberry Pi Imager oder balenaEtcher auf die microSD‑Karte schreiben.
3. HAT, Antennen und SIM einsetzen, Pi im Auto mit Strom versorgen.
4. Ersten Start abwarten (einige Minuten, er startet einmal neu), dann den Tesla mit dem WLAN **CarDroid_…** verbinden.
5. Im Tesla‑Browser **`https://cardroid.mitsuworks.com`** öffnen und als Favorit speichern.

Notweg ohne Zertifikat: `https://104.248.101.213` öffnen und einmal *Erweitert → Weiter* wählen.
Hängt eine alte Seite? Im Tesla‑Browser Cache und Websitedaten löschen.

Ausführliche Anleitung: [android14/INSTALL.md](android14/INSTALL.md)

## Aufbau des Repos

| Ordner | Inhalt |
|---|---|
| `android14/gpl-source/` | Quellcode der geänderten Tesla‑Android‑Dateien (GPL‑3.0), dazu `BASIS.txt` mit den genauen Original‑Ständen |
| `docs/` | Installationsanleitung |


## Google‑Apps

Das Image enthält den Google Play Store und die Play‑Dienste, damit du deine Apps wie gewohnt installieren kannst. Sie gehören Google und stehen nicht unter der Lizenz von CarDroid. Weitere Apps (Maps, YouTube …) installierst du nach dem ersten Start selbst aus dem Play Store.

## Danke an

- [Tesla Android](https://teslaandroid.com) ([GitHub](https://github.com/tesla-android)) – GPL‑3.0
- [Android Open Source Project](https://source.android.com) – Apache 2.0
- [GloDroid](https://github.com/GloDroidCommunity) – Android für den Raspberry Pi
- Linux‑Kernel – GPL‑2.0

Siehe [NOTICE.md](NOTICE.md).

## Lizenz

Die eigene Arbeit von CarDroid steht unter der **GNU General Public License v3.0** – siehe [LICENSE](LICENSE). Fremde Bestandteile behalten ihre eigenen Lizenzen.

## Unterstützen

CarDroid ist und bleibt kostenlos. Wer Danke sagen möchte, findet auf der [Website](https://mitsuworks.com/cardroid/#spenden) einen freiwilligen Spenden‑Button.

## Sicherheit

Bediene das Display nur so, wie es die Verkehrsregeln erlauben. Videos und längere Eingaben nur im Stand oder durch Mitfahrende. Nutzung auf eigene Verantwortung.

## Android 14 / Android 15

- **Android 14**: [android14/](android14/) – Releases `a14-v…`
- **Android 15**: [android15/](android15/) – kommt bald
