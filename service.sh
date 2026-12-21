#!/system/bin/sh
MODDIR=${0%/*}
. "$MODDIR/common.sh"
COUNT=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$COUNT" -lt 150 ]; do
  sleep 2
  COUNT=$((COUNT + 1))
done
apply_umbral
