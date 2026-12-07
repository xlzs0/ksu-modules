#!/system/bin/sh
M=${0%/*}
T=/dev/vanadium_ovl
[ -d $T ] && exit 0
mkdir $T
mount -t tmpfs tmpfs $T

ovl() {
	mkdir -p $T/$1/u $T/$1/w
	chcon u:object_r:system_file:s0 $T/$1/u
	mount -t overlay overlay -o lowerdir=$2,upperdir=$T/$1/u,workdir=$T/$1/w $2
}
newest() { ls -dt $1 | head -1; }

ovl sysconfig /system/etc/sysconfig
ovl privapp /system/priv-app
ovl product /product/overlay

cp $M/system/etc/sysconfig/vanadium-preload.xml /system/etc/sysconfig/
cp $M/system/product/overlay/VanadiumWebViewOverlay.apk /product/overlay/
mkdir /system/priv-app/Vanadium /system/priv-app/VanadiumWebView
mount --bind "$(newest '/data/app/*/app.vanadium.browser-*')" /system/priv-app/Vanadium
mount --bind "$(newest '/data/app/*/app.vanadium.webview-*')" /system/priv-app/VanadiumWebView

chmod 644 /system/etc/sysconfig/vanadium-preload.xml /product/overlay/VanadiumWebViewOverlay.apk
chcon u:object_r:system_file:s0 /system/etc/sysconfig/vanadium-preload.xml /product/overlay/VanadiumWebViewOverlay.apk