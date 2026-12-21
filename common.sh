MODDIR=${0%/*}
LOG="$MODDIR/umbral.log"
BACKUP=/data/adb/umbral-backup
STATE="$MODDIR/.applied"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> "$LOG"
}

backup_once() {
  if [ ! -f "$BACKUP" ]; then
    settings get secure ui_night_mode > "$BACKUP" 2>/dev/null
    log "backup ui_night_mode=$(cat "$BACKUP" 2>/dev/null)"
  fi
}

apply_umbral() {
  backup_once
  setprop debug.hwui.force_dark true
  cmd uimode night yes >/dev/null 2>&1
  settings put secure ui_night_mode 2 >/dev/null 2>&1
  if service call SurfaceFlinger 1015 i32 1 f 1.0216 f 0 f 0 f 0 f 0 f 1.0216 f 0 f 0 f 0 f 0 f 1.0216 f 0 f -0.0216 f -0.0216 f -0.0216 f 1 >/dev/null 2>&1; then
    log "matriz ok"
  else
    log "matriz falhou"
  fi
  touch "$STATE"
  log "aplicado"
}

remove_umbral() {
  service call SurfaceFlinger 1015 i32 0 >/dev/null 2>&1
  setprop debug.hwui.force_dark false
  ORIGINAL=$(cat "$BACKUP" 2>/dev/null)
  case "$ORIGINAL" in
    1)
      settings put secure ui_night_mode 1 >/dev/null 2>&1
      cmd uimode night no >/dev/null 2>&1
      ;;
    2)
      settings put secure ui_night_mode 2 >/dev/null 2>&1
      cmd uimode night yes >/dev/null 2>&1
      ;;
    0)
      settings put secure ui_night_mode 0 >/dev/null 2>&1
      cmd uimode night auto >/dev/null 2>&1
      ;;
    *)
      settings delete secure ui_night_mode >/dev/null 2>&1
      cmd uimode night auto >/dev/null 2>&1
      ;;
  esac
  rm -f "$STATE"
  log "removido ui_night_mode=$ORIGINAL"
}
