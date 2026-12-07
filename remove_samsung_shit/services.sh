#!/system/bin/sh
MODDIR=${0%/*}

until [ "$(getprop sys.boot_completed)" = 1 ]; do
	sleep 1
done

[ -e "$MODDIR/skip_mounts" ] || exit 0

names=$(sed -n '/^for app in/,/^do/p' "$MODDIR/post-fs-data.sh" | tr -d '\\' | tr -s '[:space:]' '\n' | grep -vE '^(for|app|in|do|/.*)?$')

pm list packages -f --user 0 | while IFS= read -r line; do
	path=${line#package:}
	pkg=${path##*=}
	dir=${path%=*}
	dir=${dir%/*}
	dir=${dir##*/}
	echo "$names" | grep -qx "$dir" && pm uninstall -k --user 0 "$pkg"
done

rm -f "$MODDIR/skip_mounts"
