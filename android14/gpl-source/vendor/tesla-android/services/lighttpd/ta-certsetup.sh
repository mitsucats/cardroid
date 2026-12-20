#!/system/bin/sh
# Zertifikate fuer lighttpd: liegen sie noch nicht in /data, die eingebauten nehmen.
# Neuere Zertifikate kommen per adb nach /data (cert_erneuern.sh) - ohne neuen Build.
V=/vendor/tesla-android/lighttpd/certificates
D=/data/vendor/tesla-android/lighttpd/certificates
for s in $CARDROID_KEINE; do
  mkdir -p "$D/$s"
  if [ ! -s "$D/$s/fullchain.pem" ] || [ ! -s "$D/$s/privkey.pem" ]; then
    cp "$V/$s/fullchain.pem" "$D/$s/fullchain.pem"
    cp "$V/$s/privkey.pem" "$D/$s/privkey.pem"
  fi
  chmod 644 "$D/$s/fullchain.pem"
  chmod 600 "$D/$s/privkey.pem"
done
/vendor/bin/sh /vendor/bin/ta-cardroidcert.sh start
