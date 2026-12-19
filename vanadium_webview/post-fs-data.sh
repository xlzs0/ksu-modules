#!/system/bin/sh
T=/dev/vanadium_ovl
mkdir $T || exit 0
cp -a ${0%/*}/product/. $T
chcon -R u:object_r:system_file:s0 $T
mount -t overlay o -o lowerdir=$T:/product /product

cd /product/app
mount --bind /data/app/*/app.vanadium.browser-* Vanadium
mount --bind /data/app/*/app.vanadium.webview-* VanadiumWebView