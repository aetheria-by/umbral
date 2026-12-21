#!/system/bin/sh
MODDIR=${0%/*}
. "$MODDIR/common.sh"
if [ -f "$STATE" ]; then
  remove_umbral
  echo "Umbral desligado. Reinicie para o force-dark sair de todos os aplicativos."
else
  apply_umbral
  echo "Umbral ligado."
fi
