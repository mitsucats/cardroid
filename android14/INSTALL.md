# Installation

🇬🇧 English below · 🇩🇪 Deutsch weiter unten

## English

### 1. What you need
See the hardware list in the [README](../README.md#hardware). Disable the PIN on your SIM card first (put it into a phone, *Settings → SIM → SIM PIN off*).

### 2. Flash
1. Download `cardroid-android14-*.img.xz` from the latest [release](../../../releases/latest).
2. Open **Raspberry Pi Imager** → *Choose OS* → *Use custom* → select the file → choose the microSD card → *Write*.
   (balenaEtcher works the same way.)

### 3. Assemble
1. Plug the SIM7600E‑H HAT onto the Pi.
2. Insert the SIM card into the HAT.
3. Connect the antennas: **LTE → MAIN**, **LTE → AUX**, **GPS → GNSS**.
4. Insert the microSD card and power the Pi (USB‑C, 5 V / 3 A or more).

### 4. First start
The first start takes several minutes – Android sets itself up and restarts once. That's normal.

### 5. Connect the Tesla
1. Tesla: *Controls → Wi‑Fi* → connect to **CarDroid_…** (password: see release notes).
2. Open the browser and enter **`https://cardroid.mitsuworks.com`**.
3. Tap the star to save it as a favourite.

### Troubleshooting
| Problem | Solution |
|---|---|
| Page shows an old version / “Connection lost” | Tesla browser → clear cache and site data, open the address again |
| Certificate warning | use the fallback `https://104.248.101.213` → *Advanced → Proceed* |
| Slow mobile data, download slower than upload | connect the second LTE antenna to **AUX** |
| Pi restarts in the car / devices on the Pi drop out | use a stronger power supply; some car USB ports deliver too little |
| No mobile data at all | SIM PIN still active, or no data plan |

---

## Deutsch

### 1. Was du brauchst
Hardware‑Liste siehe [README](../README.de.md#hardware). Vorher die PIN der SIM‑Karte ausschalten (SIM ins Handy, *Einstellungen → SIM → SIM‑PIN aus*).

### 2. Flashen
1. `cardroid-android14-*.img.xz` aus dem neuesten [Release](../../../releases/latest) herunterladen.
2. **Raspberry Pi Imager** öffnen → *OS wählen* → *Eigenes Image* → Datei wählen → microSD‑Karte wählen → *Schreiben*.
   (balenaEtcher geht genauso.)

### 3. Zusammenbauen
1. SIM7600E‑H‑HAT auf den Pi stecken.
2. SIM‑Karte in den HAT stecken.
3. Antennen anschließen: **LTE → MAIN**, **LTE → AUX**, **GPS → GNSS**.
4. microSD‑Karte einstecken, Pi mit Strom versorgen (USB‑C, mindestens 5 V / 3 A).

### 4. Erster Start
Der erste Start dauert einige Minuten – Android richtet sich ein und startet einmal neu. Das ist normal.

### 5. Tesla verbinden
1. Tesla: *Fahrzeug → WLAN* → mit **CarDroid_…** verbinden (Passwort: siehe Release‑Hinweise).
2. Browser öffnen und **`https://cardroid.mitsuworks.com`** eingeben.
3. Mit dem Stern als Favorit speichern.

### Wenn etwas nicht klappt
| Problem | Lösung |
|---|---|
| Alte Seite / „Connection lost“ | Tesla‑Browser → Cache und Websitedaten löschen, Adresse neu öffnen |
| Zertifikatswarnung | Notweg `https://104.248.101.213` → *Erweitert → Weiter* |
| LTE langsam, Download langsamer als Upload | zweite LTE‑Antenne an **AUX** anschließen |
| Pi startet im Auto neu / Geräte am Pi brechen ab | stärkeres Netzteil; manche USB‑Buchsen im Auto liefern zu wenig |
| Gar kein mobiles Internet | SIM‑PIN noch aktiv oder kein Datentarif |
