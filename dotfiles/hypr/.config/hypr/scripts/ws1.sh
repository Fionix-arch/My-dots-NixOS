#!/run/current-system/sw/bin/bash
# usage: ws <N>
sock="/tmp/hypr-$(printf %s "$HYPRLAND_INSTANCE_SIGNATURE")/.socket.sock"

cur=$(hyprctl -j activeworkspace | jq -r '.id')
prevfile="${XDG_RUNTIME_DIR:-/tmp}/hypr_prev_ws"

[[ -f "$prevfile" ]] && prev=$(cat "$prevfile") || prev=""

target="$1"

if [[ "$cur" == "$target" && -n "$prev" && "$prev" != "$target" ]]; then
  hyprctl dispatch workspace "$prev"
else
  echo "$cur" > "$prevfile"
  hyprctl dispatch workspace "$target"
fi
SH
chmod +x ~/.local/bin/ws
