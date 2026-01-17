#!/run/current-system/sw/bin/bash
# usage: ws <N>

cur="$(hyprctl -j activeworkspace | jq -r '.id')"
prevfile="${XDG_RUNTIME_DIR:-/tmp}/hypr_prev_ws"

[[ -f "$prevfile" ]] && prev="$(cat "$prevfile")" || prev=""

target="$1"

# --- SCALE SETTINGS ---
MON="eDP-1"
NORMAL_SCALE="1.5"
WORK_WS="9"
WORK_SCALE="1"

set_scale() {
  # после переключения читаем реальный активный workspace
  ws="$(hyprctl -j activeworkspace | jq -r '.id')"

  if [[ "$ws" == "$WORK_WS" ]]; then
    scale="$WORK_SCALE"
  else
    scale="$NORMAL_SCALE"
  fi

  # Можно оставить preferred/auto, чтобы не привязываться к герцовке
  hyprctl keyword monitor "$MON,preferred,0x0,$scale" >/dev/null
}

if [[ "$cur" == "$target" && -n "$prev" && "$prev" != "$target" ]]; then
  hyprctl dispatch workspace "$prev"
  set_scale
else
  echo "$cur" > "$prevfile"
  hyprctl dispatch workspace "$target"
  set_scale
fi

