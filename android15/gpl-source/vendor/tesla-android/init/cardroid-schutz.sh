#!/system/bin/sh
# CARDROID_SCHUTZ: interne Dienste nur ueber localhost erreichba
# CARDROID_PFADE: feste Pfade, weil /vendor/bin/sh beim Start nur /vendor/bin findet
for T in /system/bin/iptables /system/bin/ip6tables; do
  $T -w -N cardroid_in 2>/dev/null
  $T -w -F cardroid_in
  $T -w -A cardroid_in -i lo -j RETURN
  for P in 8080 8081 9090 9091 9998 9999; do
    $T -w -A cardroid_in -p tcp --dport $P -j DROP
  done
  $T -w -C INPUT -j cardroid_in 2>/dev/null || $T -w -I INPUT 1 -j cardroid_in
done
log -t cardroid-schutz "Firewall aktiv"
# Hinweis, solange das WLAN-Passwort noch der Standard ist
sleep 30
X=/data/misc/apexdata/com.android.wifi/WifiConfigStoreSoftAp.xml
if grep -q '>changeit<' "$X" 2>/dev/null; then
  /system/xbin/su 2000 /system/bin/cmd notification post -S bigtext -t "CarDroid: WLAN-Passwort aendern" cardroid_pw \
  "Dein WLAN-Passwort ist noch 'changeit'. Bitte aendern: Einstellungen > Netzwerk & Internet > Hotspot & Tethering > WLAN-Hotspot. / Please change your Wi-Fi password." >/dev/null 2>&1
fi
