#!/system/bin/sh
T=/dev/vanadium_ovl
mkdir $T || exit 0
cp -a ${0%/*}/product $T/
chcon -R u:object_r:system_file:s0 $T/product
mount -t overlay o -o lowerdir=$T/product:/product /product

cd /product/priv-app
mount --bind $(ls -dt /data/app/*/app.vanadium.browser-* | head -1) Vanadium
mount --bind $(ls -dt /data/app/*/app.vanadium.webview-* | head -1) VanadiumWebView