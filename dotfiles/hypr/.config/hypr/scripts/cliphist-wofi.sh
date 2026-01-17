#!/run/current-system/sw/bin/bash

thumb_dir="${XDG_CACHE_HOME:-$HOME/.cache}/cliphist/thumbs"
mkdir -p "$thumb_dir"

cliphist_list="$(cliphist list)"

# delete thumbnails in cache but not in cliphist
for thumb in "$thumb_dir"/*; do
    clip_id="${thumb##*/}"
    clip_id="${clip_id%.*}"
    check=$(rg <<< "$cliphist_list" "^$clip_id\s")
    if [ -z "$check" ]; then
        >&2 rm -v "$thumb"
    fi
done

# remove unnecessary image tags
# create thumbnail if image not processed already
# print escape sequence
read -r -d '' prog <<EOF
/^[0-9]+\s<meta http-equiv=/ { next }
match(\$0, /^([0-9]+)\s(\[\[\s)?binary.*(jpg|jpeg|png|bmp)/, grp) {
    image = grp[1]"."grp[3]
    system("[ -f $thumb_dir/"image" ] || echo " grp[1] "\\\\\t | cliphist decode | magick - -resize '256x256>' $thumb_dir/"image )
    print "img:$thumb_dir/"image
    next
}
1
EOF

choice=$(gawk <<< "$cliphist_list" "$prog" | wofi -I --dmenu -n --cache-file=/dev/null -Dimage_size=100 -Dynamic_lines=true)

# stop execution if nothing selected in wofi menu
[ -z "$choice" ] && exit 1

if [ "${choice::4}" = "img:" ]; then
    thumb_file="${choice:4}"
    
    id="${thumb_file##*/}"
    id="${id%.*}"

    clip_line=$(printf '%s\n' "$cliphist_list" | grep -m1 "^${id}"$'\t')
    #clip_id="${thumb_file##*/}"
    #clip_id="${clip_id%.*}\t"
    [ -z "$clip_line"] && exit 1
else
    #clip_id="${choice}"
    clip_line="${choice}"
fi

printf '%s/n' "$clip_line" | cliphist decode | wl-copy
