#!/system/bin/sh
MODDIR=${0%/*}
. "$MODDIR/common.sh"
remove_umbral
rm -f "$BACKUP"
