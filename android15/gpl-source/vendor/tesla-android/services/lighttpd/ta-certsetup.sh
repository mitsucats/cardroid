#!/system/bin/sh
# CarDroid: Zertifikat fuer lighttpd (cardroid.mitsuworks.com).
# Liegt in /data eine andere Fassung als im Image (z. B. nach einem Update), die aus dem Image nehmen.
V=/vendor/tesla-android/lighttpd/certificates
D=/data/vendor/tesla-android/lighttpd/certificates
for s in cardroid.mitsuworks.com; do
  mkdir -p "$D/$s"
  if ! cmp -s "$V/$s/fullchain.pem" "$D/$s/fullchain.pem" || [ ! -s "$D/$s/privkey.pem" ]; then
    cp "$V/$s/fullchain.pem" "$D/$s/fullchain.pem"
    cp "$V/$s/privkey.pem" "$D/$s/privkey.pem"
  fi
  chmod 644 "$D/$s/fullchain.pem"
  chmod 600 "$D/$s/privkey.pem"
done
