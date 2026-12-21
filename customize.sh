#!/system/bin/sh
API=$(getprop ro.build.version.sdk)
case "$API" in
  ''|*[!0-9]*) API=0 ;;
esac
if [ "$API" -lt 29 ]; then
  abort "Umbral exige Android 10 ou superior."
fi
ui_print "Umbral r1.1"
ui_print "Preto AMOLED no sistema inteiro."
ui_print "Reinicie depois de instalar."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
