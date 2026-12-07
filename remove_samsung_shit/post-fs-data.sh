#!/system/bin/sh
MODDIR=${0%/*}

[ -e "$MODDIR/skip_mounts" ] && exit 0

mkdir -p "$MODDIR/empty"
chcon u:object_r:system_file:s0 "$MODDIR/empty"

# needed for battery protection
# SmartManager_v5

# don't remove this shit under any circumstance, or you'll be greeted
# with device control err 8135
# KnoxGuard

for app in \
	AODService_v80 AREmoji AREmojiEditor AdaptSound_B2 AppUpdateCenter \
	AutoHotspotMDE AvatarEmojiSticker BlueLightFilter BudsUniteManager \
	CMHProvider CallAssistant Crane DeviceDiagnostics DeviceQualityAgent37 \
	DiagMonAgent97 DigitalWellbeing DressRoom DualOutFocusViewer_V \
	DynamicLockscreen EarphoneTypeC EasySetup EsimClient FBInstaller_NS \
	FBServices FacAtFunction FaceService Fmm FotaAgent GalaxyApps_OPEN \
	GalleryWidget GameHome GameOptimizingService GameTools_Dream \
	GlobalPostProcMgr GpuWatchApp HashTagService HybridRadio \
	IAFDManagerService KLMSAgent KmxService KnoxERAgent KnoxMposAgent \
	KnoxNetworkFilter KnoxNeuralNetworkRuntime KnoxPushManager \
	KnoxSandbox KnoxZtFramework knoxanalyticsagent knoxvpnproxyhandler \
	LinkToWindowsService MCFDeviceSync MemorySaver_O_Refresh MobileWips \
	MultiControl MultiSoundSetting MyGalaxyService NSDSWebApp OdaService \
	OneDrive_Samsung_v3 PaymentFramework PeopleStripe PhoneErrService \
	PhotoEditor_Mid PrivacyDashboard Routines RubinVersion38 SHClient \
	SamsungAccount SamsungBilling SamsungCamera SamsungCloudClient \
	SamsungContacts SamsungDeviceHealthManagerService SamsungExperienceService \
	SamsungGallery2018 SamsungIntelliVoiceServices SamsungMagnifier3 \
	SamsungMessages SamsungMultiConnectivity SamsungPass \
	SamsungSmartSuggestions SamsungVideoPlayer SecAppSeparation \
	SecFactoryPhoneTest SecMyFiles2020 SecTrashProvider SecureFolder \
	SendHelpMessage SetupIndiaServicesTnC ShareLive SharedStorageBackup \
	SmartCallProvider SmartEpdgTestApp SmartSwitchAssistant SmartThingsKit \
	SmartTouchCall SohService SoundAlive_B2 SpriteWallpaper StoryService \
	SVCAgent TalkbackSE TaskEdgePanel_v3.2 ThemeCenter ThemeStore \
	UltraDataSaving_O VolumeMonitorProvider_B2 YourPhone_P1_5 \
	serviceModeApp_FB smartfaceservice SamsungDialer SamsungInCallUI \
	TouchWizHome_2017 BadgeProvider_N
do
	mount --bind "$MODDIR/empty" "/system/priv-app/$app"
done

# needed for battery protection
# SmartManager_v6_DeviceSecurity

for app in \
	AASAservice ARCore AllShareAware AllshareMediaShare BGMProvider \
	BasicDreams BookmarkProvider BrightnessBackupService ChromeCustomizations \
	ClipboardEdge CocktailQuickTool EasterEgg EasyOneHand3 \
	EasymodeContactsWidget81 EmergencyLauncher FBAppManager_NS \
	FactoryAirCommandManager FactoryCameraFB FilterProvider FunModeSDK \
	GalaxyResourceUpdater GearManagerStub GooglePrintRecommendationService \
	HMT HandwritingService HiyaService HoneyBoard KidsHome_Installer \
	LiveTranscribe MDMApp MdecService MdxKitService MessageGuardSync \
	MyDevice ParentalCare PartnerBookmarksProvider PhotoTable \
	PlayAutoInstallConfig PrintSpooler SafetyInformation SamsungCalendar \
	SamsungOne SamsungPassAutofill_v1 SamsungTTS SamsungWeather SecHTMLViewer \
	ShortcutBackupService SilentLog SmartCapture SmartMirroring SmartReminder \
	SmartSwitchAgent SmartSwitchStub SmartTethering StickerCenter Stk Stk2 \
	TetheringAutomation Traceur UniversalMDMClient VTCameraSetting \
	VideoTrimmer VisualCloudCore VoiceAccess WallpaperBackup WifiAiService \
	WifiGuider WlanTest sveservice
do
	mount --bind "$MODDIR/empty" "/system/app/$app"
done

for app in /system/app/SamsungTTSVoice_*
do
	mount --bind "$MODDIR/empty" "$app"
done

for app in \
	AssistantShell BardShell Chrome DuoStub Gmail2 \
	GoogleCalendarSyncAdapter GoogleLocationHistory Maps \
	SpeechServicesByGoogle TrichromeLibrary WebViewGoogle YouTube \
	com.google.mainline.adservices com.google.mainline.telemetry
do
	mount --bind "$MODDIR/empty" "/product/app/$app"
done
