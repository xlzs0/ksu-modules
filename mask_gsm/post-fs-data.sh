#!/system/bin/sh
MODDIR=${0%/*}
mkdir -p "$MODDIR/empty"
chcon u:object_r:system_file:s0 "$MODDIR/empty"

for part in /system /system_ext /product /vendor; do
	for sub in app priv-app; do
		for name in GoogleFeedback GoogleServicesFramework 'PrebuiltGmsCore*' GmsCore GoogleOneTimeInitializer GooglePartnerSetup GoogleRestore Phonesky Velvet GoogleCalendarSyncAdapter GoogleContactsSyncAdapter SetupWizard; do
			for d in "$part/$sub"/$name; do
				[ -d "$d" ] && mount --bind "$MODDIR/empty" "$d"
			done
		done
	done
done
