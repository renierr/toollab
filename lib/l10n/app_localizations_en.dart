// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageGerman => 'German';

  @override
  String get settingsCompactView => 'Compact View';

  @override
  String get settingsCompactViewSubtitle => 'Smaller cards, more tools per row';

  @override
  String get settingsTvMode => 'TV Mode';

  @override
  String get settingsTvModeSubtitle =>
      'Arrow keys leave input fields, focused items are outlined';

  @override
  String get settingsTvModeAuto => 'Automatic';

  @override
  String get settingsTvModeOn => 'On';

  @override
  String get settingsTvModeOff => 'Off';

  @override
  String get settingsSystemNotifications => 'System Notifications';

  @override
  String get settingsSystemNotificationsSubtitle =>
      'Enable or disable system notifications';

  @override
  String get settingsLowLatencyAudio => 'Low Latency Audio';

  @override
  String get settingsLowLatencyAudioSubtitle =>
      'Allows faster audio response. Disable if screen recording has silent audio';

  @override
  String get settingsSortBy => 'Sort by';

  @override
  String get settingsSortRecent => 'Recent';

  @override
  String get settingsSortDefaultOrder => 'Default order';

  @override
  String get settingsSortName => 'Name';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonShare => 'Share';

  @override
  String get commonExport => 'Export';

  @override
  String get commonImport => 'Import';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonError => 'Error';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonDecreaseTextSize => 'Decrease text size';

  @override
  String get commonIncreaseTextSize => 'Increase text size';

  @override
  String get commonDone => 'Done';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonSettings => 'Settings';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonBack => 'Back';

  @override
  String get commonHome => 'Home';

  @override
  String get commonBrowseFiles => 'Browse Files';

  @override
  String get backgroundTaskOff => 'Off';

  @override
  String backgroundTaskEveryMinutes(int minutes) {
    return 'Every $minutes minutes';
  }

  @override
  String backgroundTaskEveryHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Every $hours hours',
      one: 'Every hour',
    );
    return '$_temp0';
  }

  @override
  String get backgroundTaskEveryDay => 'Once a day';

  @override
  String get backgroundTaskRunNow => 'Run now';

  @override
  String get backgroundTaskNeverRun => 'Has not run yet';

  @override
  String backgroundTaskLastRun(String when, String detail) {
    return 'Last run $when: $detail';
  }

  @override
  String get backgroundTaskDozeHint =>
      'Android decides when a background run actually happens, so the interval is a limit, not a promise. In deep sleep a run can be hours late.';

  @override
  String chipFailedToParseModule(Object error) {
    return 'Failed to parse module: $error';
  }

  @override
  String chipFailedToOpenSharedFile(Object error) {
    return 'Failed to open shared file: $error';
  }

  @override
  String get chipUnsupportedAudioOpenedInternally =>
      'Opened with the internal audio player';

  @override
  String get chipUnsupportedAudioFormat =>
      'This audio format cannot be played on this device';

  @override
  String chipAudioPlaybackFailed(Object error) {
    return 'Audio playback failed: $error';
  }

  @override
  String get chipHideVisualizer => 'Hide visualizer';

  @override
  String get chipShowVisualizer => 'Show visualizer';

  @override
  String get chipLoadFiles => 'Load files';

  @override
  String get chipModuleArchived => 'Module archived';

  @override
  String get chipAlreadyInArchive => 'Already in archive';

  @override
  String get chipArchivedModuleNotFound => 'Archived module not found';

  @override
  String get chipModuleDataNotAvailable => 'Module data not available';

  @override
  String get chipDeleteModuleTitle => 'Delete Module';

  @override
  String get chipDeleteModuleMessage => 'Remove this module from the archive?';

  @override
  String chipSyncedResult(Object pulled, Object pushed) {
    return 'Synced: $pulled pulled, $pushed pushed';
  }

  @override
  String chipSyncFailed(Object error) {
    return 'Sync failed: $error';
  }

  @override
  String chipArchiveTitle(Object count) {
    return 'Archive ($count)';
  }

  @override
  String get chipSyncTooltip => 'Sync';

  @override
  String get chipNoArchivedModules => 'No archived modules';

  @override
  String get chipDownloadTooltip => 'Download';

  @override
  String get chipUntitled => 'Untitled';

  @override
  String get chipMetricChannels => 'Channels';

  @override
  String get chipMetricPatterns => 'Patterns';

  @override
  String get chipMetricOrders => 'Orders';

  @override
  String get chipMetricInstruments => 'Instruments';

  @override
  String get chipMetricBpm => 'BPM';

  @override
  String get chipMetricSpeed => 'Speed';

  @override
  String get chipEmptyDropTitle => 'Drop a tracker module';

  @override
  String get chipEmptyDropSubtitle => 'MOD · XM · IT files';

  @override
  String get chipEmptyTypeLabel => 'Tracker module';

  @override
  String get chipNotificationTitle => 'Chiptune playback active';

  @override
  String get chipNotificationText =>
      'ToolLab keeps audio running in background';

  @override
  String get treadmillNotificationTitle => 'Treadmill workout active';

  @override
  String get treadmillNotificationText =>
      'ToolLab keeps recording your session';

  @override
  String get chipPauseTooltip => 'Pause';

  @override
  String get chipPlayTooltip => 'Play';

  @override
  String get chipStopTooltip => 'Stop';

  @override
  String get chipLoopingTooltip => 'Looping';

  @override
  String get chipLoopOffTooltip => 'Loop off';

  @override
  String get chipRandomTooltip => 'Random tune from The Mod Archive';

  @override
  String get chipNextRandomTooltip => 'Next random tune';

  @override
  String get chipNextTrackTooltip => 'Next track';

  @override
  String get chipMiniPlayerTooltip => 'Now playing';

  @override
  String get chipMiniOpenPlayer => 'Open player';

  @override
  String get chipRandomMenuTooltip => 'Random tune';

  @override
  String get chipRandomSourceLabel => 'Source';

  @override
  String get chipRandomSourceModArchive => 'The Mod Archive';

  @override
  String get chipRandomSourceServer => 'My collection (server)';

  @override
  String chipServerRandomFailed(Object error) {
    return 'Collection fetch failed: $error';
  }

  @override
  String chipPlaylistTitle(Object count) {
    return 'Playlist ($count)';
  }

  @override
  String get chipFolderTooltip => 'Play folder';

  @override
  String get chipFolderEmpty => 'No playable module files in this folder';

  @override
  String get chipPlaylistNoSupported => 'No supported module files selected';

  @override
  String get chipSelectOutputDevice => 'Select Output Device';

  @override
  String get chipTweaks => 'Tweaks';

  @override
  String get chipInterpolation => 'Interpolation';

  @override
  String get chipInterpolationSinc => 'Sinc (clearest)';

  @override
  String get chipInterpolationCubic => 'Cubic (smooth)';

  @override
  String get chipInterpolationLinear => 'Linear (bright)';

  @override
  String get chipInterpolationNone => 'None (raw)';

  @override
  String get chipPreAmp => 'Pre-amp';

  @override
  String get chipAmigaFilter => 'Amiga filter';

  @override
  String get chipAmigaFilterAuto => 'Auto';

  @override
  String get chipAmigaFilterOn => 'On';

  @override
  String get chipAmigaFilterOff => 'Off';

  @override
  String get chipVolumeRamping => 'Volume ramping';

  @override
  String get chipRampOff => 'Off';

  @override
  String get chipRampFast => 'Fast';

  @override
  String get chipRampSmooth => 'Smooth';

  @override
  String get chipStereoSeparation => 'Stereo separation';

  @override
  String get chipDefaultDevice => 'Default Device';

  @override
  String chipOutputDeviceChanged(Object name) {
    return 'Output device changed to $name';
  }

  @override
  String get chipRandomTitle => 'Random Tune';

  @override
  String get chipRandomFetching =>
      'Fetching a random tune from The Mod Archive…';

  @override
  String chipRandomFetchFailed(Object error) {
    return 'Could not fetch a random tune: $error';
  }

  @override
  String get chipRandomRetry => 'Retry';

  @override
  String get chipRandomShuffleAgain => 'Shuffle again';

  @override
  String get chipRandomCredits =>
      'Source: The Mod Archive — a free repository of tracker music. All rights belong to the original artists.';

  @override
  String chipRandomSourceLink(Object moduleId) {
    return 'View module #$moduleId on modarchive.org';
  }

  @override
  String get chipMetricFormat => 'Format';

  @override
  String get chipMetricGenre => 'Genre';

  @override
  String get chipMetricSize => 'Size';

  @override
  String get chipMetricDuration => 'Duration';

  @override
  String get chipAudioFile => 'Audio file';

  @override
  String get chipStereoWidth => 'Stereo Width';

  @override
  String get chipExportToWav => 'Export to WAV';

  @override
  String get chipExportingToWav => 'Exporting to WAV…';

  @override
  String get chipExportSuccess => 'WAV file exported successfully';

  @override
  String chipExportFailed(String error) {
    return 'WAV export failed: $error';
  }

  @override
  String coreNoToolsFoundToOpen(String name) {
    return 'No tools found to open \"$name\"';
  }

  @override
  String get coreAboutTitle => 'About';

  @override
  String coreAboutVersion(String version) {
    return 'v$version';
  }

  @override
  String get coreAboutDescription =>
      'ToolLab is a collection of utility tools for your device. It includes sensors, calculator, device information, NFC tag reading/writing, PDF viewing, note taking, and more — all in one app.';

  @override
  String get coreAboutDisclaimer => 'Disclaimer';

  @override
  String get coreAboutDisclaimerText =>
      'This app is provided \"as is\" without warranty of any kind. The developer shall not be held liable for any damages, data loss, or issues arising from the use of this software.';

  @override
  String get coreAboutThirdPartyLicenses => 'Third-Party Licenses';

  @override
  String get coreMaintenanceTitle => 'Maintenance Settings';

  @override
  String get coreDatabaseExportedAndroid =>
      'Database exported to Downloads folder successfully.';

  @override
  String coreDatabaseExportedGeneral(String path) {
    return 'Database exported to $path successfully.';
  }

  @override
  String coreDatabaseExportFailed(String error) {
    return 'Database export failed: $error';
  }

  @override
  String get coreSettingsExportedAndroid =>
      'Settings exported to Downloads folder successfully.';

  @override
  String coreSettingsExportedGeneral(String path) {
    return 'Settings exported to $path successfully.';
  }

  @override
  String coreSettingsExportFailed(String error) {
    return 'Settings export failed: $error';
  }

  @override
  String get coreDangerZoneTitle => 'Danger Zone';

  @override
  String get coreDatabaseImportButton => 'Import Database (.db)';

  @override
  String get coreDatabaseImportDescription =>
      'Restore a previously exported database. This permanently overwrites all current tool data and settings. This cannot be undone.';

  @override
  String get coreDatabaseImportConfirmTitle => 'Import Database?';

  @override
  String get coreDatabaseImportConfirmMessage =>
      'This will permanently overwrite all current data and settings with the contents of the selected backup, and the app will reload. This action cannot be undone.';

  @override
  String coreDatabaseImportInvalid(String error) {
    return 'Invalid or incompatible database file: $error';
  }

  @override
  String get coreDatabaseImportSuccess =>
      'Database imported successfully. Your data and settings have been restored.';

  @override
  String coreDatabaseImportFailed(String error) {
    return 'Database import failed: $error';
  }

  @override
  String coreDatabaseSize(String size) {
    return 'Current database size: $size';
  }

  @override
  String get coreDatabaseSizeLoading => 'Current database size: Loading...';

  @override
  String get coreTempFilesTitle => 'Temp Files';

  @override
  String coreTempFilesUsage(int count, String size) {
    return '$count file(s) using $size';
  }

  @override
  String get coreTempFilesCleanUp => 'Clean Up Temp Files';

  @override
  String get coreTempFilesCleanedUp => 'Temp files cleaned up';

  @override
  String get coreStorageTitle => 'Storage Usage';

  @override
  String get coreStorageDescription =>
      'What the app stores on this device, largest first. Tap a folder to see what is inside.';

  @override
  String get coreStorageLoading => 'Measuring storage...';

  @override
  String coreStorageTotal(String size) {
    return 'Total: $size';
  }

  @override
  String coreStorageFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get coreStorageEmpty => 'This folder is empty.';

  @override
  String get coreStorageRefresh => 'Refresh';

  @override
  String get coreStorageRootAppData => 'App data';

  @override
  String get coreStorageRootExternal => 'External app data';

  @override
  String get coreStorageRootSupport => 'App support';

  @override
  String get coreStorageRootCache => 'Cache';

  @override
  String get coreStorageRootTemp => 'Temp files';

  @override
  String get coreStorageHintDocuments =>
      'Documents: recordings and files saved by tools';

  @override
  String get coreStorageHintAppFiles => 'App files: database and tool data';

  @override
  String get coreStorageHintCache => 'Cache: safe to clear';

  @override
  String get coreStorageHintCodeCache => 'Compiled code cache';

  @override
  String get coreStorageHintDatabases => 'System databases';

  @override
  String get coreStorageHintPrefs => 'Settings';

  @override
  String get coreStorageHintWebView =>
      'Web view data: logins, cookies, site cache';

  @override
  String get coreShortcutsTitle => 'Tool Shortcuts';

  @override
  String get coreShortcutsDirectAccessSubtitle =>
      'Pin a home screen shortcut or show a separate app drawer icon. A shortcut opens the app straight inside that tool.';

  @override
  String get coreShortcutsAndroidRequired =>
      'Android is required to pin native shortcuts or toggle app drawer icons. Toggles persist locally, but no native icons are changed.';

  @override
  String get coreShortcutsSearchHint => 'Filter tools';

  @override
  String get coreShortcutsFilterAll => 'All';

  @override
  String get coreShortcutsFilterHomeScreen => 'Home screen';

  @override
  String get coreShortcutsFilterDrawer => 'App drawer';

  @override
  String get coreShortcutsNoMatches => 'No tools match this filter';

  @override
  String get coreShortcutsPinTooltip => 'Add home screen shortcut';

  @override
  String get coreShortcutsPinnedTooltip => 'Shortcut requested';

  @override
  String get coreShortcutsDrawerTooltip => 'Show app drawer icon';

  @override
  String get coreShortcutsPinFailed =>
      'This launcher does not support pinned shortcuts';

  @override
  String coreShortcutsPinRequested(String name) {
    return 'Shortcut requested for $name! Accept system dialog.';
  }

  @override
  String coreShortcutsDrawerDisabled(String name) {
    return 'Disabled App Drawer icon for $name';
  }

  @override
  String coreShortcutsDrawerEnabled(String name) {
    return 'Enabled App Drawer icon for $name (Updates in a few seconds).';
  }

  @override
  String get coreSyncTitle => 'Cloud Synchronization';

  @override
  String get coreSyncAcrossDevicesTitle => 'Sync data across devices';

  @override
  String get coreSyncAcrossDevicesSubtitle =>
      'Enabling cloud sync lets you back up your tools data and sync seamlessly to a centralized server.';

  @override
  String get coreSyncEnableTitle => 'Enable Synchronization';

  @override
  String get coreSyncActive => 'Syncing active';

  @override
  String get coreSyncDisabled => 'Syncing disabled';

  @override
  String get coreSyncStatsTitle => 'Server Statistics';

  @override
  String get coreSyncStatsSubtitle => 'What the backend is storing, per tool';

  @override
  String get coreSyncStatsRefresh => 'Refresh';

  @override
  String get coreSyncStatsItems => 'Items';

  @override
  String get coreSyncStatsDeleted => 'Tombstones';

  @override
  String get coreSyncStatsData => 'Data';

  @override
  String get coreSyncStatsTotalSize => 'Total';

  @override
  String get coreSyncStatsEmpty => 'The server is not storing anything yet.';

  @override
  String get coreSyncStatsUnsupported =>
      'This server does not report statistics. Update the backend to a version that provides /api/sync/stats.';

  @override
  String coreSyncStatsBinary(int count) {
    return 'Binary ($count)';
  }

  @override
  String coreSyncStatsTotals(int count) {
    return '$count tools on the server';
  }

  @override
  String get coreSyncToolsTitle => 'Tools to Synchronize';

  @override
  String get coreSyncToolsSubtitle =>
      'Choose which tools take part. New tools start switched on.';

  @override
  String get coreSyncToolsDisabledHint =>
      'A switched-off tool stops syncing but keeps its data on the server.';

  @override
  String get coreSyncToolDisabled =>
      'Sync is switched off for this tool in the sync settings.';

  @override
  String get coreSyncBackgroundTitle => 'Background Sync';

  @override
  String get coreSyncBackgroundSubtitle =>
      'How often a full sync of all enabled tools runs in the background while the app is closed.';

  @override
  String get coreSyncServerCredentials => 'Server Credentials';

  @override
  String get coreSyncServerBaseUrl => 'Server Base URL';

  @override
  String get coreSyncServerUrlRequired =>
      'Server URL is required when sync is enabled';

  @override
  String get coreSyncUserId => 'User ID (Optional)';

  @override
  String get coreSyncUserIdHint => 'Enter your username or user ID (optional)';

  @override
  String get coreSyncStatusTitle => 'Sync Status';

  @override
  String get coreSyncNeverSynced => 'Never synced';

  @override
  String coreSyncLastSynced(String dateTime) {
    return 'Last synced: $dateTime';
  }

  @override
  String get coreSyncSyncing => 'Syncing...';

  @override
  String get coreSyncNow => 'Sync Now';

  @override
  String coreSyncCompleted(String pulled, String pushed, String deleted) {
    return 'Sync completed. Pulled: $pulled, Pushed: $pushed, Deleted: $deleted.';
  }

  @override
  String get coreSyncFailedNoUrl => 'Sync failed. Server URL is empty.';

  @override
  String coreSyncFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get coreSyncSaveConfiguration => 'Save Configuration';

  @override
  String get coreSyncSettingsSaved => 'Settings saved successfully';

  @override
  String coreSyncSettingsSaveFailed(String error) {
    return 'Failed to save settings: $error';
  }

  @override
  String get coreOverviewSearchHint => 'Search tools...';

  @override
  String get coreOverviewNoToolsFound => 'No tools found';

  @override
  String get coreSettingsDialogTitle => 'Overview Settings';

  @override
  String get coreSettingsDialogSyncSubtitle =>
      'Backup and sync tool data to the cloud';

  @override
  String get coreSettingsDialogMaintenanceSubtitle =>
      'Download database backups and settings JSON';

  @override
  String get coreSettingsDialogShortcutsSubtitle =>
      'Pin shortcuts or manage app drawer icons';

  @override
  String get coreSettingsDialogOpenWithSubtitle =>
      'Manage default tool associations for shared files';

  @override
  String get coreSettingsDialogAppearanceSubtitle =>
      'Theme, compact view, notifications, sorting';

  @override
  String get coreSettingsDialogAboutSubtitle =>
      'Version, licenses, and app info';

  @override
  String get coreOpenWithDefaultsTitle => 'Open with Defaults';

  @override
  String get coreOpenWithResetTitle => 'Reset All Defaults?';

  @override
  String get coreOpenWithResetContent =>
      'This will clear all \"always open with\" associations. The chooser dialog will appear next time you open a shared file.';

  @override
  String get coreOpenWithNoDefaults => 'No default associations set.';

  @override
  String get coreOpenWithAssociationsLabel =>
      'Default tool associations for shared files:';

  @override
  String get coreOpenWithResetButton => 'Reset All Defaults';

  @override
  String get coreOpenWithResetting => 'Resetting...';

  @override
  String get coreOpenWithCleared => 'Default associations cleared';

  @override
  String get emfStartScanning => 'START SCANNING';

  @override
  String get emfStopScanning => 'STOP SCANNING';

  @override
  String get emfAudioTick => 'AUDIO TICK';

  @override
  String get emfScreenOn => 'SCREEN ON';

  @override
  String get emfCableTriggerThreshold => 'CABLE TRIGGER THRESHOLD';

  @override
  String get emfScannerTitle => 'EMF SCANNER';

  @override
  String get emfPro => 'PRO';

  @override
  String get emfWallCurrentSubtitle => 'WALL CURRENT & CURRENT LOCATOR';

  @override
  String get emfSimulator => 'SIMULATOR';

  @override
  String get emfHardwareSensor => 'HARDWARE SENSOR';

  @override
  String get emfOpenVirtualSensorToolbox =>
      'OPEN VIRTUAL SENSOR TOOLBOX (DEVELOPER)';

  @override
  String get emfDeveloperSimulationLab => '🛠️ DEVELOPER SIMULATION LAB';

  @override
  String get emfExitSim => 'EXIT SIM';

  @override
  String get emfSelectFieldScenarioPreset => 'SELECT FIELD SCENARIO PRESET';

  @override
  String get emfPresetEarthNormal => 'Earth Normal';

  @override
  String get emfPresetMainsWire => 'Mains Wire (AC)';

  @override
  String get emfPresetMagnetProximity => 'Magnet Proximity';

  @override
  String get emfPresetWalkDrift => 'Walk Drift (Drift)';

  @override
  String get emfManualVectorAdjustments => 'MANUAL X, Y, Z VECTOR ADJUSTMENTS';

  @override
  String get emfManualActive => 'MANUAL ACTIVE';

  @override
  String get emfXOffset => 'X Offset';

  @override
  String get emfYOffset => 'Y Offset';

  @override
  String get emfZOffset => 'Z Offset';

  @override
  String get emfThreeAxisVectorReadout => '3-AXIS VECTOR READOUT';

  @override
  String get emfLiveSensors => 'LIVE SENSORS';

  @override
  String get emfPaused => 'PAUSED';

  @override
  String get fastDropPastingText => 'Pasting text from clipboard...';

  @override
  String get fastDropPastingImage => 'Pasting image from clipboard...';

  @override
  String get fastDropClipboardEmpty =>
      'No text or image content found in clipboard';

  @override
  String get fastDropUploadedSuccessfully => 'Uploaded successfully!';

  @override
  String fastDropUploadingFiles(int count) {
    return 'Uploading $count files...';
  }

  @override
  String fastDropUploadingFileProgress(int current, int total, String name) {
    return 'Uploading $current of $total: $name...';
  }

  @override
  String get fastDropSharedFilesUploaded =>
      'Shared files uploaded successfully!';

  @override
  String get fastDropDeleteTitle => 'Delete Drop';

  @override
  String fastDropDeleteMessage(String filename) {
    return 'Are you sure you want to delete \"$filename\"?';
  }

  @override
  String get fastDropDeletedSuccessfully => 'Deleted successfully';

  @override
  String fastDropDeleteFailed(String error) {
    return 'Failed to delete drop: $error';
  }

  @override
  String fastDropDownloadingFile(String filename) {
    return 'Downloading $filename...';
  }

  @override
  String fastDropDownloadingFileToOpen(String filename) {
    return 'Downloading $filename to open...';
  }

  @override
  String get fastDropDescriptionUpdated => 'Description updated';

  @override
  String get fastDropRetentionUpdated => 'Retention updated';

  @override
  String get fastDropRetentionPeriod => 'Retention Period';

  @override
  String get fastDropRetention1Hour => '1 hr';

  @override
  String get fastDropRetention8Hours => '8 hrs';

  @override
  String get fastDropRetention24Hours => '24 hrs';

  @override
  String get fastDropRetention7Days => '7 days';

  @override
  String get fastDropRetentionIndefinite => 'Indefinite';

  @override
  String get fastDropTitle => 'Fast Drop';

  @override
  String get fastDropStatusOnline => 'Online';

  @override
  String get fastDropStatusOffline => 'Offline';

  @override
  String get fastDropStatusSyncDisabled => 'Sync Disabled';

  @override
  String get fastDropStatusNotConfigured => 'Not Configured';

  @override
  String get fastDropRefreshList => 'Refresh List';

  @override
  String get fastDropProgressUploading => 'Uploading';

  @override
  String fastDropProgressDetails(
    String transferred,
    String total,
    String speed,
    String seconds,
  ) {
    return '$transferred / $total ($speed MB/s, ${seconds}s)';
  }

  @override
  String get fastDropProgressDownloading => 'Downloading';

  @override
  String get fastDropSectionTitle => 'DROPPED FILES';

  @override
  String get fastDropEditRetentionTitle => 'Edit Retention Period';

  @override
  String get fastDropEditDescriptionTitle => 'Edit Description';

  @override
  String get fastDropDescriptionHint => 'Add a description...';

  @override
  String fastDropExpires(String date) {
    return 'Expires: $date';
  }

  @override
  String get fastDropIndefiniteRetention => 'Indefinite retention';

  @override
  String get fastDropClipboardBadge => 'CLIPBOARD';

  @override
  String fastDropUploaded(String date) {
    return 'Uploaded: $date';
  }

  @override
  String get fastDropAddDescriptionPlaceholder => 'Add description...';

  @override
  String get fastDropPreviewTooltip => 'Preview';

  @override
  String get fastDropOpenShare => 'Open / Share';

  @override
  String get fastDropDownload => 'Download';

  @override
  String get fastDropCopied => 'Copied to clipboard';

  @override
  String get fastDropCopyFailed => 'Could not copy to clipboard';

  @override
  String get fastDropConnectionStatus => 'Connection Status';

  @override
  String get fastDropRetryConnection => 'Retry Connection';

  @override
  String get fastDropNoDropsTitle => 'No Drops Yet';

  @override
  String get fastDropNoDropsSubtitle =>
      'Drag and drop files or paste content from clipboard to save temporarily.';

  @override
  String get fastDropDownloadingForPreview => 'Downloading file for preview...';

  @override
  String fastDropPreviewFailed(String error) {
    return 'Failed to load preview:\n$error';
  }

  @override
  String fastDropReadFileFailed(String error) {
    return 'Error reading file: $error';
  }

  @override
  String get fastDropPreviewNotAvailable =>
      'Preview not available for this file type.';

  @override
  String get fastDropOpenWithApp => 'Open with Tool / App';

  @override
  String get fastDropNotConfiguredTitle => 'Sync Server Not Configured';

  @override
  String get fastDropNotConfiguredBody =>
      'Fast Drop requires a connection to the backend server. Please configure your Sync Server URL in settings to start dropping files.';

  @override
  String get fastDropConfigureServer => 'Configure Server';

  @override
  String get fastDropSyncDisabledTitle => 'Cloud Sync is Disabled';

  @override
  String get fastDropSyncDisabledBody =>
      'Fast Drop requires cloud sync to be enabled in settings.';

  @override
  String get fastDropEnableButton => 'Enable';

  @override
  String get fastDropConfigureServerBody =>
      'Configure server URL in Cloud settings first.';

  @override
  String get fastDropServerUnreachable => 'Sync Server Unreachable';

  @override
  String get fastDropAllFiles => 'All Files';

  @override
  String get fastDropSelectFilesAndroid => 'Select files to upload';

  @override
  String get fastDropDropFilesHere => 'Drop files here';

  @override
  String get fastDropOrClickToBrowse => 'or click to browse';

  @override
  String get fastDropPasteClipboard => 'Paste Clipboard';

  @override
  String get fastDropOpenFile => 'Open';

  @override
  String get fastDropDownloadFile => 'Save';

  @override
  String get fastDropModeCloud => 'Cloud';

  @override
  String get fastDropModeNearby => 'Nearby';

  @override
  String get fastDropP2pStartReceiving => 'Start Receiving';

  @override
  String get fastDropP2pStopReceiving => 'Stop Receiving';

  @override
  String get fastDropP2pWaitingForSender =>
      'Waiting for a nearby device to send a file...';

  @override
  String get fastDropP2pAbortSend => 'Cancel send';

  @override
  String get fastDropP2pWaitingForReceiver =>
      'Waiting for a nearby device to start receiving...';

  @override
  String get fastDropP2pPeersFoundPickOne =>
      'Device found — pick it below to send';

  @override
  String fastDropP2pEstimateWifi(String duration) {
    return 'Wi-Fi: $duration';
  }

  @override
  String fastDropP2pEstimateBluetooth(String duration) {
    return 'Bluetooth: $duration';
  }

  @override
  String get fastDropP2pSendSectionTitle => 'SEND A FILE';

  @override
  String get fastDropP2pReceivedSectionTitle => 'RECEIVED FILES';

  @override
  String get fastDropP2pPickFileToSend => 'Pick a file to send';

  @override
  String get fastDropP2pScanningForPeers => 'Searching for nearby devices...';

  @override
  String get fastDropP2pNoPeersFound =>
      'No nearby devices found yet. Make sure the other device tapped \"Start Receiving\".';

  @override
  String fastDropP2pSignalStrength(int rssi) {
    return 'Signal: $rssi dBm';
  }

  @override
  String get fastDropP2pLocalNetwork => 'Local network';

  @override
  String get fastDropP2pSend => 'Send';

  @override
  String get fastDropP2pTransferringLan => 'Sending over Wi-Fi';

  @override
  String get fastDropP2pTransferringBle => 'Sending over Bluetooth';

  @override
  String get fastDropP2pBleFallbackWarning =>
      'No shared network found — transferring over Bluetooth, which is much slower. Connect both devices to the same Wi-Fi network for faster transfers.';

  @override
  String get fastDropP2pIncomingTitle => 'Incoming File';

  @override
  String fastDropP2pIncomingMessage(
    String sender,
    String filename,
    String size,
  ) {
    return '$sender wants to send you \"$filename\" ($size). Accept the transfer?';
  }

  @override
  String get fastDropP2pAccept => 'Accept';

  @override
  String get fastDropP2pDecline => 'Decline';

  @override
  String get fastDropP2pErrorBleConnect =>
      'Could not establish a Bluetooth connection to the device. Move the devices closer together, make sure the other device still shows \"Waiting for a sender\", then try again.';

  @override
  String get fastDropP2pErrorDeclined =>
      'The other device declined the transfer.';

  @override
  String get fastDropP2pErrorStalled =>
      'The Bluetooth transfer stopped making progress and was aborted. Keep both devices close and awake, then start the transfer again.';

  @override
  String get fastDropP2pDismissFile => 'Dismiss';

  @override
  String get focusAutoStopTimer => 'Auto-stop Timer';

  @override
  String get focusStartPlaybackToEnableTimer =>
      'Start playback to enable timer';

  @override
  String focusCustomMinutes(int minutes) {
    return 'Custom: $minutes min';
  }

  @override
  String get focusSetTimer => 'Set';

  @override
  String get focusCancelTimer => 'Cancel Timer';

  @override
  String get focusBreathingGuide => 'Breathing Guide';

  @override
  String get focusStartBreathing => 'Start Breathing';

  @override
  String get focusStopBreathing => 'Stop Breathing';

  @override
  String get focusSoundLibrary => 'Sound Library';

  @override
  String get focusPlayback => 'Playback';

  @override
  String get focusStart => 'Start';

  @override
  String get focusStop => 'Stop';

  @override
  String get focusNotificationTitle => 'Focus noise active';

  @override
  String get focusNotificationText => 'ToolLab keeps ambient audio running';

  @override
  String get focusNoTimerSet => 'No timer set';

  @override
  String get focusStopping => 'Stopping...';

  @override
  String focusWillStopIn(String time) {
    return 'Will stop in $time';
  }

  @override
  String focusPlayingSound(String name) {
    return 'Playing $name';
  }

  @override
  String focusPausedSound(String name) {
    return 'Paused $name';
  }

  @override
  String focusSelectedSound(String name) {
    return 'Selected $name';
  }

  @override
  String get img2pdfNoImageInClipboard => 'No image found in clipboard';

  @override
  String img2pdfFailedReadClipboard(String error) {
    return 'Failed to read clipboard: $error';
  }

  @override
  String get img2pdfSettingsTooltip => 'PDF Settings';

  @override
  String get img2pdfImagesLabel => 'Images';

  @override
  String get img2pdfDropTitle => 'Drop images here';

  @override
  String get img2pdfDropSubtitle => 'Supports PNG, JPEG, WebP, BMP, GIF';

  @override
  String get img2pdfBrowseFiles => 'Browse Files';

  @override
  String get img2pdfPasteFromClipboard => 'Paste from Clipboard';

  @override
  String get img2pdfPickFromGallery => 'Pick from Gallery';

  @override
  String get img2pdfNoImagesYet => 'No images added yet';

  @override
  String get img2pdfNoImagesHint =>
      'Drop images here or use \"Add More\" to begin';

  @override
  String img2pdfPageNumber(int page) {
    return 'Page $page';
  }

  @override
  String get img2pdfPdfSettings => 'PDF Settings';

  @override
  String get img2pdfPageSize => 'Page Size';

  @override
  String get img2pdfFitToImage => 'Fit to Image';

  @override
  String get img2pdfOrientation => 'Orientation';

  @override
  String get img2pdfLandscape => 'Landscape';

  @override
  String get img2pdfJpegQuality => 'JPEG Quality';

  @override
  String get img2pdfImageCountSingle => '1 image';

  @override
  String img2pdfImageCountPlural(int count) {
    return '$count images';
  }

  @override
  String get img2pdfAddMore => 'Add More';

  @override
  String get img2pdfCreatePdf => 'Create PDF';

  @override
  String get img2pdfPreparing => 'Preparing…';

  @override
  String img2pdfProcessingImage(int done, int total) {
    return 'Processing image $done of $total…';
  }

  @override
  String get img2pdfSavingPdf => 'Saving PDF…';

  @override
  String img2pdfSavedTo(String path) {
    return 'PDF saved to $path';
  }

  @override
  String img2pdfSaveFailed(String error) {
    return 'Failed to save PDF: $error';
  }

  @override
  String img2pdfCreateFailed(String error) {
    return 'Failed to create PDF: $error';
  }

  @override
  String get imgViewDiscardChangesTitle => 'Discard changes?';

  @override
  String get imgViewDiscardChangesMessage =>
      'You have unsaved edits to this image. Leaving will discard them.';

  @override
  String get imgViewDiscard => 'Discard';

  @override
  String get imgViewKeepEditing => 'Keep editing';

  @override
  String get imgViewImageCopied => 'Image copied to clipboard';

  @override
  String get imgViewHideSettings => 'Hide settings';

  @override
  String get imgViewShowSettings => 'Show settings';

  @override
  String get imgViewEditImageTooltip => 'Edit image';

  @override
  String get imgViewCloseImage => 'Close image';

  @override
  String get imgViewEditImageDrawerTitle => 'Edit Image';

  @override
  String get imgViewUndo => 'Undo';

  @override
  String get imgViewRedo => 'Redo';

  @override
  String get imgViewCopyToClipboard => 'Copy to clipboard';

  @override
  String get imgViewDropZoneTitle => 'Drop an image here';

  @override
  String get imgViewDropZoneSubtitle =>
      'Supports PNG, JPEG, WebP, BMP, GIF, TIFF, ICO';

  @override
  String get imgViewTypeLabel => 'Images';

  @override
  String get imgViewBrowseFiles => 'Browse Files';

  @override
  String get imgViewPasteFromClipboard => 'Paste from Clipboard';

  @override
  String get imgViewUnsupportedTitle => 'Format cannot be displayed';

  @override
  String imgViewUnsupportedMessage(String name) {
    return '\"$name\" uses an image format the viewer cannot decode. Open it with a system app instead.';
  }

  @override
  String get imgViewOpenExternally => 'Open with system app';

  @override
  String get imgViewChooseAnother => 'Choose another image';

  @override
  String get imgViewOriginalFileDetails => 'Original File Details';

  @override
  String get imgViewMoreInformation => 'More Information';

  @override
  String get imgViewTransform => 'Transform';

  @override
  String get imgViewCroppingActive =>
      'Cropping Active. Adjust controls on the image display.';

  @override
  String get imgViewRedactingActive =>
      'Redacting Active. Adjust controls on the image display.';

  @override
  String get imgViewRotateLeft => 'Rotate 90° Left';

  @override
  String get imgViewRotateRight => 'Rotate 90° Right';

  @override
  String get imgViewFlipHorizontal => 'Flip Horizontally';

  @override
  String get imgViewFlipVertical => 'Flip Vertically';

  @override
  String get imgViewCrop => 'Crop';

  @override
  String get imgViewRedact => 'Redact';

  @override
  String get imgViewResizeImage => 'Resize Image';

  @override
  String get imgViewWidthLabel => 'Width (px)';

  @override
  String get imgViewAspectRatioLocked => 'Aspect ratio locked';

  @override
  String get imgViewAspectRatioUnlocked => 'Aspect ratio unlocked';

  @override
  String get imgViewHeightLabel => 'Height (px)';

  @override
  String get imgViewPreviewResize => 'Preview Resize';

  @override
  String get imgViewOutputFormat => 'Output Format';

  @override
  String get imgViewPreserveExif => 'Preserve EXIF Metadata';

  @override
  String get imgViewPreserveExifSubtitle =>
      'Keep GPS, camera tags, and date (JPEG only)';

  @override
  String imgViewCompressionQuality(int quality) {
    return 'Compression Quality: $quality%';
  }

  @override
  String get imgViewSaveImage => 'Save Image';

  @override
  String get imgViewShareImage => 'Share Image';

  @override
  String get imgViewDimensions => 'Dimensions';

  @override
  String get imgViewFileSize => 'File Size';

  @override
  String get imgViewRedactStyleHeader => 'Redaction Style & Shape';

  @override
  String get imgViewShapeLabel => 'Shape: ';

  @override
  String get imgViewShapeRectangle => 'Rectangle';

  @override
  String get imgViewShapeFreehand => 'Freehand';

  @override
  String get imgViewRedraw => 'Redraw';

  @override
  String get imgViewStyleSolid => 'Solid';

  @override
  String get imgViewStylePixelate => 'Pixelate';

  @override
  String get imgViewStyleBlur => 'Blur';

  @override
  String get imgViewColorLabel => 'Color: ';

  @override
  String imgViewBlockSize(int size) {
    return 'Block Size: $size px';
  }

  @override
  String imgViewBlurRadius(int radius) {
    return 'Blur Radius: $radius px';
  }

  @override
  String get imgViewRedactHint => 'Draw a path over the area to redact';

  @override
  String get imgViewApplyRedaction => 'Apply Redaction';

  @override
  String get imgViewCropPresetsHeader => 'Crop Presets';

  @override
  String get imgViewCropPresetFree => 'Free';

  @override
  String get imgViewCropPreset1x1 => '1:1 Square';

  @override
  String get imgViewCropPreset16x9 => '16:9 Widescreen';

  @override
  String get imgViewCropPreset4x3 => '4:3 Standard';

  @override
  String get imgViewCropPreset3x2 => '3:2 Photo';

  @override
  String get imgViewApplyCrop => 'Apply Crop';

  @override
  String get imgViewZoomOut => 'Zoom out';

  @override
  String get imgViewZoomIn => 'Zoom in';

  @override
  String get imgViewPreviousImage => 'Previous image';

  @override
  String get imgViewNextImage => 'Next image';

  @override
  String get imgViewGpsTitle => 'GPS Location Information';

  @override
  String get imgViewGpsLatitude => 'Latitude';

  @override
  String get imgViewGpsLongitude => 'Longitude';

  @override
  String get imgViewGpsCoordinatesDms => 'Coordinates (DMS)';

  @override
  String get imgViewOpenInMaps => 'Open in Maps';

  @override
  String get imgViewBrowseGallery => 'Browse Gallery';

  @override
  String get imgViewTakePhoto => 'Take Photo';

  @override
  String get imgViewExifThumbnailTitle => 'EXIF Embedded Thumbnail';

  @override
  String get imgViewMetadataDialogTitle => 'Metadata & EXIF Info';

  @override
  String get imgViewNoExifData => 'No EXIF metadata found in this image.';

  @override
  String get imgViewSegmentSubject => 'Segment Subject';

  @override
  String get imgViewSegmentSubjectTooltip =>
      'Isolate the subject from the background using ML';

  @override
  String get imgViewSegmentSubjectUnsupported =>
      'Subject segmentation is only supported on Android';

  @override
  String imgViewSegmentSubjectFailed(String error) {
    return 'Failed to segment subject: $error';
  }

  @override
  String get imgViewSegmentSubjectDownloading =>
      'Google Play Services is downloading the required machine learning model. Please wait a minute and try again.';

  @override
  String get imgViewExtractText => 'Extract Text';

  @override
  String get imgViewExtractTextTooltip =>
      'Extract text from the image using ML';

  @override
  String get imgViewExtractTextTitle => 'Extracted Text';

  @override
  String get imgViewExtractTextNoText => 'No text detected in the image.';

  @override
  String imgViewExtractTextFailed(String error) {
    return 'Failed to extract text: $error';
  }

  @override
  String get imgViewTextCopied => 'Text copied to clipboard';

  @override
  String get levelSensorsUnavailable => 'Sensors not available on this device.';

  @override
  String get levelCalibratedToZero => 'Surface calibrated to zero.';

  @override
  String get levelCalibrationReset => 'Calibration reset.';

  @override
  String get levelMode2Axis => '2-Axis';

  @override
  String get levelModeBeam => 'Beam';

  @override
  String get levelRuler => 'Ruler';

  @override
  String get levelCalibrateRuler => 'Calibrate Ruler';

  @override
  String get levelRotationLocked => 'Locked';

  @override
  String get levelLockRotation => 'Lock Rot.';

  @override
  String get levelWakeLock => 'Wake Lock';

  @override
  String get levelTolerance => 'TOLERANCE';

  @override
  String get levelSetZero => 'Set Zero';

  @override
  String get levelRulerCalibration => 'Ruler Calibration';

  @override
  String get levelRulerCalibrationHint =>
      'Hold a physical ruler against the screen edge. Adjust the scale until the markings match exactly.';

  @override
  String get levelPitch => 'Pitch';

  @override
  String get levelRoll => 'Roll';

  @override
  String get miscCalculatorCopied => 'Copied';

  @override
  String get miscCalculatorSciLabel => 'SCI';

  @override
  String get miscCalculatorHistLabel => 'HIST';

  @override
  String get miscCalculatorCopyResultTooltip => 'Copy result';

  @override
  String get miscCalculatorPasteTooltip => 'Paste from clipboard';

  @override
  String get miscCalculatorPasteInvalid => 'Clipboard has no usable number';

  @override
  String get miscCalculatorBackspaceTooltip => 'Backspace';

  @override
  String get miscCalculatorHistoryTitle => 'History';

  @override
  String get miscCalculatorNoHistory => 'No calculations yet';

  @override
  String get miscBatteryPowerStatus => 'Power Status';

  @override
  String get miscBatteryFullyCharged => 'Fully Charged';

  @override
  String get miscBatteryCharging => 'Charging';

  @override
  String get miscBatteryDischarging => 'Discharging';

  @override
  String get miscBatterySaverActive => 'Saver Active';

  @override
  String get miscBatteryChargingSlow => 'Slow Charging';

  @override
  String get miscBatteryChargingNormal => 'Charging';

  @override
  String get miscBatteryChargingFast => 'Fast Charging';

  @override
  String get miscBatteryVoltage => 'Voltage';

  @override
  String get miscBatteryCurrent => 'Current';

  @override
  String get miscBatteryPower => 'Power';

  @override
  String get miscDeviceInfoSystemOs => 'System & OS';

  @override
  String get miscDeviceInfoHardwareSpecs => 'Hardware Specs';

  @override
  String get miscDeviceInfoDisplayDetails => 'Display Details';

  @override
  String get miscDeviceInfoWindowsDisplayResolution =>
      'Current Display Resolution';

  @override
  String get miscDeviceInfoAppViewSize => 'App View Size';

  @override
  String get miscDeviceInfoAppViewPixels => 'App View Pixels';

  @override
  String get miscDeviceInfoDisplayScale => 'Display Scale';

  @override
  String get miscDeviceInfoOrientation => 'Orientation';

  @override
  String get miscDeviceInfoRefreshRate => 'Refresh Rate';

  @override
  String get miscDeviceInfoCpuModel => 'CPU Model';

  @override
  String get miscDeviceInfoCpuArchitecture => 'CPU Architecture';

  @override
  String get miscDeviceInfoGpuModel => 'GPU Model';

  @override
  String get miscDeviceInfoGpuVram => 'GPU VRAM';

  @override
  String get miscDeviceInfoSystemUptime => 'System Uptime';

  @override
  String get miscDeviceInfoWindowsUptime => 'Uptime Since Last Full Restart';

  @override
  String miscDeviceInfoUptimeDays(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String miscDeviceInfoUptimeHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String miscDeviceInfoStorageVolume(Object name) {
    return 'Storage: $name';
  }

  @override
  String get miscDeviceInfoFree => 'free';

  @override
  String get miscDeviceInfoWifiSsid => 'Wi-Fi SSID';

  @override
  String get miscDeviceInfoWifiSignal => 'Signal';

  @override
  String get miscDeviceInfoWifiLinkSpeed => 'Link Speed';

  @override
  String get miscDeviceInfoWifiFrequency => 'Frequency';

  @override
  String get miscDeviceInfoGeneralSettings => 'General Settings';

  @override
  String get miscDeviceInfoStorage => 'Storage & Memory';

  @override
  String get miscDeviceInfoNetwork => 'Network Connection';

  @override
  String get miscDeviceInfoSensors => 'Available Sensors';

  @override
  String get miscDeviceInfoAppInfo => 'Application Info';

  @override
  String miscMarkdownFailedToLoad(String error) {
    return 'Failed to load file: $error';
  }

  @override
  String miscMarkdownFailedToRead(String error) {
    return 'Failed to read file: $error';
  }

  @override
  String get miscMarkdownOpenTitle => 'Open a Markdown File';

  @override
  String get miscMarkdownDropSubtitle => 'Drag & drop a .md or .txt file here';

  @override
  String get miscMarkdownTypeLabel => 'Markdown';

  @override
  String get miscMarkdownReloaded => 'Reloaded from disk';

  @override
  String get miscMarkdownReloadNoChange => 'File unchanged';

  @override
  String get miscMarkdownReloadMissing => 'File no longer exists on disk';

  @override
  String get widgetMermaidOpen => 'Open diagram';

  @override
  String get widgetMermaidTitle => 'Diagram';

  @override
  String widgetMermaidOpenFailed(String error) {
    return 'Could not open diagram: $error';
  }

  @override
  String miscMarkdownLinkUnreachable(String link) {
    return 'Linked file not reachable: $link';
  }

  @override
  String get nfcEditorFormTitle => 'NDEF Record Creator';

  @override
  String get nfcTemplatePreset => 'Template Preset';

  @override
  String get nfcTemplateCustomRecord => 'Custom Record';

  @override
  String get nfcTemplateUrlHomepage => 'URL: Homepage Link';

  @override
  String get nfcTemplateTextNote => 'Text: Plain Note';

  @override
  String get nfcTemplateMimeJson => 'MIME: JSON Config';

  @override
  String get nfcTemplateMimeVcard => 'MIME: vCard Contact';

  @override
  String get nfcRecordType => 'Record Type (NDEF Format)';

  @override
  String get nfcRecordTypeUri => 'Well-known URI (URL)';

  @override
  String get nfcRecordTypeText => 'Well-known Text';

  @override
  String get nfcRecordTypeMime => 'MIME Media Payload';

  @override
  String get nfcUriTargetLink => 'URI Target Link';

  @override
  String get nfcUriHelperText =>
      'Auto-detects common prefixes (https://, http://, mailto:, file://) to save tag space.';

  @override
  String get nfcUriRequired => 'URI target link is required';

  @override
  String get nfcTextContent => 'Text Content';

  @override
  String get nfcTextContentHint => 'Enter note content...';

  @override
  String get nfcTextContentRequired => 'Text content is required';

  @override
  String get nfcLanguageCode => 'Language Code';

  @override
  String get nfcLanguageCodeHelper =>
      'Standard BCP 47 language identifier (e.g. en, fr, de, es).';

  @override
  String get nfcLanguageCodeRequired => 'Language code is required';

  @override
  String get nfcMimeType => 'MIME Type';

  @override
  String get nfcMimeTypeHelper =>
      'Official media type (e.g. application/json, text/vcard, image/png).';

  @override
  String get nfcMimeTypeRequired =>
      'A valid MIME type (e.g., type/subtype) is required';

  @override
  String get nfcMimePayloadData => 'MIME Payload Data';

  @override
  String get nfcMimePayloadHint =>
      'Enter JSON, vCard, or custom raw contents...';

  @override
  String get nfcPayloadRequired => 'Payload data is required';

  @override
  String get nfcGetHex => 'Get Hex';

  @override
  String get nfcWriteTag => 'Write Tag';

  @override
  String get nfcWriteTagHint =>
      'Write Tag active only when scanning a writable tag.';

  @override
  String get nfcHexInspectorTitle => 'NDEF Hex Inspector';

  @override
  String get nfcHexInspectorSubtitle =>
      'Validate, parse, or generate raw NDEF hex codes.';

  @override
  String get nfcPasteHexData => 'Paste NDEF Hex Data';

  @override
  String get nfcClearInput => 'Clear Input';

  @override
  String get nfcPasteHexToParsePrompt =>
      'Please paste some NDEF hex data to parse.';

  @override
  String get nfcParseHex => 'Parse Hex';

  @override
  String get nfcGeneratedHex => 'Generated NDEF Hex';

  @override
  String get nfcCopyGeneratedHex => 'Copy Generated Hex';

  @override
  String get nfcHexCopied => 'Generated NDEF Hex copied to clipboard.';

  @override
  String get nfcNoRecordsFound => 'No Records Found';

  @override
  String get nfcNoRecordsSubtitle =>
      'NDEF payload is empty or not scanned yet.';

  @override
  String nfcNdefRecords(int count) {
    return 'NDEF Records ($count)';
  }

  @override
  String get nfcRecordIndex => 'Record Index:';

  @override
  String get nfcLoadIntoEditor => 'Load into Editor';

  @override
  String get nfcRecordLoaded => 'Record loaded into Editor Form.';

  @override
  String get nfcCopyPayloadHex => 'Copy Payload Hex';

  @override
  String get nfcPayloadHexCopied => 'Payload Hex copied to clipboard.';

  @override
  String get nfcRawPayloadHex => 'Raw Payload (Hex):';

  @override
  String nfcSubtitleText(String lang, String encoding) {
    return 'Well-known Text [$lang | $encoding]';
  }

  @override
  String get nfcSubtitleUri => 'Well-known URI';

  @override
  String get nfcSubtitleCustom => 'Custom / Non-NDEF';

  @override
  String get nfcStop => 'Stop';

  @override
  String get nfcScan => 'Scan';

  @override
  String get nfcNoHardware => 'No Hardware';

  @override
  String get nfcScannerTitle => 'NFC Scanner';

  @override
  String get nfcScanningPrompt => 'Approach an NFC tag to scan';

  @override
  String get nfcScannerInactive => 'Scanner is inactive';

  @override
  String get nfcCardBrand => 'Card Brand';

  @override
  String get nfcCardNumber => 'Card Number';

  @override
  String get nfcCardholderName => 'Cardholder Name';

  @override
  String get nfcExpirationDate => 'Expiration Date';

  @override
  String get nfcApplicationAid => 'Application AID';

  @override
  String get nfcUidSerial => 'UID / Serial';

  @override
  String get nfcTechnologies => 'Technologies';

  @override
  String get nfcCapacity => 'Capacity';

  @override
  String get nfcWritable => 'Writable';

  @override
  String get nfcCardholderLabel => 'CARDHOLDER';

  @override
  String get nfcExpiresLabel => 'EXPIRES';

  @override
  String get nfcPaymentCard => 'Payment Card';

  @override
  String nfcSessionError(String message) {
    return 'NFC scan session error: $message';
  }

  @override
  String nfcTagDetected(String label) {
    return 'Tag detected — $label';
  }

  @override
  String nfcScanFailed(String error) {
    return 'Scan failed: $error';
  }

  @override
  String get nfcNoActiveTag => 'No active tag. Scan a tag first.';

  @override
  String get nfcTagNotWritable => 'Tag is not writable or NDEF is unsupported.';

  @override
  String get nfcWritingToTag => 'Writing to NFC tag...';

  @override
  String get nfcWriteSuccess => 'NDEF record written successfully!';

  @override
  String nfcWriteFailed(String error) {
    return 'Failed to write: $error';
  }

  @override
  String get nfcHexGenerated => 'NDEF hex generated! Copy it below.';

  @override
  String nfcHexGenerateError(String error) {
    return 'Error generating hex: $error';
  }

  @override
  String get nfcHexParsed => 'NDEF Hex parsed successfully!';

  @override
  String nfcHexParseFailed(String error) {
    return 'Failed to parse hex: $error';
  }

  @override
  String get nfcNoHardwareInfo =>
      'NFC hardware scanning is only supported on mobile devices. You can still paste, parse, edit, and generate NDEF hexadecimal configurations locally.';

  @override
  String get nfcHexEmulator => 'Hex Emulator';

  @override
  String nfcRecordsParsed(int count) {
    return '$count records parsed';
  }

  @override
  String notesFailedToLoadSharedFile(String error) {
    return 'Failed to load shared file: $error';
  }

  @override
  String get notesSaveKeepEditing => 'Save and keep editing';

  @override
  String get notesNoteSaved => 'Note saved';

  @override
  String notesFailedToSaveNote(String error) {
    return 'Failed to save note: $error';
  }

  @override
  String get notesDeleteNoteTitle => 'Delete Note';

  @override
  String get notesDeleteNoteMessage =>
      'Are you sure you want to delete this note?';

  @override
  String get notesNoteDeleted => 'Note deleted';

  @override
  String notesFailedToDeleteNote(String error) {
    return 'Failed to delete note: $error';
  }

  @override
  String notesImportedNoteFrom(String name) {
    return 'Imported note from \"$name\"';
  }

  @override
  String notesFailedToImportDroppedFile(String error) {
    return 'Failed to import dropped file: $error';
  }

  @override
  String get notesViewNoteTitle => 'View Note';

  @override
  String notesFailedToReadFile(String error) {
    return 'Failed to read file: $error';
  }

  @override
  String get notesBackupImportedSuccessfully => 'Backup imported successfully';

  @override
  String notesImportFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String notesFailedToExportNotes(String error) {
    return 'Failed to export notes: $error';
  }

  @override
  String get notesSyncConfigureServerUrl =>
      'Configure server URL in Cloud settings first';

  @override
  String notesSyncFinished(int pulled, int pushed, int deleted) {
    return 'Sync finished. Pulled: $pulled, Pushed: $pushed, Deleted: $deleted.';
  }

  @override
  String get notesSyncFailedEmpty => 'Sync failed: URL or User ID empty';

  @override
  String notesSyncFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get notesSearchHint => 'Search notes...';

  @override
  String get notesEmptyTitle => 'No Notes Found';

  @override
  String get notesEmptyDescription =>
      'Create a new note or drag and drop a Markdown (.md) file to import.';

  @override
  String notesArchiveEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get notesThreadTitle => 'Thread';

  @override
  String notesThreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get notesFollowUpsTitle => 'Follow-ups';

  @override
  String notesFollowUpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count follow-ups',
      one: '1 follow-up',
    );
    return '$_temp0';
  }

  @override
  String get notesNoFollowUps => 'No follow-ups yet';

  @override
  String get notesAddFollowUp => 'Add follow-up';

  @override
  String notesFollowUpOf(String title) {
    return 'Follow-up to \"$title\"';
  }

  @override
  String get notesAttachToNote => 'Attach to note...';

  @override
  String get notesAttachPickerTitle => 'Choose parent note';

  @override
  String get notesAttachSearchHint => 'Search notes...';

  @override
  String get notesAttachFailed =>
      'Cannot attach: that note is part of this thread';

  @override
  String get notesDetachFromParent => 'Detach from parent';

  @override
  String get notesDetached => 'Note detached';

  @override
  String get notesAttached => 'Note attached';

  @override
  String get notesOrphanHint => 'Parent note not available';

  @override
  String notesDeleteWithFollowUpsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This note has $count follow-ups. Delete them too?',
      one: 'This note has 1 follow-up. Delete it too?',
    );
    return '$_temp0';
  }

  @override
  String get notesDeleteWithFollowUps => 'Delete all';

  @override
  String get notesDeleteKeepFollowUps => 'Keep follow-ups';

  @override
  String get notesThreadSortTooltip => 'Follow-up order';

  @override
  String get notesThreadSortCreated => 'Oldest first (created)';

  @override
  String get notesThreadSortUpdated => 'Recently changed first';

  @override
  String get notesExportThreadPdf => 'Export thread as PDF';

  @override
  String get notesSyncWithCloud => 'Sync with Cloud';

  @override
  String get notesImportMarkdownFile => 'Import Markdown file';

  @override
  String get notesImportJsonBackup => 'Import JSON Backup';

  @override
  String get notesExportJsonBackup => 'Export JSON Backup';

  @override
  String get notesEditorHint => 'Write notes here... (Markdown supported)';

  @override
  String get notesEditorNoPreview => 'Nothing to preview yet';

  @override
  String get notesUnsavedChangesTitle => 'Unsaved Changes';

  @override
  String get notesUnsavedChangesMessage =>
      'You have unsaved changes. Do you want to discard them?';

  @override
  String get notesKeepEditing => 'Keep Editing';

  @override
  String get notesDiscard => 'Discard';

  @override
  String get notesExportPdf => 'Export PDF';

  @override
  String get notesCreateNoteTitle => 'Create Note';

  @override
  String get notesEditNoteTitle => 'Edit Note';

  @override
  String get notesEditorToolbarTitle => 'Formatting Tools';

  @override
  String get notesEditorTagsTitle => 'Tags';

  @override
  String get notesTabWrite => 'Write';

  @override
  String get notesTabPreview => 'Preview';

  @override
  String get notesToggleSourceMode => 'Show Markdown Source';

  @override
  String get notesToggleLiveMode => 'Show Styled Preview';

  @override
  String get notesModeLiveTooltip => 'Live Editor (with markdown syntax)';

  @override
  String get notesModeSourceTooltip => 'Markdown Source (raw text)';

  @override
  String get notesModePreviewTooltip => 'Preview (without markdown syntax)';

  @override
  String get notesToolbarImage => 'Insert Image';

  @override
  String get notesImageSourceTitle => 'Insert Image';

  @override
  String get notesImageSourceGallery => 'Choose from Gallery';

  @override
  String get notesImageSourceCamera => 'Take Photo';

  @override
  String get notesImageSourceClipboard => 'Paste from Clipboard';

  @override
  String get notesImageSourceClipboardEmpty => 'No image in clipboard';

  @override
  String get notesImageProcessing => 'Processing image...';

  @override
  String get notesToolbarBold => 'Bold';

  @override
  String get notesToolbarItalic => 'Italic';

  @override
  String get notesToolbarStrikethrough => 'Strikethrough';

  @override
  String get notesToolbarH1 => 'H1';

  @override
  String get notesToolbarH2 => 'H2';

  @override
  String get notesToolbarH3 => 'H3';

  @override
  String get notesToolbarList => 'List';

  @override
  String get notesToolbarTodo => 'Todo';

  @override
  String get notesToolbarLink => 'Link';

  @override
  String get notesToolbarCode => 'Code';

  @override
  String get notesToolbarCodeBlock => 'Code Block';

  @override
  String get notesUntitledNote => 'Untitled Note';

  @override
  String get notesExportMd => 'Export MD';

  @override
  String notesUpdatedAt(String date) {
    return 'Updated: $date';
  }

  @override
  String get notesDropZoneUnsupportedFile =>
      'Only Markdown (.md) or Text (.txt) files are supported';

  @override
  String get notesDropZoneTitle => 'Drop Markdown file here';

  @override
  String get notesAddTagHint => 'Add tag...';

  @override
  String get pdfEditDownload => 'Download';

  @override
  String get pdfEditOpenInViewer => 'Open in Viewer';

  @override
  String pdfEditSignTitle(String fileName) {
    return 'Sign: $fileName';
  }

  @override
  String pdfEditSignOpenError(String error) {
    return 'Failed to open PDF: $error';
  }

  @override
  String pdfEditSignFailed(String error) {
    return 'Signing failed: $error';
  }

  @override
  String get pdfEditSignPrevPage => 'Previous page';

  @override
  String get pdfEditSignNextPage => 'Next page';

  @override
  String pdfEditSignPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get pdfEditSignDragHint =>
      'Drag to position · resize/rotate at the handles';

  @override
  String get pdfEditSignTapHint => 'Tap a signature above';

  @override
  String get pdfEditSignStamping => 'Stamping signature…';

  @override
  String get pdfEditSignDoneTitle => 'Signature Placed';

  @override
  String pdfEditSignDoneSize(String size) {
    return 'Signed PDF size: $size';
  }

  @override
  String pdfEditFlattenTitle(String fileName) {
    return 'Flatten: $fileName';
  }

  @override
  String get pdfEditFlattenHeadline => 'Flatten PDF to Images';

  @override
  String get pdfEditFlattenDescription =>
      'Each page will be rendered as an image and embedded into a new PDF. This makes the content non-selectable and prevents text extraction.';

  @override
  String pdfEditFlattenDpi(int dpi) {
    return 'Resolution (DPI): $dpi';
  }

  @override
  String get pdfEditFlattenDpiHint =>
      'Higher DPI = larger file size but better quality';

  @override
  String pdfEditFlattenJpegQuality(int quality) {
    return 'JPEG Quality: $quality%';
  }

  @override
  String get pdfEditFlattenJpegQualityHint =>
      'Higher quality = larger file size';

  @override
  String get pdfEditFlattenStart => 'Start Flattening';

  @override
  String pdfEditFlattenProgress(int done, int total) {
    return 'Rendering page $done of $total…';
  }

  @override
  String pdfEditFlattenPagesTotal(int count) {
    return '$count pages total';
  }

  @override
  String pdfEditFlattenFailed(String error) {
    return 'Flatten failed: $error';
  }

  @override
  String get pdfEditFlattenDoneTitle => 'Flattening Complete';

  @override
  String pdfEditFlattenDoneSize(String size) {
    return 'New PDF size: $size';
  }

  @override
  String pdfEditRedactTitle(String fileName) {
    return 'Redact: $fileName';
  }

  @override
  String pdfEditRedactFailed(String error) {
    return 'Redaction failed: $error';
  }

  @override
  String pdfEditRedactPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get pdfEditRedactDrawHint => 'Drag to draw a redaction rectangle';

  @override
  String get pdfEditRedactModeDraw => 'Draw';

  @override
  String get pdfEditRedactModeNavigate => 'Navigate';

  @override
  String get pdfEditRedactModeSelect => 'Select Text';

  @override
  String get pdfEditRedactProcessing => 'Applying redactions…';

  @override
  String get pdfEditRedactDoneTitle => 'Redaction Complete';

  @override
  String pdfEditRedactDoneSize(String size) {
    return 'Redacted PDF size: $size';
  }

  @override
  String get pdfEditRedactRedactSelected => 'Redact Selected';

  @override
  String get pdfEditRedactSelectHint =>
      'Select text in the document, then tap \"Redact Selected\"';

  @override
  String get pdfEditRedactFindTooltip => 'Find text';

  @override
  String get pdfEditRedactFindTitle => 'Find Text to Redact';

  @override
  String get pdfEditRedactFindFieldLabel => 'Search text';

  @override
  String get pdfEditRedactFindMarkAll => 'Mark All';

  @override
  String pdfEditRedactFoundCount(int count) {
    return '$count occurrence(s) marked';
  }

  @override
  String pdfEditMetaTitle2(String fileName) {
    return 'Metadata: $fileName';
  }

  @override
  String get pdfEditMetaReload => 'Reload metadata';

  @override
  String get pdfEditMetaLoadFailed => 'Failed to load metadata';

  @override
  String pdfEditMetaLoadError(String error) {
    return 'Failed to load metadata: $error';
  }

  @override
  String pdfEditMetaRemoveSecurityError(String error) {
    return 'Failed to remove security: $error';
  }

  @override
  String pdfEditMetaSaveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get pdfEditMetaSpecsTitle => 'Document Specifications';

  @override
  String get pdfEditMetaFileName => 'File Name';

  @override
  String get pdfEditMetaFileSize => 'File Size';

  @override
  String get pdfEditMetaPageCount => 'Page Count';

  @override
  String get pdfEditMetaPdfVersion => 'PDF Version';

  @override
  String get pdfEditMetaPageDimensions => 'Page Dimensions';

  @override
  String get pdfEditMetaMetadataTitle => 'Document Metadata';

  @override
  String get pdfEditMetaTitle => 'Title';

  @override
  String get pdfEditMetaAuthor => 'Author';

  @override
  String get pdfEditMetaSubject => 'Subject';

  @override
  String get pdfEditMetaKeywords => 'Keywords';

  @override
  String get pdfEditMetaCreator => 'Creator';

  @override
  String get pdfEditMetaProducer => 'Producer';

  @override
  String get pdfEditMetaCreationDate => 'Creation Date';

  @override
  String get pdfEditMetaModDate => 'Modification Date';

  @override
  String get pdfEditMetaTrapped => 'Trapped';

  @override
  String get pdfEditMetaSecurityTitle => 'Security & Restrictions';

  @override
  String get pdfEditMetaEncrypted => 'Encrypted';

  @override
  String pdfEditMetaEncryptedYes(String revision) {
    return 'Yes (Revision $revision)';
  }

  @override
  String get pdfEditMetaUnknown => 'unknown';

  @override
  String get pdfEditMetaRestrictions => 'Restrictions';

  @override
  String get pdfEditMetaPermAllowed => 'Allowed';

  @override
  String get pdfEditMetaPermRestricted => 'Restricted';

  @override
  String get pdfEditMetaPermPrintLow => 'Printing (Low Resolution)';

  @override
  String get pdfEditMetaPermPrintHigh => 'High-Quality Printing';

  @override
  String get pdfEditMetaPermModifyContent => 'Modifying Document Content';

  @override
  String get pdfEditMetaPermCopyExtract => 'Content Copying & Extraction';

  @override
  String get pdfEditMetaPermAnnotations => 'Adding/Modifying Annotations';

  @override
  String get pdfEditMetaPermForms => 'Filling Interactive Forms';

  @override
  String get pdfEditMetaPermAccessibility => 'Accessibility Extraction';

  @override
  String get pdfEditMetaPermAssembly => 'Document Assembly';

  @override
  String get pdfEditMetaRemovePassword => 'Remove Password & Save Copy';

  @override
  String get pdfEditMetaDoneTitle => 'Security Removal Complete';

  @override
  String pdfEditExtractTitle(String fileName) {
    return 'Extract Images: $fileName';
  }

  @override
  String pdfEditExtractSelectionCount(int selected, int total) {
    return '$selected selected / $total total';
  }

  @override
  String get pdfEditExtractHideControls => 'Hide controls';

  @override
  String get pdfEditExtractShowControls => 'Show controls';

  @override
  String get pdfEditExtractSelectAll => 'Select All';

  @override
  String get pdfEditExtractClearSelection => 'Clear Selection';

  @override
  String get pdfEditExtractDownloadSelected => 'Download Selected';

  @override
  String get pdfEditExtractDownloadAllZip => 'Download All (ZIP)';

  @override
  String get pdfEditExtractEmpty => 'No embedded images found in this PDF';

  @override
  String get pdfEditExtractScanning => 'Scanning PDF…';

  @override
  String pdfEditExtractScanningObjects(int done, int total) {
    return 'Scanning PDF objects $done of $total…';
  }

  @override
  String pdfEditExtractPreparingImages(int done, int total) {
    return 'Preparing images $done of $total…';
  }

  @override
  String pdfEditExtractImagesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images found',
      one: '1 image found',
    );
    return '$_temp0';
  }

  @override
  String pdfEditExtractFailed(String error) {
    return 'Image extraction failed: $error';
  }

  @override
  String pdfEditExtractCreatingZip(int done, int total) {
    return 'Creating ZIP $done of $total…';
  }

  @override
  String get pdfEditExtractZipReady => 'ZIP ready';

  @override
  String pdfEditExtractZipFailed(String error) {
    return 'ZIP export failed: $error';
  }

  @override
  String pdfEditExtractImagePageDimensions(int page, int width, int height) {
    return 'Page $page - ${width}x$height';
  }

  @override
  String pdfEditExtractImageBpp(String value) {
    return 'BPP: $value';
  }

  @override
  String pdfEditExtractImageFilter(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get pdfEditExtractPreview => 'Preview';

  @override
  String get pdfNavPasswordTitle => 'Password Protected PDF';

  @override
  String pdfNavPasswordMessage(String fileName) {
    return 'Enter password for $fileName.';
  }

  @override
  String get pdfNavOpenCanceled =>
      'PDF open canceled. Select another file or try again.';

  @override
  String get pdfNavTypeLabel => 'PDFs';

  @override
  String get pdfNavDropZoneTitle => 'Open a PDF File';

  @override
  String get pdfNavDropZoneSubtitle => 'Drag & drop a .pdf file here';

  @override
  String get pdfNavDocumentFallback => 'Document';

  @override
  String get pdfNavBookmarks => 'Bookmarks';

  @override
  String get pdfNavNoBookmarks => 'No bookmarks available';

  @override
  String get pdfNavSearchText => 'Search Text';

  @override
  String get pdfNavMore => 'More';

  @override
  String get pdfNavModeView => 'View';

  @override
  String get pdfNavModePlaceSignature => 'Place Signature';

  @override
  String get pdfNavModeOrganizePages => 'Organize Pages';

  @override
  String get pdfNavModeFlattenPdf => 'Flatten PDF';

  @override
  String get pdfNavModeExtractImages => 'Extract Images';

  @override
  String get pdfNavModeExtractText => 'Extract Text';

  @override
  String pdfExtractTextTitle(String fileName) {
    return 'Extract Text: $fileName';
  }

  @override
  String pdfExtractTextProgress(int current, int total) {
    return 'Extracting text… $current/$total';
  }

  @override
  String get pdfExtractTextEmpty =>
      'No extractable text found in this PDF. It may be scanned or image-only.';

  @override
  String pdfExtractTextFailed(String error) {
    return 'Failed to extract text: $error';
  }

  @override
  String get pdfExtractTextCopy => 'Copy';

  @override
  String get pdfExtractTextCopied => 'Text copied to clipboard';

  @override
  String get pdfExtractTextSave => 'Save as .txt';

  @override
  String get pdfExtractTextAskHint => 'Ask a question about this text…';

  @override
  String get pdfExtractTextAskSend => 'Ask';

  @override
  String get pdfExtractTextThinking => 'Thinking…';

  @override
  String get pdfExtractTextTruncatedNote =>
      'Note: only the first part of the text is sent to the on-device AI.';

  @override
  String get textToolsSummarize => 'Summarize';

  @override
  String get textToolsKeywords => 'Keywords';

  @override
  String get textToolsSourceAi => 'AI answer';

  @override
  String get textToolsSourceOffline =>
      'Offline result — best-matching passages';

  @override
  String get textToolsSummaryTitle => 'Summary (offline)';

  @override
  String get textToolsKeywordsTitle => 'Keywords (offline)';

  @override
  String get genaiOfflineAnalysisActive =>
      'On-device AI unavailable — offline text analysis is active.';

  @override
  String get pdfNavModeMetadata => 'Metadata';

  @override
  String get pdfNavModeRedact => 'Redact PDF';

  @override
  String get pdfNavCloseSearch => 'Close Search';

  @override
  String get pdfNavSearchHint => 'Search text...';

  @override
  String get pdfNavPrevMatch => 'Previous Match';

  @override
  String get pdfNavNextMatch => 'Next Match';

  @override
  String get pdfNavShareFile => 'Share File';

  @override
  String get pdfNavSaveToDownloads => 'Save to Downloads';

  @override
  String pdfNavPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String pdfNavPageLoading(int current) {
    return 'Page $current...';
  }

  @override
  String get pdfNavPrevPage => 'Previous Page';

  @override
  String get pdfNavNextPage => 'Next Page';

  @override
  String get pdfNavZoomOut => 'Zoom Out';

  @override
  String get pdfNavZoomReset => 'Reset Zoom';

  @override
  String get pdfNavZoomIn => 'Zoom In';

  @override
  String get pdfNavPageLayout => 'Page Layout';

  @override
  String get pdfNavLayoutVertical => 'Continuous';

  @override
  String get pdfNavLayoutHorizontal => 'Side by Side';

  @override
  String get pdfNavLayoutDoublePage => 'Two Pages';

  @override
  String pdfNavOrganizeTitle(String fileName) {
    return 'Organize: $fileName';
  }

  @override
  String get pdfNavOrganizeInsertTooltip => 'Insert pages from another PDF';

  @override
  String get pdfNavOrganizeApplyTooltip => 'Apply changes';

  @override
  String pdfNavOrganizePageCountHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0 - drag to reorder, tap to preview';
  }

  @override
  String get pdfNavOrganizeNoPages => 'No pages';

  @override
  String pdfViewerShareFailed(String error) {
    return 'Failed to share file: $error';
  }

  @override
  String pdfNavOrganizeLoadFailed(String error) {
    return 'Failed to load PDF: $error';
  }

  @override
  String pdfNavOrganizeOpenFailed(String error) {
    return 'Failed to open PDF: $error';
  }

  @override
  String pdfNavOrganizeReorganizeFailed(String error) {
    return 'Failed to reorganize: $error';
  }

  @override
  String get pdfNavOrganizeCannotDeleteLastPage =>
      'Cannot delete the last page';

  @override
  String get pdfNavOrganizeRemovePageTitle => 'Remove Page';

  @override
  String pdfNavOrganizeRemovePageMessage(int pageNumber) {
    return 'Remove page $pageNumber?';
  }

  @override
  String pdfNavOrganizeInsertDialogTitle(String srcName) {
    return 'Insert Pages from \"$srcName\"';
  }

  @override
  String get pdfNavOrganizeNoPagesFound => 'No pages found';

  @override
  String pdfNavOrganizePageNumber(int pageNumber) {
    return 'Page $pageNumber';
  }

  @override
  String get pdfNavOrientationPortrait => 'Portrait';

  @override
  String get pdfNavOrientationLandscape => 'Landscape';

  @override
  String get pdfNavDeselectAll => 'Deselect All';

  @override
  String get pdfNavSelectAll => 'Select All';

  @override
  String pdfNavOrganizeInsertCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Insert $count pages',
      one: 'Insert 1 page',
    );
    return '$_temp0';
  }

  @override
  String get pdfNavOrganizeComplete => 'Organizing Complete';

  @override
  String pdfNavOrganizeNewSize(String size) {
    return 'New PDF size: $size';
  }

  @override
  String get pdfNavDownload => 'Download';

  @override
  String get pdfNavOpenInViewer => 'Open in Viewer';

  @override
  String get sigAdvancedSettings => 'Advanced settings';

  @override
  String get sigTabDraw => 'Draw';

  @override
  String get sigTabSaved => 'Saved';

  @override
  String get sigSavedToDownloads => 'Signature saved to Downloads';

  @override
  String get sigCopiedToClipboard => 'Signature copied to clipboard';

  @override
  String get sigSaved => 'Signature saved';

  @override
  String get sigDeleteTitle => 'Delete signature?';

  @override
  String get sigDeleteContent => 'This signature will be removed.';

  @override
  String get sigUndo => 'Undo';

  @override
  String get sigRedo => 'Redo';

  @override
  String get sigPng => 'PNG';

  @override
  String get sigSvg => 'SVG';

  @override
  String get sigAdvanced => 'Advanced';

  @override
  String get sigReduceLines => 'Reduce lines (RDP)';

  @override
  String get sigMoveTolerance => 'Move tolerance';

  @override
  String get sigMinWidthFactor => 'Min width factor';

  @override
  String get sigMaxWidthFactor => 'Max width factor';

  @override
  String get sigVelocitySensitivity => 'Velocity sensitivity';

  @override
  String get sigVelocityInfluence => 'Velocity influence';

  @override
  String get sigPressureInfluence => 'Pressure influence';

  @override
  String get sigWidthSmoothing => 'Width smoothing';

  @override
  String get sigExportDpi => 'Export DPI';

  @override
  String get sigLoad => 'Load';

  @override
  String get widgetPasswordLabel => 'Password';

  @override
  String get widgetPasswordShow => 'Show password';

  @override
  String get widgetPasswordHide => 'Hide password';

  @override
  String widgetFileDropFailedToSelect(String error) {
    return 'Failed to select file: $error';
  }

  @override
  String widgetFileDropOnlyFilesSupported(String extensions) {
    return 'Only $extensions files are supported';
  }

  @override
  String get widgetFileDropReleaseToLoad => 'Release to load file';

  @override
  String get widgetMarkdownReload => 'Reload from disk';

  @override
  String get widgetMarkdownExportMarkdown => 'Export Markdown';

  @override
  String get widgetMarkdownExportPdf => 'Export PDF';

  @override
  String widgetMarkdownUpdated(String date) {
    return 'Updated: $date';
  }

  @override
  String get widgetMarkdownNoContent => 'No additional content';

  @override
  String get widgetMarkdownImageEnlarge => 'Tap to enlarge';

  @override
  String get widgetImageCopied => 'Image copied to clipboard';

  @override
  String get widgetImageCopyFailed => 'Could not copy the image.';

  @override
  String get widgetMarkdownFrontmatter => 'Frontmatter';

  @override
  String widgetMarkdownFrontmatterInvalid(String error) {
    return 'Invalid frontmatter YAML: $error';
  }

  @override
  String get widgetMarkdownCodeCopy => 'Copy code';

  @override
  String get widgetMarkdownCodeCopied => 'Code copied';

  @override
  String widgetMarkdownCodeLanguageAuto(String language) {
    return '$language · auto';
  }

  @override
  String get widgetMarkdownCodeCollapse => 'Collapse code';

  @override
  String get widgetMarkdownCodeExpand => 'Expand code';

  @override
  String widgetMarkdownCodeLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String get widgetToolChooserOpenFile => 'Open File';

  @override
  String get widgetToolChooserChooseTool => 'Choose a tool to open:';

  @override
  String get widgetToolChooserAlwaysUseTool =>
      'Always use this tool for this file type';

  @override
  String get sectionTitleDevices => 'Devices';

  @override
  String get sectionTitleUtilities => 'Utilities';

  @override
  String get toolNameCalculator => 'Calculator';

  @override
  String get toolDescCalculator => 'Basic and scientific calculations';

  @override
  String get toolNameBubbleLevel => 'Bubble Level';

  @override
  String get toolDescBubbleLevel => 'Precision spirit level using sensors';

  @override
  String get toolNameEmfDetector => 'EMF Detector';

  @override
  String get toolDescEmfDetector => 'Detect electromagnetic fields';

  @override
  String get toolNameDeviceInfo => 'Device Info';

  @override
  String get toolDescDeviceInfo => 'Battery, sensors, and system information';

  @override
  String get toolNameNfcTagLab => 'NFC Tag Lab';

  @override
  String get toolDescNfcTagLab =>
      'Scan NFC targets, decode NDEF, classify signatures, and write tags.';

  @override
  String get toolNamePdfViewer => 'PDF Viewer';

  @override
  String get toolDescPdfViewer => 'View PDF files fullscreen with ease';

  @override
  String get toolNameNotes => 'Notes';

  @override
  String get toolDescNotes =>
      'Simple note taking tool with Markdown support and backend sync';

  @override
  String get toolNameGroceryList => 'Grocery List';

  @override
  String get toolDescGroceryList =>
      'Create grocery lists with quantities, reusable items, and check-off tracking';

  @override
  String get groceryNoItems => 'No items in your grocery list';

  @override
  String get groceryAddItem => 'Add Item';

  @override
  String get groceryEditItem => 'Edit Item';

  @override
  String get groceryItemName => 'Item name';

  @override
  String get groceryAmount => 'Qty';

  @override
  String get groceryUnit => 'Unit';

  @override
  String get groceryAdd => 'Add';

  @override
  String get groceryUpdate => 'Update';

  @override
  String get groceryClearBought => 'Clear bought';

  @override
  String get groceryReAddBought => 'Re-add bought';

  @override
  String get groceryExport => 'Export';

  @override
  String get groceryImport => 'Import';

  @override
  String groceryConfirmClearBought(int count) {
    return 'Remove $count bought item(s)?';
  }

  @override
  String groceryConfirmDelete(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String groceryImportComplete(int imported, int skipped) {
    return 'Import complete! Imported: $imported, Skipped: $skipped (duplicates).';
  }

  @override
  String groceryImportFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String groceryItemsCount(int unchecked, int checked) {
    return '$unchecked to buy, $checked bought';
  }

  @override
  String get groceryAllBoughtMovedBack =>
      'All bought items moved back to list.';

  @override
  String get grocerySync => 'Sync';

  @override
  String get toolNameMarkdownViewer => 'Markdown Viewer';

  @override
  String get toolDescMarkdownViewer =>
      'View Markdown files fullscreen with ease';

  @override
  String get toolNameImageViewer => 'Image Viewer';

  @override
  String get toolDescImageViewer =>
      'View, zoom, resize, and convert image formats';

  @override
  String get toolNameFastDrop => 'Fast Drop';

  @override
  String get toolDescFastDrop =>
      'Quickly drop files or paste clipboard data to the server for temporary storage and sharing';

  @override
  String get toolNameImagesToPdf => 'Images to PDF';

  @override
  String get toolDescImagesToPdf =>
      'Convert multiple images into a single PDF document';

  @override
  String get toolNameChiptune => 'Chiptune Player';

  @override
  String get toolDescChiptune => 'Play tracker modules and audio files';

  @override
  String get toolNameFocusNoise => 'Focus Noise & Breathing';

  @override
  String get toolDescFocusNoise =>
      'Ambient noise player with guided breathing patterns';

  @override
  String get toolNameSignatures => 'Signature Creator';

  @override
  String get toolDescSignatures =>
      'Draw signatures and export them as transparent PNG or SVG';

  @override
  String get toolNameQrCode => 'QR Code';

  @override
  String get toolDescQrCode =>
      'Scan QR codes with the camera or an image, and create your own';

  @override
  String get qrTabScan => 'Scan';

  @override
  String get qrTabCreate => 'Create';

  @override
  String get qrModeCamera => 'Camera';

  @override
  String get qrModeImage => 'Image';

  @override
  String get qrScannerEngineZxing => 'ZXing';

  @override
  String get qrScannerEngineMlKit => 'ML Kit';

  @override
  String get qrCameraZoom => 'Zoom';

  @override
  String get qrCameraTorch => 'Flashlight';

  @override
  String get qrImagesLabel => 'Images';

  @override
  String get qrScanDropTitle => 'Scan a QR code from an image';

  @override
  String get qrScanDropSubtitle => 'Drop an image here, or browse to pick one';

  @override
  String get qrBrowseImage => 'Browse image';

  @override
  String get qrPasteImage => 'Paste image';

  @override
  String get qrPickFromGallery => 'Pick from gallery';

  @override
  String get qrNoCodeFound => 'No QR code found in the image';

  @override
  String get qrNoImageInClipboard => 'No image in the clipboard';

  @override
  String get qrScanAgain => 'Scan again';

  @override
  String get qrResultOpen => 'Open';

  @override
  String get qrActionCopy => 'Copy';

  @override
  String get qrActionShare => 'Share';

  @override
  String get qrCopied => 'Copied to clipboard';

  @override
  String get qrOpenFailed => 'Could not open this content';

  @override
  String get qrKindLink => 'Link';

  @override
  String get qrKindWifi => 'Wi-Fi network';

  @override
  String get qrKindEmail => 'Email';

  @override
  String get qrKindPhone => 'Phone number';

  @override
  String get qrKindSms => 'SMS';

  @override
  String get qrKindLocation => 'Location';

  @override
  String get qrKindContact => 'Contact';

  @override
  String get qrKindText => 'Text';

  @override
  String get qrKindFido => 'Passkey Request';

  @override
  String get qrKindOtp => '2FA / Authenticator';

  @override
  String get qrKindMath => 'Mathematical Expression';

  @override
  String get qrKindCoordinate => 'Coordinates';

  @override
  String get qrKindNumber => 'Numeric Value';

  @override
  String get qrResultFulfillPasskey => 'Fulfill Passkey';

  @override
  String get qrResultOpenAuthenticator => 'Add to Authenticator';

  @override
  String get qrResultCalculate => 'Calculate';

  @override
  String get qrResultShowOnMap => 'Show on Map';

  @override
  String get qrResultConvertUnit => 'Convert Unit';

  @override
  String get qrResultUseInCalc => 'Use in Calculator';

  @override
  String get qrResultSimulatePasskey => 'Simulate Passkey';

  @override
  String get qrPasskeySimTitle => 'Passkey Simulator';

  @override
  String get qrPasskeySimSuccess =>
      'Mock Passkey successfully signed the request!';

  @override
  String get qrPasskeySimPrompt =>
      'Confirm biometric fingerprint or PIN to authorize authentication.';

  @override
  String get qrPasskeySimUser => 'User: alice@example.com';

  @override
  String get qrPasskeySimDomain => 'Domain: secure.login';

  @override
  String get qrTypeText => 'Text';

  @override
  String get qrTypeUrl => 'URL';

  @override
  String get qrTypeWifi => 'Wi-Fi';

  @override
  String get qrTypeEmail => 'Email';

  @override
  String get qrTypePhone => 'Phone';

  @override
  String get qrTypeSms => 'SMS';

  @override
  String get qrTypeGeo => 'Location';

  @override
  String get qrTypeVcard => 'Contact';

  @override
  String get qrFieldText => 'Text';

  @override
  String get qrFieldUrl => 'URL';

  @override
  String get qrFieldSsid => 'Network name (SSID)';

  @override
  String get qrFieldPassword => 'Password';

  @override
  String get qrFieldEncryption => 'Encryption';

  @override
  String get qrFieldHidden => 'Hidden network';

  @override
  String get qrEncWpa => 'WPA/WPA2';

  @override
  String get qrEncWep => 'WEP';

  @override
  String get qrEncNone => 'None';

  @override
  String get qrFieldEmail => 'Email address';

  @override
  String get qrFieldSubject => 'Subject';

  @override
  String get qrFieldBody => 'Message';

  @override
  String get qrFieldPhone => 'Phone number';

  @override
  String get qrFieldMessage => 'Message';

  @override
  String get qrFieldLatitude => 'Latitude';

  @override
  String get qrFieldLongitude => 'Longitude';

  @override
  String get qrFieldName => 'Full name';

  @override
  String get qrFieldOrganization => 'Organization';

  @override
  String get qrCreatePlaceholder => 'Fill in the fields to generate a QR code';

  @override
  String get qrEncodeFailed => 'Content is too long to encode as a QR code';

  @override
  String get qrActionSave => 'Save';

  @override
  String get qrActionCopyImage => 'Copy image';

  @override
  String get qrImageCopied => 'QR image copied to clipboard';

  @override
  String get qrCopyImageFailed => 'Could not copy the QR image';

  @override
  String get qrSavedToDownloads => 'QR code saved to Downloads folder';

  @override
  String qrSavedTo(String path) {
    return 'QR code saved to $path';
  }

  @override
  String qrSaveFailed(String error) {
    return 'Failed to save QR code: $error';
  }

  @override
  String get toolNameDocumentScanner => 'Document Scanner';

  @override
  String get toolDescDocumentScanner =>
      'Scan documents via camera, adjust crop/skew, apply filters, and compile to PDF';

  @override
  String get docScanNoPages => 'No scanned pages yet';

  @override
  String get docScanAddHint => 'Add pages using the camera or gallery';

  @override
  String docScanPageTitle(int number) {
    return 'Page $number';
  }

  @override
  String docScanFilterLabel(String filter) {
    return 'Filter: $filter';
  }

  @override
  String docScanRotationLabel(int rotation) {
    return 'Rot: $rotation°';
  }

  @override
  String docScanSizeLabel(int width, int height) {
    return 'Size: ${width}x$height';
  }

  @override
  String docScanEditPageTitle(int number) {
    return 'Edit Page $number';
  }

  @override
  String get docScanRotateL => 'Rotate L';

  @override
  String get docScanRotateR => 'Rotate R';

  @override
  String get docScanCropWarp => 'Crop & Warp';

  @override
  String get docScanFiltersHeading => 'Filters';

  @override
  String get docScanFilterOriginal => 'Original';

  @override
  String get docScanFilterGrayscale => 'Grayscale';

  @override
  String get docScanFilterBw => 'B&W';

  @override
  String get docScanFilterClean => 'Clean Doc';

  @override
  String get docScanClearTitle => 'Clear All Pages';

  @override
  String get docScanClearMessage =>
      'Are you sure you want to delete all scanned pages? This cannot be undone.';

  @override
  String get docScanClearConfirm => 'Delete All';

  @override
  String get docScanActionScan => 'Scan Page';

  @override
  String get docScanActionGallery => 'Import from Gallery';

  @override
  String get docScanActionSave => 'Save PDF Document';

  @override
  String get docScanActionPaperless => 'Send to Paperless';

  @override
  String get docScanGeneratingPdf => 'Generating PDF Document...';

  @override
  String docScanSavedPdf(String path) {
    return 'PDF saved to $path';
  }

  @override
  String docScanFailedPdf(String error) {
    return 'Failed to save PDF: $error';
  }

  @override
  String docScanFailedCreate(String error) {
    return 'PDF creation failed: $error';
  }

  @override
  String docScanFailedCamera(String error) {
    return 'Camera capture failed: $error';
  }

  @override
  String docScanFailedGallery(String error) {
    return 'Failed to pick image: $error';
  }

  @override
  String get docScanCropReset => 'Reset to Full';

  @override
  String get docScanCropUndo => 'Undo';

  @override
  String get docScanCropApply => 'Apply';

  @override
  String get docScanCropCancel => 'Cancel';

  @override
  String get docScanActionScanMlKit => 'Scan Page (ML Kit)';

  @override
  String get docScanActionScanStandard => 'Scan Page (Standard)';

  @override
  String get docScanMethodTitle => 'Select Scan Method';

  @override
  String docScanFailedMlKit(String error) {
    return 'ML Kit scan failed: $error';
  }

  @override
  String get docScanMlKitUnavailableFallback =>
      'Document scanner unavailable, using the camera instead.';

  @override
  String get toolNameGpsLocationStore => 'GPS Location Store';

  @override
  String get toolDescGpsLocationStore =>
      'Capture and store your current location with notes and map links';

  @override
  String get gpsStoreLocateButton => 'Show current location';

  @override
  String get gpsStoreCurrentTitle => 'Current location';

  @override
  String get gpsStoreSaveThis => 'Save this location';

  @override
  String get gpsStoreLastSavedTitle => 'Last saved location';

  @override
  String get gpsStoreHistoryTitle => 'History';

  @override
  String get gpsStoreOpenGoogleMaps => 'Google Maps';

  @override
  String get gpsStoreOpenOsm => 'OpenStreetMap';

  @override
  String get gpsStoreSourceGps => 'GPS';

  @override
  String get gpsStoreSourceApproxIp => 'Approx (IP)';

  @override
  String gpsStoreAccuracyMeters(int meters) {
    return '±$meters m';
  }

  @override
  String get gpsStoreSaveLocationTitle => 'Save location';

  @override
  String get gpsStoreEditDescription => 'Edit description';

  @override
  String get gpsStoreDescriptionLabel => 'Description';

  @override
  String get gpsStoreDescriptionHint => 'Add a short note (optional)';

  @override
  String get gpsStoreIpFallbackNote =>
      'Precise GPS was unavailable — this is an approximate position based on your IP address.';

  @override
  String get gpsStoreLocationSaved => 'Location saved';

  @override
  String get gpsStoreCaptureFailed =>
      'Could not determine a location. Check location permissions and connectivity.';

  @override
  String get gpsStoreDeleteTitle => 'Delete location';

  @override
  String get gpsStoreDeleteMessage =>
      'This location will be permanently removed.';

  @override
  String get gpsStoreEmptyTitle => 'No locations yet';

  @override
  String get gpsStoreEmptyMessage =>
      'Tap \"Show current location\" to find where you are, then save it.';

  @override
  String get gpsStoreDistanceFromHere =>
      'Distance and direction from your current position';

  @override
  String get gpsStoreCompassN => 'N';

  @override
  String get gpsStoreCompassNE => 'NE';

  @override
  String get gpsStoreCompassE => 'E';

  @override
  String get gpsStoreCompassSE => 'SE';

  @override
  String get gpsStoreCompassS => 'S';

  @override
  String get gpsStoreCompassSW => 'SW';

  @override
  String get gpsStoreCompassW => 'W';

  @override
  String get gpsStoreCompassNW => 'NW';

  @override
  String get gpsInfoButtonTooltip => 'GPS Hardware Details';

  @override
  String get gpsInfoTitle => 'GPS & Satellite Info';

  @override
  String get gpsInfoLatitude => 'Latitude';

  @override
  String get gpsInfoLongitude => 'Longitude';

  @override
  String get gpsInfoAltitude => 'Altitude';

  @override
  String get gpsInfoSpeed => 'Speed';

  @override
  String get gpsInfoHeading => 'Heading';

  @override
  String get gpsInfoAccuracy => 'Accuracy';

  @override
  String get gpsInfoTimestamp => 'Last Fix Time';

  @override
  String get gpsInfoProvider => 'Source Provider';

  @override
  String get gpsInfoMocked => 'Mocked Location';

  @override
  String get gpsInfoPositionDetails => 'Current Position Data';

  @override
  String get gpsInfoHardwareDetails => 'GNSS Constellations & Hardware';

  @override
  String get gpsInfoSatelliteCount => 'Visible Satellites';

  @override
  String get gpsInfoSatelliteCountUsed => 'Satellites Used in Fix';

  @override
  String get gpsInfoLocationProviders => 'System Location Providers';

  @override
  String get gpsInfoConstellationGps => 'GPS (USA)';

  @override
  String get gpsInfoConstellationGlonass => 'GLONASS (Russia)';

  @override
  String get gpsInfoConstellationGalileo => 'Galileo (EU)';

  @override
  String get gpsInfoConstellationBeidou => 'BeiDou (China)';

  @override
  String get gpsInfoConstellationQzss => 'QZSS (Japan)';

  @override
  String get gpsInfoConstellationSbas => 'SBAS';

  @override
  String get gpsInfoConstellationIrnss => 'NavIC / IRNSS (India)';

  @override
  String get gpsInfoConstellationUnknown => 'Unknown Constellation';

  @override
  String get gpsInfoStatusScanning => 'Acquiring satellite signals...';

  @override
  String get gpsInfoStatusNotAvailable =>
      'Satellite status not supported on this platform.';

  @override
  String get gpsInfoSatelliteList => 'Satellite Details';

  @override
  String gpsInfoSatelliteSvid(int svid) {
    return 'SVID: $svid';
  }

  @override
  String gpsInfoSatelliteCn0(double cn0) {
    return 'SNR: $cn0 dB-Hz';
  }

  @override
  String get gpsInfoSatelliteUsed => 'Used in Fix';

  @override
  String gpsInfoSatelliteElevation(double elevation) {
    return 'El: $elevation°';
  }

  @override
  String gpsInfoSatelliteAzimuth(double azimuth) {
    return 'Az: $azimuth°';
  }

  @override
  String get gpsInfoProviderEnabled => 'Enabled';

  @override
  String get gpsInfoProviderDisabled => 'Disabled';

  @override
  String get toolNameChatAi => 'AI Chat';

  @override
  String get toolDescChatAi =>
      'Chat with on-device AI model Gemini Nano using ML Kit';

  @override
  String get chatAiUnsupportedPlatform =>
      'On-device AI Chat is only supported on Android. Desktop and iOS platforms are not supported by the ML Kit GenAI Prompt API.';

  @override
  String get chatAiNewChat => 'New Chat';

  @override
  String chatAiModelStatus(String status) {
    return 'Model Status: $status';
  }

  @override
  String get chatAiModelLoading =>
      'Downloading model... This may take a while.';

  @override
  String get chatAiModelReady => 'Model ready';

  @override
  String get chatAiModelNotDownloaded =>
      'Model not downloaded. Tap Download to start.';

  @override
  String get chatAiDownloadButton => 'Download Model';

  @override
  String get chatAiInputPlaceholder => 'Type a message...';

  @override
  String get chatAiDeleteSession => 'Delete Session';

  @override
  String get chatAiDeleteSessionConfirm =>
      'Are you sure you want to delete this chat session and all its messages?';

  @override
  String get chatAiAttachImage => 'Attach Image';

  @override
  String get chatAiAttachDocument => 'Attach Document';

  @override
  String get chatAiAttachTooltip => 'Attach file or image';

  @override
  String get chatAiHistoryToday => 'Today';

  @override
  String get chatAiHistoryYesterday => 'Yesterday';

  @override
  String get chatAiHistoryLastWeek => 'Previous 7 days';

  @override
  String get chatAiHistoryLastMonth => 'Previous 30 days';

  @override
  String get chatAiOpenWebsite => 'Open website';

  @override
  String chatAiSessionStarted(String time) {
    return 'Started $time';
  }

  @override
  String chatAiSessionLastActive(String time) {
    return 'last active $time';
  }

  @override
  String chatAiSessionMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
    );
    return '$_temp0';
  }

  @override
  String get chatAiScrollToStart => 'Jump to start';

  @override
  String get chatAiMessageCopied => 'Message copied';

  @override
  String get chatAiFileDownloadFailed =>
      'Could not load the file from DeepSeek.';

  @override
  String get chatAiFileUploading => 'Uploading and reading file…';

  @override
  String get chatAiFileUploadFailed =>
      'Upload failed. Remove the file to send.';

  @override
  String get chatAiPrepareButton => 'Prepare AI Core';

  @override
  String get chatAiClearHistory => 'Clear History';

  @override
  String get chatAiClearHistoryConfirm =>
      'Are you sure you want to clear all messages in this chat?';

  @override
  String get chatAiThinking => 'Thinking...';

  @override
  String get chatAiSystemPromptTitle => 'System Prompt';

  @override
  String get chatAiSystemPromptDescription =>
      'Customize the instructions for the AI model. Leave empty to use the default.';

  @override
  String get chatAiTextSize => 'Chat text size';

  @override
  String get toolNameHexEditor => 'Hex Editor';

  @override
  String get toolDescHexEditor =>
      'Inspect and edit files in hexadecimal and ASCII views';

  @override
  String get hexEditorTypeLabel => 'Any file';

  @override
  String get hexEditorOpenTitle => 'Open any file';

  @override
  String get hexEditorDropSubtitle => 'Drop any file here';

  @override
  String get hexEditorStringsTitle => 'Printable Strings';

  @override
  String get hexEditorMinLength => 'Minimum Length';

  @override
  String get hexEditorScan => 'Scan';

  @override
  String get hexEditorScanning => 'Scanning...';

  @override
  String hexEditorScannedBytes(String scanned, String total) {
    return 'Scanned $scanned / $total bytes';
  }

  @override
  String hexEditorFoundStrings(int count) {
    return 'Found $count strings';
  }

  @override
  String get hexEditorCancelled => 'Cancelled';

  @override
  String get hexEditorNoStringsFound => 'No strings found';

  @override
  String get hexEditorExportStarted => 'Export started';

  @override
  String hexEditorExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String hexEditorFailedToLoad(String error) {
    return 'Failed to load file: $error';
  }

  @override
  String get hexEditorOffset => 'Offset';

  @override
  String hexEditorSize(String size) {
    return 'Size: $size bytes';
  }

  @override
  String get hexEditorSearchType => 'Search type';

  @override
  String get hexEditorSearchHex => 'Hexadecimal';

  @override
  String get hexEditorSearchText => 'Text';

  @override
  String get hexEditorSearchPlaceholder => 'Search pattern';

  @override
  String get hexEditorShowAscii => 'Show ASCII View';

  @override
  String get hexEditorReset => 'Reset';

  @override
  String get hexEditorStringsTooltip => 'Strings';

  @override
  String get hexEditorSearchNext => 'Next Match';

  @override
  String get hexEditorSearchPrev => 'Prev Match';

  @override
  String get hexEditorInvalidHex => 'Invalid hex pattern';

  @override
  String get hexEditorHexLengthEven => 'Hex search must be even length';

  @override
  String get hexEditorPatternNotFound => 'Pattern not found';

  @override
  String hexEditorEditByteTitle(String offset) {
    return 'Edit Byte at $offset';
  }

  @override
  String get hexEditorEditByteHex => 'Hex';

  @override
  String get hexEditorEditByteAscii => 'ASCII';

  @override
  String get hexEditorSave => 'Save';

  @override
  String get hexEditorDiscardChangesTitle => 'Discard changes?';

  @override
  String get hexEditorDiscardChangesMessage =>
      'Do you want to discard your modifications?';

  @override
  String get hexEditorKeepEditing => 'Keep editing';

  @override
  String get hexEditorDiscard => 'Discard';

  @override
  String get toolNameFileConverter => 'File Converter';

  @override
  String get toolDescFileConverter =>
      'Convert documents between DOCX, PDF, HTML, Markdown and text';

  @override
  String get fileConverterTypeLabel => 'Documents';

  @override
  String get fileConverterOpenTitle => 'Open a document';

  @override
  String get fileConverterDropSubtitle =>
      'Drop a DOCX, PDF, HTML, Markdown or text file here';

  @override
  String get fileConverterConvertTo => 'Convert to';

  @override
  String get fileConverterConvert => 'Convert';

  @override
  String get fileConverterConverting => 'Converting…';

  @override
  String get fileConverterUnsupported => 'This file type can\'t be converted';

  @override
  String fileConverterError(String error) {
    return 'Conversion failed: $error';
  }

  @override
  String get fileConverterFormatDocx => 'Word (DOCX)';

  @override
  String get fileConverterFormatPdf => 'PDF';

  @override
  String get fileConverterFormatHtml => 'HTML';

  @override
  String get fileConverterFormatMd => 'Markdown';

  @override
  String get fileConverterFormatTxt => 'Plain text';

  @override
  String get toolNameSketchBoard => 'Sketch Board';

  @override
  String get toolDescSketchBoard =>
      'Infinite-canvas whiteboard with freehand, shapes, text and saved drawings';

  @override
  String get sketchTabDraw => 'Draw';

  @override
  String get sketchTabSaved => 'Saved';

  @override
  String get sketchToolSelect => 'Select';

  @override
  String get sketchToolPan => 'Pan';

  @override
  String get sketchToolPen => 'Pen';

  @override
  String get sketchToolLine => 'Line';

  @override
  String get sketchToolArrow => 'Arrow';

  @override
  String get sketchToolRect => 'Rectangle';

  @override
  String get sketchToolEllipse => 'Ellipse';

  @override
  String get sketchToolDiamond => 'Diamond';

  @override
  String get sketchToolTriangle => 'Triangle';

  @override
  String get sketchToolHexagon => 'Hexagon';

  @override
  String get sketchToolDoubleArrow => 'Double arrow';

  @override
  String get sketchToolSpeechBubble => 'Speech bubble';

  @override
  String get sketchToolCheckmark => 'Checkmark';

  @override
  String get sketchToolText => 'Text';

  @override
  String get sketchPropStroke => 'Stroke';

  @override
  String get sketchPropFill => 'Fill';

  @override
  String get sketchPropWidth => 'Width';

  @override
  String get sketchPropText => 'Text';

  @override
  String get sketchEmptyHint => 'Pick a tool and start drawing';

  @override
  String get sketchGalleryEmpty => 'No drawings saved yet.';

  @override
  String sketchElementCount(int count) {
    return '$count elements';
  }

  @override
  String get sketchTextTitle => 'Add text';

  @override
  String get sketchTextHint => 'Type text…';

  @override
  String get sketchSaveTitle => 'Save drawing';

  @override
  String get sketchSaveHint => 'Drawing name';

  @override
  String sketchDefaultName(String date) {
    return 'Drawing $date';
  }

  @override
  String get sketchSaved => 'Drawing saved';

  @override
  String get sketchNothingToExport => 'Nothing to draw yet';

  @override
  String get sketchExportTitle => 'Export image';

  @override
  String get sketchExportFormat => 'Format';

  @override
  String get sketchExportQuality => 'Quality';

  @override
  String get sketchExportLossless => 'PNG is lossless — no quality setting.';

  @override
  String get sketchExportResolution => 'Resolution';

  @override
  String get sketchExportEstimatedSize => 'Estimated size';

  @override
  String get sketchCopied => 'Copied to clipboard';

  @override
  String get sketchDeleteTitle => 'Delete drawing';

  @override
  String get sketchDeleteContent =>
      'This will permanently remove the saved drawing.';

  @override
  String get sketchClearTitle => 'Clear canvas';

  @override
  String get sketchClearContent => 'Remove everything from the canvas?';

  @override
  String get sketchBackgroundTitle => 'Background';

  @override
  String get sketchBgCheckerboard => 'Checkerboard';

  @override
  String get sketchBgWhite => 'White';

  @override
  String get sketchBgBlack => 'Black';

  @override
  String get sketchMenuBackground => 'Background';

  @override
  String get sketchMenuResetView => 'Reset view';

  @override
  String get sketchUndo => 'Undo';

  @override
  String get sketchRedo => 'Redo';

  @override
  String get sketchToolShapes => 'Shapes';

  @override
  String get sketchColorTitle => 'Color';

  @override
  String get sketchColorOpacity => 'Opacity';

  @override
  String get sketchDiscardTitle => 'Discard changes?';

  @override
  String get sketchDiscardMessage => 'You have unsaved changes. Discard them?';

  @override
  String get sketchDiscard => 'Discard';

  @override
  String get sketchKeepEditing => 'Keep editing';

  @override
  String get sketchBringToFront => 'Bring to front';

  @override
  String get sketchSendToBack => 'Send to back';

  @override
  String get sketchGroup => 'Group';

  @override
  String get sketchUngroup => 'Ungroup';

  @override
  String get sketchResetRotation => 'Reset rotation';

  @override
  String get sketchInsertImage => 'Insert image';

  @override
  String get sketchPasteImage => 'Paste image';

  @override
  String get sketchNoClipboardImage => 'No image in clipboard';

  @override
  String get sketchPropBrush => 'Brush';

  @override
  String get sketchBrushNormal => 'Normal';

  @override
  String get sketchBrushShaky => 'Shaky';

  @override
  String get sketchBrushNatural => 'Natural';

  @override
  String get sketchSelectBox => 'Box select';

  @override
  String get sketchSelectLasso => 'Lasso select';

  @override
  String get sketchResetImageSize => 'Reset image size';

  @override
  String get sketchMenuInfo => 'Board info';

  @override
  String get sketchInfoTitle => 'Sketch Board Information';

  @override
  String get sketchInfoViewportSize => 'Viewport Size';

  @override
  String get sketchInfoContentBounds => 'Content Dimensions';

  @override
  String get sketchInfoTotalElements => 'Total Elements';

  @override
  String get sketchInfoZoomLevel => 'Zoom Level';

  @override
  String get sketchInfoElementsBreakdown => 'Elements Breakdown';

  @override
  String get sketchInfoPenElements => 'Pen Elements';

  @override
  String get sketchInfoShapeElements => 'Shape Elements';

  @override
  String get sketchInfoTextElements => 'Text Elements';

  @override
  String get sketchInfoImageElements => 'Image Elements';

  @override
  String get sketchInfoGroupElements => 'Group Elements';

  @override
  String get sketchInfoViewOffset => 'Camera Position';

  @override
  String get sketchInfoUnsavedChanges => 'Unsaved Changes';

  @override
  String get toolNameUnitConverter => 'Unit Converter';

  @override
  String get toolDescUnitConverter =>
      'Convert between units across many categories';

  @override
  String get ucFrom => 'From';

  @override
  String get ucTo => 'To';

  @override
  String get ucSwap => 'Swap units';

  @override
  String get ucCopyResult => 'Copy result';

  @override
  String get ucCopied => 'Copied to clipboard';

  @override
  String get ucValueHint => 'Enter value';

  @override
  String get ucAllUnits => 'All units';

  @override
  String get ucCatLength => 'Length';

  @override
  String get ucCatMass => 'Mass';

  @override
  String get ucCatTemperature => 'Temperature';

  @override
  String get ucCatArea => 'Area';

  @override
  String get ucCatVolume => 'Volume';

  @override
  String get ucCatSpeed => 'Speed';

  @override
  String get ucCatTime => 'Time';

  @override
  String get ucCatData => 'Data';

  @override
  String get ucCatPressure => 'Pressure';

  @override
  String get ucCatEnergy => 'Energy';

  @override
  String get ucCatPower => 'Power';

  @override
  String get ucCatAngle => 'Angle';

  @override
  String get ucCatFrequency => 'Frequency';

  @override
  String get ucCatDataRate => 'Data Rate';

  @override
  String get ucCatFuel => 'Fuel Economy';

  @override
  String get ucuMeter => 'Meter';

  @override
  String get ucuKilometer => 'Kilometer';

  @override
  String get ucuCentimeter => 'Centimeter';

  @override
  String get ucuMillimeter => 'Millimeter';

  @override
  String get ucuMile => 'Mile';

  @override
  String get ucuYard => 'Yard';

  @override
  String get ucuFoot => 'Foot';

  @override
  String get ucuInch => 'Inch';

  @override
  String get ucuKilogram => 'Kilogram';

  @override
  String get ucuGram => 'Gram';

  @override
  String get ucuMilligram => 'Milligram';

  @override
  String get ucuMetricTon => 'Metric ton';

  @override
  String get ucuPound => 'Pound';

  @override
  String get ucuOunce => 'Ounce';

  @override
  String get ucuStone => 'Stone';

  @override
  String get ucuUsTon => 'US ton';

  @override
  String get ucuCelsius => 'Celsius';

  @override
  String get ucuFahrenheit => 'Fahrenheit';

  @override
  String get ucuKelvin => 'Kelvin';

  @override
  String get ucuRankine => 'Rankine';

  @override
  String get ucuSquareMeter => 'Square meter';

  @override
  String get ucuSquareKilometer => 'Square kilometer';

  @override
  String get ucuSquareCentimeter => 'Square centimeter';

  @override
  String get ucuHectare => 'Hectare';

  @override
  String get ucuSquareMile => 'Square mile';

  @override
  String get ucuAcre => 'Acre';

  @override
  String get ucuSquareFoot => 'Square foot';

  @override
  String get ucuLiter => 'Liter';

  @override
  String get ucuMilliliter => 'Milliliter';

  @override
  String get ucuCubicMeter => 'Cubic meter';

  @override
  String get ucuGallonUs => 'Gallon (US)';

  @override
  String get ucuQuartUs => 'Quart (US)';

  @override
  String get ucuPintUs => 'Pint (US)';

  @override
  String get ucuCupUs => 'Cup (US)';

  @override
  String get ucuFluidOunceUs => 'Fluid ounce (US)';

  @override
  String get ucuMeterPerSecond => 'Meter per second';

  @override
  String get ucuKilometerPerHour => 'Kilometer per hour';

  @override
  String get ucuMilePerHour => 'Mile per hour';

  @override
  String get ucuFootPerSecond => 'Foot per second';

  @override
  String get ucuKnot => 'Knot';

  @override
  String get ucuMach => 'Mach';

  @override
  String get ucuSecond => 'Second';

  @override
  String get ucuMillisecond => 'Millisecond';

  @override
  String get ucuMinute => 'Minute';

  @override
  String get ucuHour => 'Hour';

  @override
  String get ucuDay => 'Day';

  @override
  String get ucuWeek => 'Week';

  @override
  String get ucuMonth => 'Month';

  @override
  String get ucuYear => 'Year';

  @override
  String get ucuByte => 'Byte';

  @override
  String get ucuKilobyte => 'Kilobyte';

  @override
  String get ucuMegabyte => 'Megabyte';

  @override
  String get ucuGigabyte => 'Gigabyte';

  @override
  String get ucuTerabyte => 'Terabyte';

  @override
  String get ucuKibibyte => 'Kibibyte';

  @override
  String get ucuMebibyte => 'Mebibyte';

  @override
  String get ucuGibibyte => 'Gibibyte';

  @override
  String get ucuBit => 'Bit';

  @override
  String get ucuMegabit => 'Megabit';

  @override
  String get ucuPascal => 'Pascal';

  @override
  String get ucuKilopascal => 'Kilopascal';

  @override
  String get ucuBar => 'Bar';

  @override
  String get ucuMillibar => 'Millibar';

  @override
  String get ucuAtmosphere => 'Atmosphere';

  @override
  String get ucuTorr => 'Torr';

  @override
  String get ucuPsi => 'Pounds per square inch';

  @override
  String get ucuMmhg => 'Millimeter of mercury';

  @override
  String get ucuJoule => 'Joule';

  @override
  String get ucuKilojoule => 'Kilojoule';

  @override
  String get ucuCalorie => 'Calorie';

  @override
  String get ucuKilocalorie => 'Kilocalorie';

  @override
  String get ucuWattHour => 'Watt hour';

  @override
  String get ucuKilowattHour => 'Kilowatt hour';

  @override
  String get ucuElectronvolt => 'Electronvolt';

  @override
  String get ucuBtu => 'British thermal unit';

  @override
  String get ucuWatt => 'Watt';

  @override
  String get ucuKilowatt => 'Kilowatt';

  @override
  String get ucuMegawatt => 'Megawatt';

  @override
  String get ucuMilliwatt => 'Milliwatt';

  @override
  String get ucuHorsepower => 'Horsepower';

  @override
  String get ucuMetricHorsepower => 'Metric horsepower';

  @override
  String get ucuDegree => 'Degree';

  @override
  String get ucuRadian => 'Radian';

  @override
  String get ucuGradian => 'Gradian';

  @override
  String get ucuArcminute => 'Arcminute';

  @override
  String get ucuArcsecond => 'Arcsecond';

  @override
  String get ucuTurn => 'Turn';

  @override
  String get ucuHertz => 'Hertz';

  @override
  String get ucuKilohertz => 'Kilohertz';

  @override
  String get ucuMegahertz => 'Megahertz';

  @override
  String get ucuGigahertz => 'Gigahertz';

  @override
  String get ucuRpm => 'Revolutions per minute';

  @override
  String get ucuBitPerSecond => 'Bit per second';

  @override
  String get ucuKilobitPerSecond => 'Kilobit per second';

  @override
  String get ucuMegabitPerSecond => 'Megabit per second';

  @override
  String get ucuGigabitPerSecond => 'Gigabit per second';

  @override
  String get ucuBytePerSecond => 'Byte per second';

  @override
  String get ucuKilobytePerSecond => 'Kilobyte per second';

  @override
  String get ucuMegabytePerSecond => 'Megabyte per second';

  @override
  String get ucuGigabytePerSecond => 'Gigabyte per second';

  @override
  String get ucuKmPerLiter => 'Kilometers per liter';

  @override
  String get ucuLiterPer100km => 'Liters per 100 km';

  @override
  String get ucuMpgUs => 'Miles per gallon (US)';

  @override
  String get ucuMpgUk => 'Miles per gallon (UK)';

  @override
  String get focusBreathingBox => 'Box 4-4-4-4';

  @override
  String get focusBreathingRelax => 'Relax 4-7-8';

  @override
  String get focusBreathingCalm => 'Calm 5-5';

  @override
  String get focusBreathingInhale => 'Inhale';

  @override
  String get focusBreathingHold => 'Hold';

  @override
  String get focusBreathingExhale => 'Exhale';

  @override
  String get focusReady => 'Ready';

  @override
  String get hexEditorModified => 'MODIFIED';

  @override
  String get sketchCopyFailed => 'Copy to clipboard failed';

  @override
  String sketchExportLabelImage(String format) {
    return '$format image';
  }

  @override
  String get sketchImageLabel => 'Image';

  @override
  String get sigPngImage => 'PNG image';

  @override
  String get sigSvgImage => 'SVG image';

  @override
  String get sigCopyFailed => 'Copy to clipboard failed';

  @override
  String get chatAiDocumentsLabel => 'Documents';

  @override
  String get toolNameCodeHighlight => 'Code Highlight & Edit';

  @override
  String get toolDescCodeHighlight => 'Highlight syntax and edit code files';

  @override
  String get codeHighlightPasteCode => 'Paste Code';

  @override
  String get codeHighlightLoadFile => 'Load File';

  @override
  String get codeHighlightLanguage => 'Language';

  @override
  String get codeHighlightTheme => 'Theme';

  @override
  String get codeHighlightEditorTitle => 'Code Editor';

  @override
  String get codeHighlightEmptyText =>
      'Paste code or drop a file here to get started';

  @override
  String codeHighlightFailedToLoad(String error) {
    return 'Failed to load code: $error';
  }

  @override
  String get codeHighlightCopied => 'Code copied to clipboard';

  @override
  String codeHighlightFailedToCopy(String error) {
    return 'Failed to copy code: $error';
  }

  @override
  String get codeHighlightTypeLabel => 'Text or source code files';

  @override
  String get codeHighlightOpenTitle => 'Open code file';

  @override
  String get codeHighlightDropSubtitle => 'Drop file here or click to choose';

  @override
  String get codeHighlightOpenInViewer => 'Open in Code Highlighter';

  @override
  String get codeHighlightThemeLight => 'Light Theme';

  @override
  String get codeHighlightThemeDark => 'Dark Theme';

  @override
  String get codeHighlightExportTitle => 'Export Option';

  @override
  String get codeHighlightExportText => 'Export as Raw Text File';

  @override
  String get codeHighlightExportImage => 'Export as Colored Image';

  @override
  String get codeHighlightSaveImage => 'Save Image';

  @override
  String get codeHighlightCopyImage => 'Copy Image';

  @override
  String get codeHighlightCopiedImage => 'Image copied to clipboard';

  @override
  String codeHighlightFailedToCopyImage(String error) {
    return 'Failed to copy image: $error';
  }

  @override
  String get codeHighlightFormat => 'Format';

  @override
  String codeHighlightFailedToSaveImage(String error) {
    return 'Failed to save image: $error';
  }

  @override
  String get codeHighlightExportWarningTitle => 'Large Image Warning';

  @override
  String codeHighlightExportWarningMessage(int lines) {
    return 'This file contains $lines lines. Exporting very long code files as an image may fail to render due to memory limits, or the text might be too small to be readable. We recommend exporting as a raw text file instead.';
  }

  @override
  String get toolNameBluetoothScanner => 'Bluetooth Scanner';

  @override
  String get toolDescBluetoothScanner =>
      'Scan for nearby Bluetooth Low Energy devices and identify them.';

  @override
  String get bleStartScan => 'Start Scan';

  @override
  String get bleStopScan => 'Stop';

  @override
  String get bleStartScanning =>
      'Start scanning to discover nearby BLE devices';

  @override
  String get bleNoDevicesFound => 'No devices found';

  @override
  String get bleClearHistory => 'Clear History';

  @override
  String get bleFilterHighConfidence => 'High Confidence';

  @override
  String get bleFilterBeacons => 'Beacons';

  @override
  String get bleFilterUnknown => 'Unknown';

  @override
  String get bleFilterRecent => 'Recent';

  @override
  String get bleFilterStrongSignal => 'Strong Signal';

  @override
  String get bleBluetoothOff => 'Bluetooth Off';

  @override
  String bleDeviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return '$_temp0';
  }

  @override
  String get bleCategoryAudio => 'Audio';

  @override
  String get bleCategoryWearables => 'Wearables';

  @override
  String get bleCategoryHealth => 'Health';

  @override
  String get bleCategoryFitness => 'Fitness';

  @override
  String get bleCategoryIoT => 'IoT';

  @override
  String get bleCategoryPhones => 'Phones';

  @override
  String get bleCategoryComputers => 'Computers';

  @override
  String get bleCategoryInput => 'Input';

  @override
  String get bleCategoryGaming => 'Gaming';

  @override
  String get bleCategoryVehicle => 'Vehicle';

  @override
  String get bleCategoryUnidentified => 'Unidentified';

  @override
  String get bleConfidenceMedium => 'Medium';

  @override
  String get bleConfidenceLow => 'Low';

  @override
  String get bleDetailConfidence => 'Confidence';

  @override
  String get bleDetailCategory => 'Category';

  @override
  String get bleDetailType => 'Type';

  @override
  String get bleDetailRole => 'Role';

  @override
  String get bleDetailRSSI => 'RSSI';

  @override
  String get bleDetailDistance => 'Distance';

  @override
  String get bleDetailManufacturer => 'Manufacturer';

  @override
  String get bleDetailIdentifiedAs => 'Identified As';

  @override
  String get bleDetailFirstSeen => 'First seen';

  @override
  String get bleDetailLastSeen => 'Last seen';

  @override
  String get bleDetailSightings => 'Sightings';

  @override
  String get bleDetailStrongestRSSI => 'Strongest RSSI';

  @override
  String get bleDetailSensorData => 'Sensor Data';

  @override
  String get bleDetailTemperature => 'Temperature';

  @override
  String get bleDetailHumidity => 'Humidity';

  @override
  String get bleDetailBattery => 'Battery';

  @override
  String get bleDetailBeacons => 'Beacons';

  @override
  String get bleDetailServices => 'Services';

  @override
  String get bleDetailWhyIdentified => 'Why identified';

  @override
  String get bleDetailRawData => 'Raw Data';

  @override
  String get bleTimeJustNow => 'Just now';

  @override
  String bleTimeMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String bleTimeHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String bleTimeDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get toolNameStringTransformer => 'String Transformer';

  @override
  String get toolDescStringTransformer =>
      'Convert text between various formats: camelCase, snake_case, kebab-case, PascalCase, URL slugs, Base64, Hex, and decode ad URLs.';

  @override
  String get stringTransformerInputLabel => 'Input Text';

  @override
  String get stringTransformerOutputLabel => 'Output Text';

  @override
  String get stringTransformerSelectTransform => 'Select Transformation';

  @override
  String stringTransformerCharsCount(int count) {
    return '$count chars';
  }

  @override
  String get stringTransformerSwap => 'Swap Input/Output';

  @override
  String get stringTransformerTypeCamel => 'camelCase';

  @override
  String get stringTransformerTypeSnake => 'snake_case';

  @override
  String get stringTransformerTypeKebab => 'kebab-case';

  @override
  String get stringTransformerTypePascal => 'PascalCase';

  @override
  String get stringTransformerTypeUrlSlug => 'URL Slug';

  @override
  String get stringTransformerTypeBase64Encode => 'Base64 Encode';

  @override
  String get stringTransformerTypeBase64Decode => 'Base64 Decode';

  @override
  String get stringTransformerTypeHexEncode => 'Hex Encode';

  @override
  String get stringTransformerTypeHexDecode => 'Hex Decode';

  @override
  String get stringTransformerTypeAdUrlDecode => 'Ad URL Decode';

  @override
  String get stringTransformerPlaceholderInput => 'Type or paste text here...';

  @override
  String get stringTransformerPlaceholderOutput => 'Result will appear here...';

  @override
  String get stringTransformerCopied => 'Copied to clipboard';

  @override
  String stringTransformerFailedToCopy(String error) {
    return 'Failed to copy: $error';
  }

  @override
  String stringTransformerInvalidInput(String message) {
    return 'Error: $message';
  }

  @override
  String get stringTransformerNoEmbeddedUrl => 'No embedded URL detected.';

  @override
  String get toolNameTreadmillControl => 'Treadmill Control';

  @override
  String get toolDescTreadmillControl =>
      'Control your treadmill and monitor heart rate via Bluetooth';

  @override
  String get speedLabel => 'Speed';

  @override
  String get inclineLabel => 'Incline';

  @override
  String get hrLabel => 'Heart Rate';

  @override
  String get elapsedTime => 'Duration';

  @override
  String get distance => 'Distance';

  @override
  String get calories => 'Calories';

  @override
  String get steps => 'Steps';

  @override
  String get historyTitle => 'Workout History';

  @override
  String get workoutStart => 'Start';

  @override
  String get workoutPause => 'Pause';

  @override
  String get workoutResume => 'Resume';

  @override
  String get workoutStop => 'Stop';

  @override
  String get importHistory => 'Import Workouts';

  @override
  String get exportHistory => 'Export Workouts';

  @override
  String get treadmillHistorySync => 'Sync now';

  @override
  String get treadmillHistorySyncDisabled =>
      'Sync is not enabled. Turn it on in Settings.';

  @override
  String treadmillHistorySyncSuccess(int pushed, int pulled) {
    return 'Synced: $pushed pushed, $pulled pulled';
  }

  @override
  String treadmillHistorySyncFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get treadmillConnectDevices => 'Connect devices';

  @override
  String get treadmillBadgeTreadmill => 'Treadmill';

  @override
  String get treadmillStatusConnected => 'Connected';

  @override
  String get treadmillStatusConnecting => 'Connecting…';

  @override
  String get treadmillStatusDisconnected => 'Disconnected';

  @override
  String get treadmillSessionRunningTitle => 'Workout still running';

  @override
  String get treadmillSessionRunningMessage =>
      'Leaving this screen keeps recording in the background - the session is saved automatically and can be recovered even if the app is closed. Stop it now to file it in the history.';

  @override
  String get treadmillKeepRecording => 'Leave, keep recording';

  @override
  String get treadmillStopAndSave => 'Stop and save';

  @override
  String get treadmillRecoveredTitle => 'Unfinished workout found';

  @override
  String treadmillRecoveredMessage(String duration, String distance) {
    return 'A workout of $duration with $distance km was still recording when the app closed.';
  }

  @override
  String get treadmillRecoveredResume => 'Continue';

  @override
  String get treadmillRecoveredSave => 'Save to history';

  @override
  String get treadmillRecoveredDiscard => 'Discard';

  @override
  String get treadmillRecoveredSaved => 'Workout saved to history';

  @override
  String get treadmillPublishNow => 'Publish now';

  @override
  String get treadmillPublishNowSubtitle =>
      'Workouts go to Health Connect when one ends, on a manual sync and when the health dashboard opens, at most once every five minutes.';

  @override
  String treadmillPublishDone(int count) {
    return 'Published $count workout(s) to Health Connect';
  }

  @override
  String get treadmillPublishNothing => 'Health Connect is already up to date';

  @override
  String treadmillPublishFailed(int count) {
    return '$count workout(s) could not be published to Health Connect';
  }

  @override
  String get treadmillPublishNoPermission =>
      'Health Connect did not grant write access';

  @override
  String get treadmillPublishThrottled =>
      'Just published — nothing new to send';

  @override
  String get treadmillPublishDisabled =>
      'Publishing to Health Connect is switched off';

  @override
  String get treadmillPublishUnsupported =>
      'Health Connect is only available on Android';

  @override
  String get treadmillRemoveFromHealthConnect =>
      'Remove workouts from Health Connect';

  @override
  String get treadmillRemoveFromHealthConnectSubtitle =>
      'Deletes everything this app wrote there and publishes it again on the next run.';

  @override
  String get treadmillRemoveFromHealthConnectConfirm =>
      'Every treadmill record ToolLab wrote is deleted from Health Connect. Records from other apps are not touched. Distance records are the exception: Health Connect offers no way to delete them here, so they are overwritten on the next publish. Your local workout history stays and is published again on the next run.';

  @override
  String get treadmillRemoveFromHealthConnectAction => 'Delete';

  @override
  String treadmillRemoveFromHealthConnectDone(int count) {
    return 'Removed — $count workout(s) will be published again';
  }

  @override
  String get treadmillRemoveFromHealthConnectFailed =>
      'Removing the Health Connect data failed';

  @override
  String get treadmillHistoryDashboard => 'Dashboard';

  @override
  String get treadmillHistoryWorkouts => 'Workouts';

  @override
  String get treadmillHistoryEmpty => 'No workouts saved yet';

  @override
  String get treadmillHistoryOverview => 'Your running story';

  @override
  String get treadmillHistoryOverviewSubtitle =>
      'Every recorded workout, in one place.';

  @override
  String get treadmillHistoryLastSevenDays => 'Last 7 days';

  @override
  String get treadmillHistoryDistanceLastSevenDays =>
      'Distance in the last 7 days';

  @override
  String get treadmillHistoryDistanceChartSubtitle =>
      'Daily distance with a seven-day trend';

  @override
  String get treadmillHistoryTotalDistance => 'Total distance';

  @override
  String get treadmillHistoryTotalDuration => 'Total duration';

  @override
  String get treadmillHistoryTotalCalories => 'Total calories';

  @override
  String get treadmillHistoryAverageSpeed => 'Average speed';

  @override
  String get treadmillHistoryWorkoutCount => 'Total workouts';

  @override
  String get treadmillHistoryScreenshot => 'Dashboard screenshot';

  @override
  String get treadmillHistorySaveScreenshot => 'Save screenshot';

  @override
  String get treadmillHistoryShareScreenshot => 'Share screenshot';

  @override
  String get treadmillHistoryScreenshotFailed =>
      'Could not create dashboard screenshot';

  @override
  String get treadmillHistoryGenerateReport => 'Generate PDF report';

  @override
  String get treadmillHistoryReportTitle => 'Treadmill Workout Report';

  @override
  String get treadmillHistoryReportGenerated => 'Generated';

  @override
  String get treadmillHistoryReportDate => 'Date';

  @override
  String get treadmillHistoryReportFailed =>
      'Could not generate workout report';

  @override
  String get treadmillHistoryTotalWorkouts => 'Total workouts';

  @override
  String get treadmillHistoryLongestDuration => 'Longest duration';

  @override
  String get treadmillHistoryMostCalories => 'Most calories';

  @override
  String get treadmillHistoryMostSteps => 'Most steps';

  @override
  String get treadmillHistoryHeartRateLastSevenDays =>
      'Average heart rate in the last 7 days';

  @override
  String get treadmillHistoryAllTime => 'All time';

  @override
  String get treadmillHistoryPersonalBests => 'Personal bests';

  @override
  String get treadmillHistoryLongestRun => 'Longest run';

  @override
  String get treadmillHistoryTopSpeed => 'Top speed';

  @override
  String get treadmillHistoryAverage => 'Average';

  @override
  String get treadmillHistoryAverageHr => 'Avg HR';

  @override
  String get treadmillHistoryHeartRate => 'Heart rate';

  @override
  String get treadmillHistoryHeartRateSubtitle =>
      'All-time workout intensity, with a last 7-day trend below';

  @override
  String get treadmillHistoryRestingAverage => 'Workout average';

  @override
  String get treadmillHistoryPeakHeartRate => 'Highest peak';

  @override
  String get treadmillHistoryImportNoNewWorkouts =>
      'All workouts from this backup are already saved';

  @override
  String treadmillHistoryImportSuccess(int count) {
    return 'Successfully imported $count workouts';
  }

  @override
  String get treadmillDetailsTitle => 'Workout Details';

  @override
  String get treadmillScreenshotCopy => 'Copy to clipboard';

  @override
  String get treadmillScreenshotCopied => 'Screenshot copied to clipboard';

  @override
  String get treadmillScreenshotCopyFailed =>
      'Could not copy screenshot to clipboard';

  @override
  String get treadmillDetailsScreenshot => 'Workout screenshot';

  @override
  String get treadmillDetailsScreenshotFailed =>
      'Could not create workout screenshot';

  @override
  String get treadmillDetailsDuration => 'Duration';

  @override
  String get treadmillDetailsPaceUnit => 'min/km';

  @override
  String get treadmillDetailsAvgSpeed => 'Avg speed';

  @override
  String get treadmillDetailsMaxSpeed => 'Max speed';

  @override
  String get treadmillDetailsAvgHr => 'Avg heart rate';

  @override
  String get treadmillDetailsMaxHr => 'Max heart rate';

  @override
  String get treadmillDetailsMinHr => 'Min heart rate';

  @override
  String get treadmillDetailsCalories => 'Calories';

  @override
  String get treadmillDetailsSteps => 'Steps';

  @override
  String get treadmillDetailsAvgIncline => 'Avg incline';

  @override
  String get treadmillDetailsMaxIncline => 'Max incline';

  @override
  String get treadmillDetailsSpeed => 'Speed';

  @override
  String get treadmillDetailsChart => 'Speed & heart rate';

  @override
  String get treadmillDetailsIncline => 'Incline';

  @override
  String get treadmillDetailsZones => 'Heart rate zones';

  @override
  String get treadmillDetailsZone1 => 'Recovery';

  @override
  String get treadmillDetailsZone2 => 'Easy';

  @override
  String get treadmillDetailsZone3 => 'Aerobic';

  @override
  String get treadmillDetailsZone4 => 'Threshold';

  @override
  String get treadmillDetailsZone5 => 'Maximum';

  @override
  String get treadmillDetailsSplits => 'Kilometer splits';

  @override
  String get treadmillDetailsSplitKm => 'Km';

  @override
  String get treadmillDetailsSplitTime => 'Time';

  @override
  String get treadmillDetailsSplitPace => 'Pace';

  @override
  String get treadmillDetailsSplitHr => 'HR';

  @override
  String get treadmillDetailsNoSamples =>
      'No detailed samples were recorded for this workout';

  @override
  String get toolNameAudioLab => 'Audio Lab';

  @override
  String get toolDescAudioLab =>
      'Locate, mask, analyze, and generate audio signals';

  @override
  String get sfTitleFinder => 'Finder';

  @override
  String get sfTitleCounter => 'Counter';

  @override
  String get sfTitleGenerator => 'Generator';

  @override
  String get sfModeTracker => 'Locate';

  @override
  String get sfModeCounter => 'Counter';

  @override
  String get sfModeGenerator => 'Generator';

  @override
  String get sfStop => 'Stop';

  @override
  String get sfPlaybackSpeed => 'Playback speed';

  @override
  String get sfPlayTone => 'Play tone';

  @override
  String get sfPlayCounter => 'Play counter tone';

  @override
  String get sfMicDeniedTitle => 'Microphone permission needed';

  @override
  String get sfMicDeniedBody =>
      'Grant microphone access to locate and analyze room sounds.';

  @override
  String get sfMicUnavailableTitle => 'Microphone capture unavailable';

  @override
  String get sfMicUnavailableBody =>
      'Live microphone analysis isn\'t supported on this platform. The frequency generator still works.';

  @override
  String get sfGrantPermission => 'Grant access';

  @override
  String get sfOpenGenerator => 'Open generator';

  @override
  String get sfTrackerTitle => 'Locate the source';

  @override
  String get sfLevel => 'Level';

  @override
  String get sfDominant => 'Dominant';

  @override
  String get sfPeakHold => 'Peak';

  @override
  String get sfGuidanceHotter => 'Getting warmer — closer to the source';

  @override
  String get sfGuidanceColder => 'Getting colder — moving away';

  @override
  String get sfGuidanceSteady => 'Steady — move to change the reading';

  @override
  String get sfGuidanceSilent => 'Too quiet — no clear sound detected';

  @override
  String get sfSetReference => 'Mark spot';

  @override
  String get sfClearReference => 'Clear';

  @override
  String get sfResetPeak => 'Reset peak';

  @override
  String get sfVsReference => 'vs. marked spot';

  @override
  String get sfSpectrum => 'Spectrum';

  @override
  String get sfCounterTitle => 'Counter / mask tone';

  @override
  String get sfCounterDisclaimer =>
      'A phone speaker can\'t truly cancel room noise. This plays a matching tone (optionally phase-inverted) plus optional masking noise to make the sound less noticeable.';

  @override
  String get sfDetected => 'Detected';

  @override
  String get sfUseDetected => 'Use detected';

  @override
  String get sfCounterMicOff =>
      'Microphone analysis is off — set the target frequency manually below.';

  @override
  String get sfTargetFrequency => 'Target frequency';

  @override
  String get sfWaveform => 'Waveform';

  @override
  String get sfPhase => 'Phase';

  @override
  String get sfInvertPhase => 'Invert phase (180°)';

  @override
  String get sfMaskNoise => 'Masking noise';

  @override
  String get sfVolume => 'Volume';

  @override
  String get sfGeneratorTitle => 'Frequency generator';

  @override
  String get sfGeneratorHint =>
      'Pick a frequency and waveform to generate a pure test tone.';

  @override
  String get sfTitleDoppler => 'Doppler';

  @override
  String get sfModeDoppler => 'Doppler';

  @override
  String get sfDopplerTitle => 'Doppler Effect Analysis';

  @override
  String get sfDopplerExplanation =>
      'Record a passing tone (like a car horn or siren) to estimate its speed, frequency, and distance, or load a previously saved WAV audio clip.';

  @override
  String get sfDopplerLoadClip => 'Load WAV Clip';

  @override
  String get sfDopplerVelocity => 'Velocity';

  @override
  String get sfDopplerDistance => 'Closest Distance';

  @override
  String get sfDopplerSourceFreq => 'Source Frequency';

  @override
  String get sfDopplerInflection => 'Inflection Time';

  @override
  String get sfDopplerTemp => 'Air Temperature';

  @override
  String get sfDopplerSpeedOfSound => 'Speed of Sound';

  @override
  String get sfDopplerParameters => 'Model Parameters';

  @override
  String get sfDopplerStatusNoData =>
      'No audio clip recorded yet. Start recording above or load a demo.';

  @override
  String get sfDopplerStatusAnalyzing => 'Analyzing audio clip...';

  @override
  String get sfDopplerStatusSuccess =>
      'Analysis complete. Adjust markers to align the theoretical model (solid line) with the recorded peak frequencies (purple dots).';

  @override
  String get sfDopplerGraphTitle => 'Frequency vs. Time';

  @override
  String get sfDopplerInfoTitle => 'Understanding the Doppler Graph';

  @override
  String get sfDopplerInfoContent =>
      '• X-Axis (Horizontal): Time in seconds.\n• Y-Axis (Vertical): Frequency in Hertz (Hz).\n• Dots: Detected peak frequencies from the recorded clip.\n• Solid Line: Theoretical Doppler model curve.\n• Vertical Line (t₀): Time of closest approach.\n\nGoal: Adjust the parameters to align the solid line with the dots.';

  @override
  String get sfWaveSine => 'Sine';

  @override
  String get sfWaveSquare => 'Square';

  @override
  String get sfWaveTriangle => 'Triangle';

  @override
  String get sfWaveSawtooth => 'Sawtooth';

  @override
  String get sfToneNotificationTitle => 'Tone active';

  @override
  String get sfToneNotificationText => 'ToolLab is generating a tone';

  @override
  String get sfSleepNotificationTitle => 'Sleep sound recorder';

  @override
  String get sfSleepNotificationText => 'Recording sleep sounds';

  @override
  String get sfSleepRecorderTitle => 'Sleep Sound Recorder';

  @override
  String get sfSleepRecorderIntro =>
      'Records only chunks with sound and discards silence to save space. Place the phone near the bed, plug in the charger, then turn off the screen.';

  @override
  String get sfSleepMicUnavailable => 'Microphone not available.';

  @override
  String get sfSleepStartFailed => 'Recording could not be started.';

  @override
  String sfSleepLiveActive(Object db, Object last) {
    return 'Live: $db dB · Last sound: $last';
  }

  @override
  String sfSleepLiveIdle(Object db) {
    return 'Idle · live level $db dB';
  }

  @override
  String get sfSleepNone => 'none';

  @override
  String get sfSleepDurationLabel => 'Duration:';

  @override
  String sfSleepTimerHours(int hours) {
    return '$hours h';
  }

  @override
  String sfSleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sfSleepTimerHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get sfSleepTimerCustom => 'Custom…';

  @override
  String get sfSleepTimerCustomTitle => 'Recording duration';

  @override
  String get sfSleepTimerHoursLabel => 'Hours';

  @override
  String get sfSleepTimerMinutesLabel => 'Minutes';

  @override
  String sfSleepEndsAt(Object time) {
    return 'Stops at $time';
  }

  @override
  String get sfSleepGraceLabel => 'Grace period:';

  @override
  String get sfSleepGraceOff => 'None';

  @override
  String get sfSleepGraceHint =>
      'Recording starts only after the grace period, so the sounds of falling asleep are not recorded.';

  @override
  String sfSleepGraceCountdown(Object at, Object time) {
    return 'Recording starts in $time (at $at)';
  }

  @override
  String get sfSleepGraceSkip => 'Start recording now';

  @override
  String get sfSleepChunkLabel => 'Chunk length:';

  @override
  String sfSleepChunkSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get sfSleepChunkHint =>
      'Shorter chunks place sounds more precisely; longer chunks create fewer files.';

  @override
  String sfSleepNotificationWaiting(Object time) {
    return 'Recording starts at $time';
  }

  @override
  String get sfSleepFinishing => 'Saving and syncing the session…';

  @override
  String sfSleepThresholdLabel(Object amp, Object db) {
    return 'Threshold: $db dB ($amp)';
  }

  @override
  String sfSleepLastPeak(Object amp, Object db) {
    return 'Last chunk peak: $db dB ($amp)';
  }

  @override
  String sfSleepPeakVsThreshold(Object peak, Object threshold) {
    return 'Last chunk peak: $peak (threshold $threshold)';
  }

  @override
  String get sfSleepCalibrate => 'Calibrate to ambient noise';

  @override
  String get sfSleepAdaptive => 'Adaptive threshold';

  @override
  String get sfSleepCaptureNote =>
      'Noise suppression, echo cancellation and auto-gain are disabled for capture.';

  @override
  String get sfSleepStart => 'Start sleep recording';

  @override
  String get sfSleepViewSessions => 'View sessions';

  @override
  String sfSleepElapsed(Object time) {
    return 'Recording… elapsed $time';
  }

  @override
  String sfSleepSavedChunks(int count) {
    return 'Saved chunks: $count';
  }

  @override
  String get sfSleepCatSnore => 'Snoring';

  @override
  String get sfSleepCatSpeech => 'Talking';

  @override
  String get sfSleepCatCough => 'Coughing';

  @override
  String get sfSleepCatImpulse => 'Knock / bang';

  @override
  String get sfSleepCatMovement => 'Movement / rustle';

  @override
  String get sfSleepCatSteady => 'Steady noise';

  @override
  String get sfSleepCatOther => 'Other';

  @override
  String get sfSleepCatUnanalyzed => 'Not analyzed';

  @override
  String get sfSleepSessionsTitle => 'Sleep Sessions';

  @override
  String get sfSleepNoSessions => 'No sessions yet.';

  @override
  String get sfSleepSync => 'Sync sessions';

  @override
  String sfSleepSyncedResult(Object pulled, Object pushed) {
    return 'Synced: $pulled pulled, $pushed pushed';
  }

  @override
  String sfSleepSyncFailed(Object error) {
    return 'Sync failed: $error';
  }

  @override
  String get sfSleepOverviewTitle => 'Overview';

  @override
  String sfSleepOverviewSessions(Object count) {
    return 'Sessions: $count';
  }

  @override
  String get sfSleepStorage => 'Storage';

  @override
  String sfSleepStorageDetail(Object json, Object wav) {
    return 'Audio (WAV) $wav · Metadata (JSON) $json';
  }

  @override
  String get sfSleepTrendTitle => 'Chunks per night';

  @override
  String sfSleepSessionSubtitle(Object chunks, Object duration, Object size) {
    return '$chunks chunks · $duration · $size';
  }

  @override
  String get sfSleepDuration => 'Duration';

  @override
  String get sfSleepRecorded => 'Recorded audio';

  @override
  String get sfSleepChunks => 'Chunks';

  @override
  String get sfSleepLoudest => 'Loudest';

  @override
  String get sfSleepAverage => 'Average';

  @override
  String get sfSleepFirstEvent => 'First sound';

  @override
  String get sfSleepLastEvent => 'Last sound';

  @override
  String get sfSleepAudioData => 'Audio (WAV)';

  @override
  String get sfSleepJsonData => 'Metadata (JSON)';

  @override
  String get sfSleepTotalData => 'Total size';

  @override
  String sfSleepAnalyzing(Object percent) {
    return 'Analyzing chunks… $percent%';
  }

  @override
  String get sfSleepAnalysisHint => 'Chunks are not classified yet.';

  @override
  String get sfSleepAnalyze => 'Analyze chunks';

  @override
  String get sfSleepReanalyze => 'Re-analyze';

  @override
  String get sfSleepSoundsTitle => 'Sounds (tap to filter)';

  @override
  String sfSleepAllSounds(Object count) {
    return 'All $count';
  }

  @override
  String get sfSleepThresholdShort => 'thr';

  @override
  String sfSleepPlayAll(Object count) {
    return 'Play all ($count)';
  }

  @override
  String get sfSleepPrevChunk => 'Previous chunk';

  @override
  String get sfSleepNextChunk => 'Next chunk';

  @override
  String get sfSleepResume => 'Resume';

  @override
  String get sfSleepPause => 'Pause';

  @override
  String get sfSleepStopPlayback => 'Stop';

  @override
  String sfSleepPlaybackStatus(Object index, Object time, Object total) {
    return '$index/$total · $time';
  }

  @override
  String get sfSleepSpeed => 'Playback speed';

  @override
  String get sfSleepPlaybackGain => 'Playback boost';

  @override
  String sfSleepGainValue(String gain) {
    return '$gain× boost';
  }

  @override
  String get sfSleepSkipQuiet => 'Skip quiet parts';

  @override
  String get sfSleepAnnotate => 'Annotate';

  @override
  String get sfSleepPeak => 'Peak';

  @override
  String get sfSleepActive => 'Active';

  @override
  String get sfSleepBursts => 'Bursts';

  @override
  String get sfSleepFloor => 'Noise floor';

  @override
  String get sfSleepMixed => 'mixed sounds';

  @override
  String sfSleepMixShare(int percent) {
    return 'main sound $percent% of the time';
  }

  @override
  String get sfSleepDominant => 'Dominant';

  @override
  String sfSleepRhythm(Object seconds) {
    return 'Rhythm $seconds s';
  }

  @override
  String sfSleepConfidence(Object percent) {
    return '$percent% match';
  }

  @override
  String sfSleepChunkOf(Object index, Object total) {
    return 'Chunk $index of $total';
  }

  @override
  String get sfSleepFileMissing =>
      'Audio is not on this device yet. Sync to download it.';

  @override
  String get sfSleepPlayChunk => 'Play chunk';

  @override
  String get sfSleepPlayFromHere => 'Play from here';

  @override
  String get sfSleepSaveChunk => 'Save WAV';

  @override
  String sfSleepChunkList(Object count) {
    return 'Chunks ($count)';
  }

  @override
  String sfSleepShowMore(Object count) {
    return 'Show $count more';
  }

  @override
  String get sfSleepLoadStages => 'Load sleep stages';

  @override
  String get sfSleepNoStages => 'No sleep stages found.';

  @override
  String get sfSleepTrim => 'Trim';

  @override
  String get sfSleepTrimTitle => 'Trim session';

  @override
  String get sfSleepTrimHint =>
      'Drag the start and end markers. Everything outside them is removed from the session, audio included, here and on the server.';

  @override
  String get sfSleepTrimStart => 'Start';

  @override
  String get sfSleepTrimEnd => 'End';

  @override
  String get sfSleepTrimEarlier => '1 minute earlier';

  @override
  String get sfSleepTrimLater => '1 minute later';

  @override
  String get sfSleepTrimKept => 'Kept';

  @override
  String get sfSleepTrimRemovedChunks => 'Removed chunks';

  @override
  String get sfSleepTrimFreed => 'Freed';

  @override
  String get sfSleepTrimAuto => 'From sleep stages';

  @override
  String sfSleepTrimConfirmBody(int count, String start, String end) {
    return 'Keep only $start – $end and delete $count chunks outside it? This cannot be undone; synced copies are removed on the next sync.';
  }

  @override
  String get sfSleepTrimDone => 'Session trimmed';

  @override
  String get sfSleepTrimFailed =>
      'Could not trim the session while it is being recorded, analyzed or compressed.';

  @override
  String get sfSleepExportReport => 'Export report';

  @override
  String get sfSleepPdfReport => 'PDF report';

  @override
  String get sfSleepPdfFailed => 'Could not create the PDF report.';

  @override
  String get sfSleepPdfTitle => 'Sleep sound report';

  @override
  String get sfSleepPdfTimeline => 'Night timeline';

  @override
  String get sfSleepPdfSummary => 'Summary';

  @override
  String get sfSleepPdfCategories => 'Sound categories';

  @override
  String get sfSleepPdfStages => 'Sleep stages';

  @override
  String get sfSleepPdfEvents => 'All sound events';

  @override
  String get sfSleepPdfColTime => 'Time';

  @override
  String get sfSleepPdfColCategory => 'Category';

  @override
  String get sfSleepPdfColConfidence => 'Confidence';

  @override
  String get sfSleepPdfColPeak => 'Peak';

  @override
  String get sfSleepPdfColStage => 'Sleep stage';

  @override
  String get sfSleepPdfColNote => 'Note';

  @override
  String get sfSleepPdfColCount => 'Events';

  @override
  String get sfSleepPdfColShare => 'Share';

  @override
  String get sfSleepPdfColDuration => 'Duration';

  @override
  String sfSleepPdfSummaryEvents(int count, String duration, String recorded) {
    return '$count sound events over $duration of recording ($recorded of audio kept).';
  }

  @override
  String sfSleepPdfSummaryTop(String category, int count, int share) {
    return 'Most frequent: $category ($count×, $share %).';
  }

  @override
  String sfSleepPdfSummaryLoudest(String time, String db, String category) {
    return 'Loudest at $time: $db dB ($category).';
  }

  @override
  String sfSleepPdfSummaryStages(String duration, String stage, int count) {
    return 'Health sleep stages cover $duration; most sounds fell into $stage ($count).';
  }

  @override
  String sfSleepPdfSummaryTime(String category, String duration, int share) {
    return 'Longest share: $category ($duration, $share % of all sound).';
  }

  @override
  String get sfSleepPdfNoStages =>
      'No Health sleep stages were found for this night.';

  @override
  String get sfSleepPdfNoEvents =>
      'No sound crossed the recording threshold this night.';

  @override
  String get sfSleepPdfDisclaimer =>
      'Sound categories come from an on-device heuristic, not a trained model, and are no medical diagnosis.';

  @override
  String sfSleepPdfPage(int page, int pages) {
    return 'Page $page of $pages';
  }

  @override
  String get sfSleepDeleteTitle => 'Delete session?';

  @override
  String get sfSleepCompress => 'Compress audio';

  @override
  String get sfSleepCompressAll => 'Compress all audio';

  @override
  String get sfSleepCompressing => 'Compressing…';

  @override
  String get sfSleepCompressTitle => 'Compress this session?';

  @override
  String get sfSleepCompressAllTitle => 'Compress all sessions?';

  @override
  String get sfSleepCompressBody =>
      'Convert WAV chunks to lossless FLAC. Original WAV files stay until sync confirms the replacements. Update your other devices before syncing; older versions cannot read these chunks. Sleep sessions may be shared with other builds on this device.';

  @override
  String sfSleepCompressed(int count) {
    return 'Compressed $count chunks. Original files remain until a later sync verifies them.';
  }

  @override
  String get sfSleepCompressNone =>
      'No chunks were compressed. They may be unsupported, missing, or already smaller than FLAC.';

  @override
  String get sfSleepCompressFailed => 'Could not compress this session.';

  @override
  String get sfSleepKeepAudio => 'Keep audio on device';

  @override
  String sfSleepKeepDays(int days) {
    return '$days days';
  }

  @override
  String get sfSleepKeepForever => 'Forever';

  @override
  String get sfSleepKeepHint =>
      'Older sessions keep their audio on the sync server only and load it when played. Deleting a session removes it everywhere.';

  @override
  String sfSleepCloudChunks(int count) {
    return '$count chunks on the server only';
  }

  @override
  String get sfSleepInCloud => 'On server';

  @override
  String get sfSleepCloudUnavailable =>
      'This audio is on the sync server and could not be loaded.';

  @override
  String sfSleepDeleteBody(Object count) {
    return 'Delete this session and its $count chunks? Synced copies are removed on the next sync.';
  }

  @override
  String get sfMicDefault => 'Default microphone';

  @override
  String get sfRefreshMics => 'Rescan microphones';

  @override
  String get sfMicGain => 'Mic gain';

  @override
  String get sfInputSettings => 'Input settings';

  @override
  String get sfSaveClipButton => 'Save clip';

  @override
  String get sfSpectrumSettings => 'Spectrum settings';

  @override
  String get sfRecordClip => 'Record clip';

  @override
  String get sfStopAndSave => 'Stop & save';

  @override
  String get sfClipSavedAndroid => 'Audio clip saved to Downloads';

  @override
  String sfClipSaved(String path) {
    return 'Clip saved to $path';
  }

  @override
  String get sfClipSaveError => 'Couldn\'t save the audio clip';

  @override
  String get sfEnlargeSpectrum => 'Enlarge spectrum';

  @override
  String get sfMaxHold => 'Max hold';

  @override
  String get sfResetZoom => 'Reset zoom';

  @override
  String get sfRange => 'Range';

  @override
  String get sfScreenshot => 'Screenshot';

  @override
  String get sfCopyImage => 'Copy to clipboard';

  @override
  String get sfSaveImage => 'Save image';

  @override
  String get sfImageCopied => 'Spectrum copied to clipboard';

  @override
  String get sfImageCopyFailed => 'Couldn\'t copy the spectrum image';

  @override
  String get sfSpectrogram => 'Spectrogram';

  @override
  String get sfStopRecording => 'Stop recording';

  @override
  String get sfPauseRecording => 'Pause recording';

  @override
  String get sfResumeRecording => 'Resume recording';

  @override
  String get sfRecordingLabel => 'REC';

  @override
  String get sfSavingClip => 'Saving clip…';

  @override
  String get sfResFast => 'Fast';

  @override
  String get sfResBalanced => 'Balanced';

  @override
  String get sfResFine => 'Fine';

  @override
  String sfBinWidth(String hz) {
    return '≈ $hz Hz per bin';
  }

  @override
  String get sfTitleMorse => 'Morse Code';

  @override
  String get sfTitleRecordings => 'Recordings';

  @override
  String get sfPlayClip => 'Play clip';

  @override
  String get sfTrimClip => 'Trim clip';

  @override
  String get sfNormalizeClip => 'Normalize';

  @override
  String get sfMaxRecordLength => 'Max recording length';

  @override
  String get sfSampleRate => 'Sample rate';

  @override
  String get sfNoiseSuppress => 'Noise suppression';

  @override
  String get sfEchoCancel => 'Echo cancellation';

  @override
  String get sfAutoGain => 'Auto gain';

  @override
  String get sfMemoReady => 'Ready';

  @override
  String get sfMemoRecording => 'Recording';

  @override
  String get sfMemoPaused => 'Paused';

  @override
  String get sfMemoHint =>
      'Records straight to a lossless file. Keeps recording with the screen off.';

  @override
  String get sfMemoDeniedBody => 'Grant microphone access to record memos.';

  @override
  String get sfMemoStartFailed =>
      'Couldn\'t start recording. Check the selected microphone and format.';

  @override
  String sfMemoSaved(String name) {
    return 'Saved $name';
  }

  @override
  String get sfMemoDiscard => 'Discard';

  @override
  String get sfMemoDiscardTitle => 'Discard recording?';

  @override
  String get sfMemoDiscardBody => 'The current recording will be deleted.';

  @override
  String sfMemoPeak(String db) {
    return 'Peak $db dB';
  }

  @override
  String get sfMemoClipping => 'Clipping — move the mic away';

  @override
  String get sfMemoSettingsTitle => 'Recording quality';

  @override
  String get sfMemoSettingsNextRecording =>
      'Changes apply to the next recording.';

  @override
  String get sfMemoFormat => 'Format';

  @override
  String get sfMemoFormatWavHint => 'Lossless and editable (trim, normalize).';

  @override
  String get sfMemoFormatFlacHint =>
      'Lossless at about half the size. Not editable.';

  @override
  String get sfMemoChannels => 'Channels';

  @override
  String get sfMemoMono => 'Mono';

  @override
  String get sfMemoStereo => 'Stereo';

  @override
  String get sfMemoSource => 'Microphone mode';

  @override
  String get sfMemoSourceStandard => 'Standard';

  @override
  String get sfMemoSourceCamcorder => 'Camcorder';

  @override
  String get sfMemoSourceVoice => 'Voice';

  @override
  String get sfMemoSourceRaw => 'Raw (unprocessed)';

  @override
  String get sfMemoUnlimited => 'Unlimited';

  @override
  String sfMemoMinutes(int count) {
    return '$count min';
  }

  @override
  String get sfMemoProcessing => 'Processing';

  @override
  String get sfMemoProcessingHint =>
      'Leave these off for the most natural sound.';

  @override
  String get sfMemoNotificationTitle => 'Voice memo';

  @override
  String get sfMemoNotificationRecording => 'Recording…';

  @override
  String get sfMemoNotificationPaused => 'Paused';

  @override
  String sfMemoListSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recordings',
      one: '1 recording',
    );
    return '$_temp0 · $size';
  }

  @override
  String get sfMemoEmpty => 'No recordings yet.';

  @override
  String get sfMemoRenameTitle => 'Rename recording';

  @override
  String get sfMemoSaveTo => 'Save to…';

  @override
  String get sfMemoEditFailed => 'Couldn\'t change the recording';

  @override
  String get sfMemoNormalized => 'Recording normalized';

  @override
  String get sfMemoDeleteTitle => 'Delete recording?';

  @override
  String sfMemoDeleteBody(String name) {
    return '\"$name\" will be permanently deleted.';
  }

  @override
  String get sfMemoPausePlayback => 'Pause';

  @override
  String get sfMemoSkipBack => 'Back 5 s';

  @override
  String get sfMemoSkipForward => 'Forward 5 s';

  @override
  String sfMemoTrimSelection(String start, String end, String length) {
    return '$start – $end ($length)';
  }

  @override
  String get sfMemoTrimReplace => 'Replace';

  @override
  String get sfMemoTrimSaveCopy => 'Save as copy';

  @override
  String get sfMorseGenTab => 'Generate';

  @override
  String get sfMorseAnalTab => 'Analyze';

  @override
  String get sfMorseWpm => 'Morse Speed';

  @override
  String get sfMorsePlayMode => 'Signal Mode';

  @override
  String get sfMorsePlayBoth => 'Sound & Flash';

  @override
  String get sfMorsePlaySound => 'Sound only';

  @override
  String get sfMorsePlayFlash => 'Flash only';

  @override
  String get sfMorsePlaceholder => 'Message to encode...';

  @override
  String get sfMorseDecodedOutput => 'Decoded Text';

  @override
  String get sfMorseLiveListening => 'Listening...';

  @override
  String get sfMorseExportSuccess => 'Morse audio exported successfully';

  @override
  String get toolNameCompass => 'Compass';

  @override
  String get toolDescCompass =>
      'Tilt-compensated heading dial with magnetic status';

  @override
  String get compassHeading => 'Heading';

  @override
  String get compassMagneticField => 'Magnetic Field';

  @override
  String get compassInterferenceNormal => 'Normal';

  @override
  String get compassInterferenceWarning => 'Interference Detected';

  @override
  String get compassCalibrateTip =>
      'Keep away from metal or magnets if heading feels inaccurate.';

  @override
  String get compassInfoTooltip => 'How to use';

  @override
  String get compassInfoTitle => 'Using the Compass';

  @override
  String get compassInfoIntro =>
      'The compass shows your heading — the direction the top edge of your device is pointing — from the built-in magnetometer and accelerometer.';

  @override
  String get compassStepLevelTitle => '1. Hold the device flat';

  @override
  String get compassStepLevelBody =>
      'Keep the screen facing up and roughly level with the ground. The level indicator turns green when you are flat enough for an accurate reading. Reading it while tilted or held upright is unreliable.';

  @override
  String get compassStepCalibrateTitle => '2. Calibrate with a figure-8';

  @override
  String get compassStepCalibrateBody =>
      'If the heading drifts, spins, or never settles, wave the device slowly through a figure-8 motion a few times. This recalibrates the magnetometer — the most common cause of a jumpy compass.';

  @override
  String get compassStepMetalTitle => '3. Stay clear of metal';

  @override
  String get compassStepMetalBody =>
      'Magnets, speakers, laptops, phone cases, cars and steel furniture bend the magnetic field. The Magnetic Field panel warns you when interference is detected.';

  @override
  String get compassStepReadTitle => '4. Read the heading';

  @override
  String get compassStepReadBody =>
      'The red needle stays pointing up; the dial rotates so N sits at magnetic north. The large number and letters (e.g. 214° SW) are your current heading.';

  @override
  String get compassSimNote =>
      'On devices without magnetic sensors the compass runs in simulation — swipe horizontally on the dial to turn it.';

  @override
  String get compassLevelGood => 'Level';

  @override
  String get compassLevelHoldFlat => 'Hold flat';

  @override
  String compassTiltLabel(String deg) {
    return 'Tilt $deg°';
  }

  @override
  String get compassHoldFlatHint =>
      'Hold the device flat and level for an accurate heading.';

  @override
  String get compassCalibrateHint =>
      'Heading unstable? Wave the device in a figure-8 to recalibrate.';

  @override
  String get toolNameFileManager => 'File Manager';

  @override
  String get toolDescFileManager =>
      'Browse local files and FTP or SMB network shares';

  @override
  String get fileManagerAppFiles => 'Default folder';

  @override
  String get fileManagerConnections => 'Connections';

  @override
  String get fileManagerAddConnection => 'Add connection';

  @override
  String get fileManagerRefresh => 'Refresh';

  @override
  String get fileManagerNewFolder => 'New folder';

  @override
  String get fileManagerFavorite => 'Favorite folder';

  @override
  String get fileManagerEmptyFolder => 'This folder is empty';

  @override
  String get fileManagerBrokenLink =>
      'Broken link - the target no longer exists';

  @override
  String get fileManagerFtp => 'FTP';

  @override
  String get fileManagerSmb => 'SMB';

  @override
  String get fileManagerConnectionName => 'Connection name';

  @override
  String get fileManagerHost => 'Host';

  @override
  String get fileManagerPort => 'Port';

  @override
  String get fileManagerShare => 'Share';

  @override
  String get fileManagerUsername => 'Username';

  @override
  String get fileManagerPassword => 'Password';

  @override
  String get fileManagerInitialPath => 'Initial path';

  @override
  String get fileManagerAllFilesAccess => 'Allow access to all files';

  @override
  String get fileManagerCut => 'Cut';

  @override
  String get fileManagerPaste => 'Paste';

  @override
  String get fileManagerDiscoverShares => 'Discover shares';

  @override
  String get fileManagerDeleteTitle => 'Delete selected files?';

  @override
  String fileManagerDeleteMessage(int count) {
    return 'Delete $count selected item(s), including all contents of selected folders? This cannot be undone.';
  }

  @override
  String fileManagerSelected(int count) {
    return '$count selected';
  }

  @override
  String get fileManagerSelect => 'Select files';

  @override
  String get fileManagerSelectAll => 'Select all';

  @override
  String get fileManagerCopying => 'Copying files';

  @override
  String get fileManagerMoving => 'Moving files';

  @override
  String get fileManagerDeleting => 'Deleting files';

  @override
  String fileManagerOperationProgress(int completed, int total) {
    return '$completed of $total files processed';
  }

  @override
  String get fileManagerOperationBackground =>
      'Continues while ToolLab is in the background';

  @override
  String fileManagerMoveBuffer(int count) {
    return '$count item(s) ready to move';
  }

  @override
  String fileManagerCopyBuffer(int count) {
    return '$count item(s) ready to copy';
  }

  @override
  String get fileManagerDropActionTitle => 'Add dropped files';

  @override
  String get fileManagerDropActionMessage =>
      'Choose whether to copy or move the dropped files.';

  @override
  String get fileManagerMove => 'Move';

  @override
  String get fileManagerSettings => 'File Manager settings';

  @override
  String get fileManagerSortBy => 'Sort files by';

  @override
  String get fileManagerSortName => 'Name';

  @override
  String get fileManagerSortDate => 'Modified date';

  @override
  String get fileManagerSortSize => 'Size';

  @override
  String get fileManagerSortAscending => 'Ascending order';

  @override
  String get fileManagerRemoveConnectionTitle => 'Remove connection?';

  @override
  String fileManagerRemoveConnectionMessage(String name) {
    return 'Remove saved connection \"$name\" and its stored password?';
  }

  @override
  String get fileManagerClearClipboard => 'Clear clipboard';

  @override
  String get fileManagerOpenChooser => 'Ask every time';

  @override
  String get fileManagerOpenImages => 'Open images with';

  @override
  String get fileManagerOpenPdf => 'Open PDFs with';

  @override
  String get fileManagerOpenAudio => 'Open audio with';

  @override
  String get fileManagerOpenVideo => 'Open video with';

  @override
  String get fileManagerOpenInternalPlayer => 'Android system player';

  @override
  String get fileManagerOpenVideoPlayer => 'ToolLab video player';

  @override
  String get fileManagerOpenMarkdown => 'Open Markdown with';

  @override
  String get fileManagerOpenText => 'Open text files with';

  @override
  String get fileManagerOpenSqlite => 'Open SQLite databases with';

  @override
  String get fileManagerOpenWithSystem => 'Open with system default';

  @override
  String get fileManagerDownloads => 'Downloads';

  @override
  String get fileManagerGrantFileAccess => 'Allow access to device files';

  @override
  String get fileManagerDetails => 'Details';

  @override
  String get fileManagerDetailSize => 'Size';

  @override
  String get fileManagerDetailModified => 'Modified';

  @override
  String get fileManagerDetailType => 'File type';

  @override
  String get fileManagerDetailPath => 'Path';

  @override
  String get fileManagerFolder => 'Folder';

  @override
  String get fileManagerStartupFolder => 'Startup folder';

  @override
  String get fileManagerCurrentFolder => 'Current folder';

  @override
  String get fileManagerSorting => 'Sorting';

  @override
  String get fileManagerOpenWith => 'Open with';

  @override
  String get fileManagerFoldersFirst => 'Folders before files';

  @override
  String get fileManagerFileExistsTitle => 'File already exists';

  @override
  String fileManagerFileExistsMessage(String names) {
    return '$names already exists in this folder.';
  }

  @override
  String get fileManagerKeepBoth => 'Keep both';

  @override
  String get fileManagerOverwrite => 'Overwrite';

  @override
  String get fileManagerRecentLocations => 'Recent';

  @override
  String get fileManagerCategories => 'Categories';

  @override
  String get fileManagerCategoryImages => 'Images';

  @override
  String get fileManagerCategoryApps => 'Apps';

  @override
  String get fileManagerCategorySystem => 'System files';

  @override
  String get fileManagerNoImages => 'No images found';

  @override
  String get fileManagerNoApps => 'No apps found';

  @override
  String get fileManagerNoSystemPaths => 'No system folders available';

  @override
  String fileManagerAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String fileManagerStorageUsed(String used, String total) {
    return '$used of $total used';
  }

  @override
  String fileManagerStorageFree(String free) {
    return '$free free';
  }

  @override
  String get fileManagerOpenAppInfo => 'App info';

  @override
  String get fileManagerFolderItems => 'Items';

  @override
  String fileManagerFolderFileCount(int count) {
    return '$count files';
  }

  @override
  String fileManagerFolderItemCount(int count) {
    return '$count items';
  }

  @override
  String get fileManagerInstallApk => 'Install APK';

  @override
  String get fileManagerStorage => 'Storage';

  @override
  String get fileManagerCompressZip => 'Compress to ZIP';

  @override
  String get fileManagerCompressing => 'Creating ZIP archive';

  @override
  String get fileManagerExtract => 'Extract';

  @override
  String get fileManagerExtracting => 'Extracting archive';

  @override
  String get fileManagerArchiveConflictTitle => 'Archive files already exist';

  @override
  String fileManagerArchiveConflictMessage(int count) {
    return '$count extracted files already exist.';
  }

  @override
  String fileManagerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get fileManagerCollapseGroup => 'Collapse folder';

  @override
  String get fileManagerExpandGroup => 'Expand folder';

  @override
  String get fileManagerOpenFolder => 'Open folder in explorer';

  @override
  String fileManagerMoreEntries(int count) {
    return 'and $count more';
  }

  @override
  String get fileManagerSkip => 'Skip';

  @override
  String get fileManagerApplyToAll => 'Apply to all conflicts';

  @override
  String get fileManagerDocuments => 'Documents';

  @override
  String get toolNameHealthDashboard => 'Health Dashboard';

  @override
  String get toolDescHealthDashboard =>
      'Bring your health data and workouts together';

  @override
  String get healthDashboardRefresh => 'Sync health data and the backend';

  @override
  String get healthDashboardHeadline => 'Your health, in focus';

  @override
  String get healthDashboardSubtitle =>
      'A single private view of your activity and recovery.';

  @override
  String get healthDashboardDistance => 'Distance';

  @override
  String get healthDashboardDistanceAllTime => 'Distance · all time';

  @override
  String get healthDashboardCaloriesAllTime => 'Calories · all time';

  @override
  String get healthDashboardActiveTimeAllTime => 'Active time · all time';

  @override
  String get healthDashboardStepsAllTime => 'Steps · all time';

  @override
  String get healthDashboardWorkoutsAllTime => 'Workouts · all time';

  @override
  String get healthDashboardDistanceLastSevenDays => 'Distance · last 7 days';

  @override
  String get healthDashboardCaloriesLastSevenDays => 'Calories · last 7 days';

  @override
  String get healthDashboardActiveTimeLastSevenDays =>
      'Active time · last 7 days';

  @override
  String get healthDashboardStepsLastSevenDays => 'Steps · last 7 days';

  @override
  String get healthDashboardLatestRestingHeartRate =>
      'Latest resting heart rate';

  @override
  String get healthDashboardLatestHeartRate => 'Latest heart rate';

  @override
  String get healthDashboardCalories => 'Calories';

  @override
  String get healthDashboardCaloriesIntakeAllTime =>
      'Calories intake · all time';

  @override
  String get healthDashboardCaloriesIntakeLastSevenDays =>
      'Calories intake · last 7 days';

  @override
  String get healthDashboardCaloriesIntakeToday => 'Calories intake · today';

  @override
  String get healthDashboardCaloriesToday => 'Calories · today';

  @override
  String get healthDashboardNutrition => 'Nutrition';

  @override
  String get healthDashboardMeal => 'Meal';

  @override
  String healthDashboardMealsOnDay(String date) {
    return 'Meals on $date';
  }

  @override
  String get healthDashboardNoMeals => 'No meals recorded.';

  @override
  String get healthDashboardMealTimeline => 'Meal timeline';

  @override
  String get healthDashboardProtein => 'Protein';

  @override
  String get healthDashboardCarbohydrates => 'Carbohydrates';

  @override
  String get healthDashboardFat => 'Fat';

  @override
  String get healthDashboardActiveTime => 'Active time';

  @override
  String get healthDashboardWorkouts => 'Workouts';

  @override
  String get healthDashboardStepsToday => 'Steps today';

  @override
  String get healthDashboardWeight => 'Latest weight';

  @override
  String get healthDashboardRestingHeartRate => 'Resting heart rate';

  @override
  String get healthDashboardLastSleep => 'Latest sleep';

  @override
  String get healthDashboardWorkoutTrend => 'Distance · last 7 days';

  @override
  String get healthDashboardHeartRateTrend =>
      'Average heart rate · last 7 days';

  @override
  String get healthDashboardRecentActivity => 'Recent activity';

  @override
  String get healthDashboardNoData =>
      'No health data yet. Sync a treadmill workout or connect Health Connect on Android.';

  @override
  String get healthDashboardTreadmillRun => 'Treadmill run';

  @override
  String get healthDashboardConnectHealthConnect =>
      'Connect and import Health Connect';

  @override
  String get healthDashboardImportHealthConnect => 'Import Health Connect now';

  @override
  String get healthDashboardManageHealthConnect => 'Manage Health Connect';

  @override
  String get healthDashboardManageHealthConnectSubtitle =>
      'Open Android permissions or Health Connect system settings.';

  @override
  String get healthDashboardHealthConnectImported =>
      'Health Connect data imported';

  @override
  String get healthDashboardHealthConnectRepaired =>
      'Health Connect cache repaired';

  @override
  String get healthDashboardSyncInProgress => 'Sync already in progress';

  @override
  String get healthDashboardSyncInProgressBody =>
      'A Health Connect import or cloud sync is still running. Wait for it to finish before starting another one.';

  @override
  String get healthDashboardSyncNoChanges => 'No health data changes to sync';

  @override
  String get healthDashboardRepairHealthConnect =>
      'Start Health Connect import over';

  @override
  String get healthDashboardRepairHealthConnectSubtitle =>
      'Clear locally imported Health Connect data and import history again.';

  @override
  String get healthDashboardResetHealthConnectDescription =>
      'This removes all locally imported Health Connect cache and canonical records on this device. It does not affect Health Connect or cloud data. The next import starts from the beginning and can take a long time. Regular imports resume from the last successful sync.';

  @override
  String get healthDashboardStartOver => 'Start over';

  @override
  String get healthDashboardConnectHealthConnectSubtitle =>
      'Requests access and imports all available historical data from Health Connect.';

  @override
  String get healthDashboardHealthConnectAnalysis =>
      'Export Health Connect analysis';

  @override
  String get healthDashboardHealthConnectAnalysisSubtitle =>
      'Read every supported type and save raw records, metadata, sessions, routes, and per-type errors to a separate SQLite database.';

  @override
  String get healthDashboardHealthConnectAnalysisFailed =>
      'Health Connect analysis export failed';

  @override
  String get healthDashboardHealthConnectDiscovery =>
      'Export Health Connect discovery';

  @override
  String get healthDashboardHealthConnectDiscoverySubtitle =>
      'Quickly inspect every supported type with one sample page each. This does not export full history.';

  @override
  String get healthDashboardHealthConnectDiscoveryFailed =>
      'Health Connect discovery export failed';

  @override
  String get healthDashboardHealthConnectComparison =>
      'Export source comparison';

  @override
  String get healthDashboardHealthConnectComparisonSubtitle =>
      'Export 90 days of compact Zepp, Google Fit, and Renpho values. Excludes raw records, routes, and other sources.';

  @override
  String get healthDashboardHealthConnectComparisonDone =>
      'Source comparison saved to Downloads';

  @override
  String get healthDashboardHealthConnectComparisonFailed =>
      'Source comparison export failed';

  @override
  String get healthDashboardHealthConnectComparisonProgressTitle =>
      'Exporting source comparison';

  @override
  String get healthDashboardHealthConnectComparisonProgressStatus =>
      'Preparing source comparison...';

  @override
  String healthDashboardHealthConnectComparisonProgressCount(int count) {
    return '$count Health Connect records processed';
  }

  @override
  String get healthDashboardHealthConnectComparisonProgressHint =>
      'The export keeps running in the background with a notification. You can switch away or turn the screen off.';

  @override
  String get healthDashboardAutoHealthConnectSync =>
      'Sync Health Connect on open';

  @override
  String get healthDashboardAutoHealthConnectSyncSubtitle =>
      'Import Health Connect data whenever the dashboard opens.';

  @override
  String get healthDashboardSettings => 'Health dashboard settings';

  @override
  String get healthDashboardDataToShow => 'Data to show';

  @override
  String get healthDashboardSectionAccess => 'Access';

  @override
  String get healthDashboardSectionSelect => 'What to collect';

  @override
  String get healthDashboardSectionSelectHint =>
      'Nothing is pulled unless you enable it here.';

  @override
  String get healthDashboardSectionCollect => 'Collect';

  @override
  String get healthDashboardSectionCollectHint =>
      'Fills the new typed store. Not shown on the dashboard yet.';

  @override
  String get healthDashboardSectionCurrent => 'Dashboard data';

  @override
  String get healthDashboardSectionCurrentHint =>
      'The older import that still feeds the dashboard you see.';

  @override
  String get healthDashboardDataTypes => 'Data types';

  @override
  String get healthDashboardDataTypesSubtitle =>
      'Choose what to pull from Health Connect';

  @override
  String get healthDashboardDataSources => 'Sources';

  @override
  String get healthDashboardDataSourcesSubtitle =>
      'Choose which app each type is pulled from';

  @override
  String get healthDashboardScanSources => 'Scan available data';

  @override
  String get healthDashboardScanSourcesSubtitle =>
      'Finds which types hold data and which apps wrote it';

  @override
  String get healthDashboardImportSelected => 'Import selected data';

  @override
  String get healthDashboardImportSelectedSubtitle =>
      'Full history for every enabled type';

  @override
  String get healthDashboardImportRestart => 'Re-import from scratch';

  @override
  String get healthDashboardImportRestartSubtitle =>
      'Clears stored data and reads all history again';

  @override
  String get healthDashboardSyncChanges => 'Sync changes now';

  @override
  String get healthDashboardSyncChangesSubtitle =>
      'Fetches only what changed since the last sync';

  @override
  String get healthDashboardNoTypesFound =>
      'Nothing scanned yet. Run a scan to see what is available.';

  @override
  String get healthDashboardNoSourcesFound =>
      'No apps found for this type yet.';

  @override
  String healthDashboardTypeRecordCount(int count) {
    return '$count imported';
  }

  @override
  String get healthDashboardDataSourcesHint =>
      'Apps this data type is read from. Switching one off keeps what it already contributed - it only stops being read and stops counting towards totals.';

  @override
  String get healthDashboardApps => 'Apps';

  @override
  String get healthDashboardAppsSubtitle =>
      'Switch writing apps on or off and set which one wins';

  @override
  String get healthDashboardNoAppsFound =>
      'No writing apps known yet. Scan for sources first.';

  @override
  String get healthDashboardAppPriority => 'Priority order';

  @override
  String get healthDashboardAppPriorityHint =>
      'The topmost app with data for a day is the one that day\'s totals are computed from. Apps below it stay as a fallback for days it did not cover.';

  @override
  String healthDashboardAppRowCount(int count) {
    return '$count rows stored';
  }

  @override
  String healthDashboardAppTypeCount(int count) {
    return '$count data types';
  }

  @override
  String get healthDashboardAppMoveUp => 'Higher priority';

  @override
  String get healthDashboardAppMoveDown => 'Lower priority';

  @override
  String get healthDashboardAppDeleteData => 'Delete stored data';

  @override
  String get healthDashboardAppDeleteDataConfirm =>
      'Delete every row this app contributed and shrink the database. Switching the app off instead keeps its data and costs nothing to undo.';

  @override
  String get healthDashboardAppDeleteHere => 'Free up space on this device';

  @override
  String get healthDashboardAppDeleteHereHint =>
      'Removes the rows here only. Other devices keep their copy, and this one gets it back on the next sync unless the app is switched off.';

  @override
  String get healthDashboardAppDeleteEverywhere => 'Remove from every device';

  @override
  String get healthDashboardAppDeleteEverywhereHint =>
      'Says the data is wrong and deletes the server copy too, so every device drops it. This cannot be undone.';

  @override
  String get healthDashboardAutoSync => 'Sync changes on open';

  @override
  String get healthDashboardAutoSyncSubtitle =>
      'Fetch what Health Connect reports as changed each time the tool opens. Off means data only arrives when you import manually.';

  @override
  String get healthDashboardImportConfirmTitle => 'Import full history?';

  @override
  String healthDashboardImportConfirmBody(int count) {
    return '$count data types are selected. Reading their full history can take hours on a large store. It continues in the background and can be interrupted.';
  }

  @override
  String get healthDashboardImportConfirmNoTypes =>
      'No data types are selected, so an import would store nothing. Scan for sources first, then pick what to collect.';

  @override
  String get healthDashboardScanFirstHint =>
      'Nothing has been discovered yet. Scan Health Connect to find which data types hold data and which apps wrote them.';

  @override
  String healthDashboardSourceRecordCount(int count) {
    return '$count seen';
  }

  @override
  String healthDashboardStoreSummary(int points, int sessions) {
    return '$points measurements, $sessions sessions';
  }

  @override
  String get healthDashboardStoreEmptyHint =>
      'Nothing stored yet. Scan, then import.';

  @override
  String healthDashboardStoreRollupRows(int rows) {
    return '$rows daily summary rows';
  }

  @override
  String get healthDashboardBaselineEstablished =>
      'Change tracking started. Run an import to load history.';

  @override
  String healthDashboardSyncChangesResult(int updated, int removed) {
    return '$updated updated, $removed removed';
  }

  @override
  String get healthDashboardFullImportNeeded =>
      'Change tracking expired and recovery failed. A full import is needed.';

  @override
  String healthDashboardSyncRecovered(int imported) {
    return 'Change tracking expired. Re-read recent history: $imported records.';
  }

  @override
  String get healthDashboardShowTreadmill => 'Treadmill workouts';

  @override
  String get healthDashboardShowTreadmillSubtitle =>
      'Include local treadmill runs in dashboard totals and activity.';

  @override
  String get healthDashboardSync => 'Sync';

  @override
  String get healthDashboardSyncNow => 'Sync now';

  @override
  String get healthDashboardSyncEnabled =>
      'Sync health records with your configured backend.';

  @override
  String get healthDashboardSyncDisabled =>
      'Enable backend sync in Settings first.';

  @override
  String healthDashboardSyncSuccess(int pushed, int pulled) {
    return 'Synced: $pushed pushed, $pulled pulled';
  }

  @override
  String get healthDashboardSyncFailed => 'Health data sync failed';

  @override
  String get healthDashboardHealthConnectWorkout => 'Health Connect workout';

  @override
  String get healthDashboardLastSevenDays => 'Last 7 days';

  @override
  String get healthDashboardHistory => 'History';

  @override
  String get healthDashboardDetails => 'Details';

  @override
  String get healthDashboardDate => 'Date';

  @override
  String get healthDashboardTime => 'Time';

  @override
  String get healthDashboardSource => 'Source';

  @override
  String get healthDashboardData => 'Data';

  @override
  String get healthDashboardHuaweiHealth => 'Huawei Health';

  @override
  String get healthDashboardAmazfit => 'Amazfit / Zepp';

  @override
  String get healthDashboardGoogleFit => 'Google Fit';

  @override
  String get healthDashboardSamsungHealth => 'Samsung Health';

  @override
  String get healthDashboardFitbit => 'Fitbit';

  @override
  String get healthDashboardGarmin => 'Garmin';

  @override
  String get healthDashboardWithings => 'Withings';

  @override
  String get healthDashboardRenpho => 'Renpho';

  @override
  String get healthDashboardMiFitness => 'Mi Fitness';

  @override
  String get healthDashboardSourceHealthConnect => 'Health Connect';

  @override
  String get healthDashboardSourceUnknown => 'Unknown app';

  @override
  String get healthDashboardSourcePreferences => 'Preferred data sources';

  @override
  String get healthDashboardSourcePreferencesSubtitle =>
      'Use a preferred app for each metric when records overlap.';

  @override
  String get healthDashboardAnySource => 'Any source';

  @override
  String get healthDashboardNap => 'Nap';

  @override
  String get healthDashboardNaps => 'Naps';

  @override
  String get healthDashboardAllData => 'All Health Data';

  @override
  String get healthDashboardSleepDetails => 'Sleep details';

  @override
  String get healthDashboardSleepDuration => 'Duration';

  @override
  String get healthDashboardSleepStart => 'Start';

  @override
  String get healthDashboardSleepEnd => 'End';

  @override
  String healthDashboardSleepStageTimes(int count) {
    return '×$count';
  }

  @override
  String healthDashboardSleepStageDuration(Object duration, Object count) {
    return '$duration ($count times)';
  }

  @override
  String get healthDashboardSleepStages => 'Sleep stages';

  @override
  String get healthDashboardTrends => 'Trends';

  @override
  String get healthDashboardWeightTrend => 'Weight · last 7 days';

  @override
  String get healthDashboardPreviousDay => 'Previous day';

  @override
  String get healthDashboardNextDay => 'Next day';

  @override
  String get healthDashboardSleepAwake => 'Awake';

  @override
  String get healthDashboardSleepRem => 'REM';

  @override
  String get healthDashboardSleepLight => 'Light';

  @override
  String get healthDashboardSleepDeep => 'Deep';

  @override
  String get healthDashboardHeartRate => 'Heart rate';

  @override
  String get healthDashboardNoSleepHeartRate =>
      'No heart-rate samples during this sleep session';

  @override
  String get healthDashboardSectionBackground => 'Automatic sync';

  @override
  String get healthDashboardBackgroundSync => 'Sync in the background';

  @override
  String get healthDashboardBackgroundSyncSubtitle =>
      'Import Health Connect changes and send them to the backend while the app is closed.';

  @override
  String get healthDashboardBackup => 'Data backup';

  @override
  String get healthDashboardExportBackup => 'Export health database';

  @override
  String get healthDashboardExportBackupSubtitle =>
      'Save Health Dashboard records as a SQLite database.';

  @override
  String get healthDashboardExportBackupWarning =>
      'Exporting a large health database can take a while. It keeps running if you leave the app, and the file is saved when it finishes.';

  @override
  String get healthDashboardExportBackupProgressTitle =>
      'Exporting health database';

  @override
  String get healthDashboardExportBackupProgressStatus =>
      'Measuring the database...';

  @override
  String get healthDashboardExportBackupStatusWriting =>
      'Writing the backup file...';

  @override
  String get healthDashboardExportBackupStatusSaving =>
      'Saving to the Downloads folder...';

  @override
  String healthDashboardExportBackupProgressCount(int processed, int total) {
    return 'Written $processed of $total rows';
  }

  @override
  String get healthDashboardExportBackupProgressHint =>
      'You can leave the app; the backup keeps being written in the background.';

  @override
  String get healthDashboardExportBackupFailed =>
      'Could not export health database';

  @override
  String get healthDashboardExportBackupSavedDownloads =>
      'Health database saved to the Downloads folder';

  @override
  String healthDashboardExportBackupSavedTo(String path) {
    return 'Health database saved to $path';
  }

  @override
  String get healthDashboardImportBackup => 'Import health database';

  @override
  String get healthDashboardImportBackupSubtitle =>
      'Replace all stored records with a Health Dashboard SQLite backup.';

  @override
  String get healthDashboardImportBackupWarning =>
      'This deletes all stored health data and replaces it with the backup\'s contents. Anything collected since the backup was taken is lost. Health Connect is not touched, so a new import can fetch that data again.';

  @override
  String get healthDashboardImportBackupReplace => 'Delete and restore';

  @override
  String get healthDashboardImportBackupTooNew =>
      'This backup comes from a newer app version and cannot be restored';

  @override
  String healthDashboardImportBackupSuccess(int count) {
    return 'Restored $count health records';
  }

  @override
  String get healthDashboardImportBackupFailed =>
      'Could not import health database';

  @override
  String get healthDashboardSelectedDay => 'Selected day';

  @override
  String get healthDashboardImportBackupProgressTitle =>
      'Restoring health database';

  @override
  String healthDashboardImportBackupProgressStatus(int processed, int total) {
    return 'Replacing table $processed of $total...';
  }

  @override
  String healthDashboardImportBackupProgressCount(int processed, int total) {
    return 'Restored $processed of $total tables';
  }

  @override
  String get healthDashboardImportBackupProgressHint =>
      'You can leave the app; the restore keeps running in the background.';

  @override
  String get healthDashboardImportHealthConnectProgressTitle =>
      'Importing health data';

  @override
  String get healthDashboardImportHealthConnectProgressStatus =>
      'Fetching records from Health Connect...';

  @override
  String healthDashboardImportHealthConnectProgressCount(int count) {
    return 'Fetched $count records so far';
  }

  @override
  String get healthDashboardImportHealthConnectProgressHint =>
      'The import keeps running in the background with a notification. You can switch away or turn the screen off.';

  @override
  String get healthDashboardHealthConnectAnalysisProgressTitle =>
      'Exporting Health Connect analysis';

  @override
  String get healthDashboardHealthConnectAnalysisProgressStatus =>
      'Reading Health Connect records...';

  @override
  String healthDashboardHealthConnectAnalysisProgressCount(int count) {
    return 'Analyzed $count records';
  }

  @override
  String get healthDashboardHealthConnectAnalysisProgressHint =>
      'This does not change dashboard data. The export keeps running in the background with a notification.';

  @override
  String get healthDashboardSevenDayTotal => '7-Day Total';

  @override
  String get healthDashboardSevenDayAvg => '7-Day Avg';

  @override
  String get healthDashboardSevenDayMin => '7-Day Min';

  @override
  String get healthDashboardSevenDayMax => '7-Day Max';

  @override
  String get healthDashboardNightAvg => 'Night Avg';

  @override
  String get healthDashboardNightMin => 'Night Min';

  @override
  String get healthDashboardNightMax => 'Night Max';

  @override
  String get healthDashboardDayTotal => 'Day Total';

  @override
  String get healthDashboardDayAvg => 'Day Avg';

  @override
  String get healthDashboardDayMin => 'Day Min';

  @override
  String get healthDashboardDayMax => 'Day Max';

  @override
  String get healthDashboardWorkoutDayTotals => 'Day total';

  @override
  String get healthDashboardWorkoutSessions => 'Sessions';

  @override
  String get healthDashboardPace => 'Pace';

  @override
  String get healthDashboardAverage => 'Average';

  @override
  String get healthDashboardMinimum => 'Minimum';

  @override
  String get healthDashboardMaximum => 'Maximum';

  @override
  String get healthDashboardAvgHeartRate => 'Avg heart rate';

  @override
  String get healthDashboardMaxHeartRate => 'Max heart rate';

  @override
  String get healthDashboardAvgSpeed => 'Avg speed';

  @override
  String get healthDashboardMaxSpeed => 'Max speed';

  @override
  String get healthDashboardCadence => 'Cadence';

  @override
  String get healthDashboardPower => 'Power';

  @override
  String get healthDashboardDuringWorkout => 'During the workout';

  @override
  String get healthDashboardLaps => 'Laps';

  @override
  String healthDashboardLap(int number) {
    return 'Lap $number';
  }

  @override
  String get healthDashboardSpeed => 'Speed';

  @override
  String get healthDashboardCount => 'Count';

  @override
  String get healthDashboardBloodPressure => 'Blood Pressure';

  @override
  String get healthDashboardPercentage => 'Percentage';

  @override
  String get healthDashboardFloors => 'Floors';

  @override
  String get healthDashboardDuration => 'Duration';

  @override
  String get treadmillSyncToHealthConnect => 'Sync workouts to Health Connect';

  @override
  String get treadmillSyncToHealthConnectSubtitle =>
      'Write treadmill run sessions to Health Connect when finished.';

  @override
  String get healthDashboardCloudBackendSync => 'Cloud Backend Sync';

  @override
  String get healthDashboardHealthConnectSettings => 'Health Connect';

  @override
  String get healthDashboardHealthConnectSettingsSubtitle =>
      'Permissions, import, automatic sync on open, and starting the import over.';

  @override
  String get healthDashboardHealthConnectOpenFailed =>
      'Could not open Health Connect settings';

  @override
  String get healthDashboardHealthConnectImportFailed =>
      'Health Connect import failed';

  @override
  String get healthDashboardHealthConnectRepairFailed =>
      'Health Connect repair failed';

  @override
  String get healthDashboardHrv => 'HRV (RMSSD)';

  @override
  String get healthDashboardOxygenSaturation => 'Oxygen Saturation';

  @override
  String get healthDashboardRespiratoryRate => 'Respiratory Rate';

  @override
  String get healthDashboardBodyFat => 'Body Fat';

  @override
  String get healthDashboardBloodGlucose => 'Blood Glucose';

  @override
  String get healthDashboardBmr => 'BMR';

  @override
  String get healthDashboardVo2Max => 'VO2 Max';

  @override
  String get healthDashboardLatestOxygenSaturation =>
      'Latest Oxygen Saturation';

  @override
  String get healthDashboardLatestRespiratoryRate => 'Latest Respiratory Rate';

  @override
  String get healthDashboardLatestBodyFat => 'Latest Body Fat';

  @override
  String get healthDashboardHrvTrend => 'HRV (RMSSD) · last 7 days';

  @override
  String get healthDashboardOxygenSaturationTrend =>
      'Oxygen Saturation (SpO2) · last 7 days';

  @override
  String get healthDashboardRespiratoryRateTrend =>
      'Respiratory Rate · last 7 days';

  @override
  String get healthDashboardWeightBodyFatTrend =>
      'Weight & Body Fat · last 7 days';

  @override
  String get healthDashboardChartNoData => 'No data';

  @override
  String get healthDashboardLoadMore => 'Load more';

  @override
  String get healthDashboardScrollToTop => 'Scroll to top';

  @override
  String healthDashboardShowMoreRecords(int count) {
    return 'Show 100 more ($count remaining)';
  }

  @override
  String get healthDashboardLoadMoreRecords => 'Load more records…';

  @override
  String get healthDashboardHeight => 'Height';

  @override
  String get healthDashboardHydration => 'Hydration';

  @override
  String get healthDashboardBmi => 'BMI';

  @override
  String healthDashboardNoMetricDataInWeek(String metric) {
    return 'No $metric in these 7 days';
  }

  @override
  String get healthDashboardNoMetricDataInWeekHint =>
      'Pick another day, or check that the type and its source are switched on.';

  @override
  String get healthDashboardBackToToday => 'Back to today';

  @override
  String healthDashboardNoMetricHistory(String metric) {
    return 'Nothing stored for $metric';
  }

  @override
  String get healthDashboardNoMetricHistoryHint =>
      'Import this type from Health Connect to fill the history.';

  @override
  String get healthDashboardNoWorkoutsOnDay => 'No workouts on this day';

  @override
  String get healthDashboardNoSleepOnDay => 'No sleep recorded for this day';

  @override
  String get healthDashboardSleepQuality => 'Sleep quality';

  @override
  String get healthDashboardSleepQualityDisclaimer =>
      'Compared against general adult sleep-study ranges. Not a medical assessment.';

  @override
  String get healthDashboardSleepRatingGood => 'Good';

  @override
  String get healthDashboardSleepRatingFair => 'Fair';

  @override
  String get healthDashboardSleepRatingPoor => 'Poor';

  @override
  String healthDashboardSleepScore(int score) {
    return '$score of 100';
  }

  @override
  String get healthDashboardSleepAsleep => 'Asleep';

  @override
  String get healthDashboardSleepTimeInBed => 'In bed';

  @override
  String get healthDashboardSleepEfficiency => 'Efficiency';

  @override
  String get healthDashboardSleepAwakenings => 'Awake';

  @override
  String get healthDashboardSleepFindingAllInRange =>
      'Duration, efficiency and stage shares are all in their usual ranges.';

  @override
  String get healthDashboardSleepFindingDurationShort =>
      'Less than 7 h asleep. Adults usually need 7-9 h.';

  @override
  String get healthDashboardSleepFindingDurationLong =>
      'More than 10 h asleep, well above the usual 7-9 h.';

  @override
  String get healthDashboardSleepFindingEfficiencyLow =>
      'Sleep efficiency below 85 %: a lot of the time in bed was spent awake.';

  @override
  String get healthDashboardSleepFindingDeepLow =>
      'Deep sleep below 13 % of the night (usual range 13-23 %).';

  @override
  String get healthDashboardSleepFindingDeepHigh =>
      'Deep sleep above 23 % of the night (usual range 13-23 %).';

  @override
  String get healthDashboardSleepFindingRemLow =>
      'REM below 20 % of the night (usual range 20-25 %).';

  @override
  String get healthDashboardSleepFindingRemHigh =>
      'REM above 25 % of the night (usual range 20-25 %).';

  @override
  String get healthDashboardSleepFindingAwakeHigh =>
      'More than 30 minutes awake after falling asleep.';

  @override
  String get healthDashboardSectionMaintenance => 'Maintenance';

  @override
  String get healthDashboardSectionMaintenanceHint =>
      'Reclaims space. These actions delete stored rows.';

  @override
  String get healthDashboardPruneUnused => 'Clean up and shrink database';

  @override
  String get healthDashboardPruneUnusedSubtitle =>
      'Deletes rows nothing reads any more, then rewrites the file';

  @override
  String healthDashboardPruneUnusedConfirm(String apps) {
    return 'Deletes every row written by switched-off apps ($apps), plus orphaned rows and unused labels, then rewrites the database file. Switching those apps back on will not bring the data back - only a fresh import will. This cannot be undone.';
  }

  @override
  String get healthDashboardPruneUnusedConfirmNoApps =>
      'No app is switched off, so only orphaned rows and unused labels are removed before the database file is rewritten. This cannot be undone.';

  @override
  String get healthDashboardPruneUnusedConfirmAction => 'Clean up';

  @override
  String healthDashboardPruneUnusedDone(int rows) {
    return '$rows rows removed, database rewritten';
  }

  @override
  String get healthDashboardPruneUnusedFailed =>
      'Cleaning up the health database failed';

  @override
  String get healthDashboardManageFellBack =>
      'Health Connect has no settings screen on this device, so app info opened instead.';

  @override
  String get healthDashboardPermissionNeeded => 'Health Connect access needed';

  @override
  String get healthDashboardPermissionNeededBody =>
      'Nothing was granted, so there is nothing to read. Grant read access in Health Connect, then start the import again.';

  @override
  String get healthDashboardOpenHealthConnect => 'Open Health Connect';

  @override
  String get healthDashboardMetaApp => 'App';

  @override
  String get healthDashboardMetaPackage => 'Package';

  @override
  String get healthDashboardMetaOurType => 'Our type';

  @override
  String get healthDashboardMetaMetricKey => 'Metric key';

  @override
  String get healthDashboardMetaRecordType => 'Health Connect type';

  @override
  String get healthDashboardMetaActivity => 'Activity';

  @override
  String get healthDashboardMetaUnit => 'Stored unit';

  @override
  String get healthDashboardMetaAggregation => 'Daily aggregation';

  @override
  String get healthDashboardMetaShape => 'Storage shape';

  @override
  String get healthDashboardMetaSource => 'Ingested via';

  @override
  String get healthDashboardMetaRowId => 'Row id';

  @override
  String get healthDashboardMetaOrigin => 'Health Connect record id';

  @override
  String get healthDashboardMetaClientId => 'Client record id';

  @override
  String get healthDashboardMetaDevice => 'Device';

  @override
  String get healthDashboardMetaDuplicateOf => 'Duplicate of';

  @override
  String get healthDashboardMetaStart => 'Starts';

  @override
  String get healthDashboardMetaEnd => 'Ends';

  @override
  String get healthDashboardMetaDuration => 'Spans';

  @override
  String get healthDashboardMetaAggregateIncluded => 'Counts in totals';

  @override
  String get healthDashboardMetaSynced => 'Synced to backend';

  @override
  String get healthDashboardMetaDeleted => 'Deleted';

  @override
  String get healthDashboardMetaRawValues => 'Stored values';

  @override
  String get healthDashboardSectionDebug => 'Debug';

  @override
  String get healthDebugSourceGenerated => 'Generated test data';

  @override
  String get healthDebugSeedTitle => 'Generated test data';

  @override
  String get healthDebugSeedSubtitle =>
      'Fill Health Connect with a synthetic history';

  @override
  String get healthDebugSeedWarning =>
      'Debug builds only. Records are written into Health Connect as this app, marked as generated, and can be removed again below.';

  @override
  String get healthDebugSeedRange => 'Time range';

  @override
  String healthDebugSeedDays(int count) {
    return '$count days';
  }

  @override
  String get healthDebugSeedPresets => 'Presets';

  @override
  String get healthDebugSeedPresetsHint =>
      'A preset only picks a set of groups — adjust them below.';

  @override
  String get healthDebugSeedGroups => 'Data groups';

  @override
  String get healthDebugSeedActions => 'Actions';

  @override
  String get healthDebugSeedGenerate => 'Generate data';

  @override
  String get healthDebugSeedGenerateSubtitle =>
      'Writes day by day and replaces days already generated';

  @override
  String healthDebugSeedGenerateConfirm(int days, int groups) {
    return 'Write $days day(s) of generated data across $groups group(s) into Health Connect?';
  }

  @override
  String get healthDebugSeedGenerateAction => 'Generate';

  @override
  String healthDebugSeedProgress(int count) {
    return '$count record(s)...';
  }

  @override
  String healthDebugSeedDone(int count) {
    return 'Wrote $count record(s)';
  }

  @override
  String healthDebugSeedPartial(int written, int failed) {
    return 'Wrote $written record(s), $failed failed';
  }

  @override
  String get healthDebugSeedClear => 'Remove generated data';

  @override
  String get healthDebugSeedClearSubtitle =>
      'Deletes only records this generator wrote';

  @override
  String get healthDebugSeedClearConfirm =>
      'Delete every generated record from Health Connect and drop its rows from the store? Real data stays.';

  @override
  String get healthDebugSeedClearAction => 'Remove';

  @override
  String healthDebugSeedClearDone(int count) {
    return 'Removed $count record(s)';
  }

  @override
  String get healthDebugSeedNoGroups => 'Select at least one data group';

  @override
  String get healthDebugSeedNoPermission =>
      'Health Connect access was declined';

  @override
  String get healthDebugSeedFailed =>
      'Health Connect refused the run — check the log';

  @override
  String get healthDebugSeedUnsupported =>
      'Health Connect is only available on Android';

  @override
  String get healthDebugSeedImportHint =>
      'Generated data lands in Health Connect, not in the dashboard. Run Scan sources, then Restart import, to pull it in.';

  @override
  String get healthDebugPresetEveryday => 'Everyday';

  @override
  String get healthDebugPresetAthlete => 'Athlete';

  @override
  String get healthDebugPresetClinical => 'Clinical';

  @override
  String get healthDebugPresetEverything => 'Everything';

  @override
  String get healthDebugGroupActivity =>
      'Activity — steps, distance, energy, floors';

  @override
  String get healthDebugGroupHeart => 'Heart — rate series, resting rate, HRV';

  @override
  String get healthDebugGroupSleep => 'Sleep — one night per day with stages';

  @override
  String get healthDebugGroupWorkouts => 'Workouts — three sessions a week';

  @override
  String get healthDebugGroupBody =>
      'Body — weight, body fat, lean mass, height';

  @override
  String get healthDebugGroupVitals =>
      'Vitals — oxygen, breathing, pressure, glucose';

  @override
  String get healthDebugGroupHydration =>
      'Hydration — drinks spread over the day';

  @override
  String get toolNameSqliteViewer => 'SQLite Viewer';

  @override
  String get toolDescSqliteViewer =>
      'Inspect SQLite databases: schema, tables and free SQL';

  @override
  String get sqliteViewerOpenTitle => 'Open a SQLite database';

  @override
  String get sqliteViewerDropSubtitle =>
      'Drop a .db file here or browse for one';

  @override
  String get sqliteViewerTypeLabel => 'SQLite database';

  @override
  String get sqliteViewerInternalTitle => 'ToolLab databases';

  @override
  String get sqliteViewerInternalSubtitle =>
      'Opened as a read-only copy so the running app is not disturbed';

  @override
  String get sqliteViewerNoInternal => 'No ToolLab databases found';

  @override
  String get sqliteViewerAppDatabase => 'app database';

  @override
  String get sqliteViewerErrorMissing => 'The file no longer exists.';

  @override
  String get sqliteViewerErrorNotSqlite =>
      'This file is not a SQLite database.';

  @override
  String get sqliteViewerErrorLocked =>
      'The database is locked or cannot be read.';

  @override
  String sqliteViewerErrorUnknown(String detail) {
    return 'The database could not be opened: $detail';
  }

  @override
  String get sqliteViewerTabOverview => 'Overview';

  @override
  String get sqliteViewerTabData => 'Data';

  @override
  String get sqliteViewerTabSql => 'SQL';

  @override
  String get sqliteViewerSectionFile => 'File';

  @override
  String get sqliteViewerSectionPragmas => 'Database parameters';

  @override
  String get sqliteViewerFileName => 'Name';

  @override
  String get sqliteViewerFileSize => 'Size';

  @override
  String get sqliteViewerFilePath => 'Path';

  @override
  String get sqliteViewerSqliteVersion => 'SQLite version';

  @override
  String get sqliteViewerPageSize => 'Page size';

  @override
  String get sqliteViewerPageCount => 'Pages';

  @override
  String get sqliteViewerFreelistPages => 'Free pages';

  @override
  String get sqliteViewerEncoding => 'Encoding';

  @override
  String get sqliteViewerJournalMode => 'Journal mode';

  @override
  String get sqliteViewerAutoVacuum => 'Auto vacuum';

  @override
  String get sqliteViewerUserVersion => 'User version';

  @override
  String get sqliteViewerApplicationId => 'Application ID';

  @override
  String get sqliteViewerObjects => 'Objects';

  @override
  String get sqliteViewerTables => 'Tables';

  @override
  String get sqliteViewerViews => 'Views';

  @override
  String get sqliteViewerIndexes => 'Indexes';

  @override
  String get sqliteViewerTriggers => 'Triggers';

  @override
  String get sqliteViewerNoObjects => 'This database has no tables or views.';

  @override
  String get sqliteViewerSelectObject => 'Select a table or view.';

  @override
  String get sqliteViewerIntegrityTitle => 'Integrity';

  @override
  String get sqliteViewerRunIntegrityCheck => 'Run integrity check';

  @override
  String get sqliteViewerIntegrityOk => 'Intact';

  @override
  String get sqliteViewerIntegrityFailed => 'Problems found';

  @override
  String get sqliteViewerIntegrityEmpty => 'Not checked yet';

  @override
  String get sqliteViewerSchema => 'Schema';

  @override
  String get sqliteViewerDdl => 'Definition (DDL)';

  @override
  String get sqliteViewerForeignKeys => 'Foreign keys';

  @override
  String get sqliteViewerPrimaryKey => 'PK';

  @override
  String get sqliteViewerNotNull => 'NOT NULL';

  @override
  String get sqliteViewerUnique => 'UNIQUE';

  @override
  String sqliteViewerDefaultValue(String value) {
    return 'default $value';
  }

  @override
  String get sqliteViewerSearchHint => 'Filter rows…';

  @override
  String sqliteViewerRowRange(String start, String end, String total) {
    return '$start – $end of $total';
  }

  @override
  String get sqliteViewerPreviousPage => 'Previous page';

  @override
  String get sqliteViewerNextPage => 'Next page';

  @override
  String get sqliteViewerNoRows => 'No rows';

  @override
  String get sqliteViewerAddRow => 'Insert row';

  @override
  String get sqliteViewerDeleteRow => 'Delete row';

  @override
  String get sqliteViewerDeleteRowConfirm =>
      'Delete this row? This cannot be undone.';

  @override
  String get sqliteViewerWriteFailed => 'The change could not be written.';

  @override
  String get sqliteViewerNull => 'NULL';

  @override
  String get sqliteViewerSetNull => 'Set NULL';

  @override
  String get sqliteViewerEmptyValue => 'Empty value';

  @override
  String get sqliteViewerShowImage => 'Open image';

  @override
  String get sqliteViewerEditModeOn => 'Edit mode on';

  @override
  String get sqliteViewerEditModeOff => 'Read-only';

  @override
  String get sqliteViewerEditModeBanner =>
      'Edit mode: changes are written immediately and cannot be undone.';

  @override
  String get sqliteViewerReadOnlyNotice =>
      'Read-only. Enable edit mode to change data.';

  @override
  String get sqliteViewerSnapshotNotice =>
      'Working on a copy — changes do not reach the original file.';

  @override
  String get sqliteViewerInternalNotice =>
      'A ToolLab database, opened read-only as a copy.';

  @override
  String get sqliteViewerEnableEditTitle => 'Enable edit mode?';

  @override
  String get sqliteViewerEnableEditMessage =>
      'Writes go straight into the database file and cannot be undone.';

  @override
  String get sqliteViewerEnableEditMessageCopy =>
      'Writes go into the working copy, not the original file. Save a copy afterwards to keep the changes.';

  @override
  String get sqliteViewerEnable => 'Enable';

  @override
  String get sqliteViewerEditNotPossible =>
      'This database cannot be opened for writing.';

  @override
  String get sqliteViewerEditNotAllowedInternal =>
      'ToolLab\'s own databases stay read-only here.';

  @override
  String get sqliteViewerSaveCopy => 'Save modified copy';

  @override
  String get sqliteViewerSaveCopyFailed =>
      'The working copy is no longer available.';

  @override
  String get sqliteViewerSqlHint => 'SELECT * FROM ...';

  @override
  String get sqliteViewerSqlIdle => 'Run a statement to see its result.';

  @override
  String get sqliteViewerRun => 'Run';

  @override
  String get sqliteViewerQueryEmpty => 'Enter a statement first.';

  @override
  String get sqliteViewerReadOnlyRefusal =>
      'Read-only: only SELECT, EXPLAIN and reading PRAGMA statements run.';

  @override
  String get sqliteViewerConfirmWriteTitle => 'Run this statement?';

  @override
  String get sqliteViewerConfirmWriteMessage =>
      'It modifies the database and cannot be undone.';

  @override
  String sqliteViewerRowsReturned(String count, String ms) {
    return '$count rows in $ms ms';
  }

  @override
  String sqliteViewerRowsAffected(String count, String ms) {
    return '$count rows affected in $ms ms';
  }

  @override
  String sqliteViewerStatementDone(String ms) {
    return 'Statement executed in $ms ms';
  }

  @override
  String sqliteViewerTruncated(String count) {
    return 'Only the first $count rows are shown.';
  }

  @override
  String get sqliteViewerSqlError => 'SQL error';

  @override
  String get toolNameRenphoScale => 'Renpho Scale';

  @override
  String get toolDescRenphoScale =>
      'Local MorphoScan Nova body-composition scans, stored on this device';

  @override
  String get renphoStartScan => 'Scan for the scale';

  @override
  String get renphoStopScan => 'Stop';

  @override
  String get renphoGuestScan => 'Guest scan';

  @override
  String get renphoGuestBadge => 'Guest';

  @override
  String get renphoGuestTitle => 'Guest scan';

  @override
  String get renphoGuestHint =>
      'The scale is asked to measure as \"Guest\". Nothing from this scan is saved — no history, no Health Connect, no sync.';

  @override
  String get renphoGuestAge => 'Age (years)';

  @override
  String get renphoGuestStart => 'Start scan';

  @override
  String get renphoGuestResultTitle => 'Guest result';

  @override
  String get renphoGuestNotSaved =>
      'This reading exists only on this screen. Export it as JSON to keep it — leaving the page discards it.';

  @override
  String get renphoGuestMeasuredAt => 'Measured at';

  @override
  String get renphoGuestExport => 'Export JSON';

  @override
  String get renphoStatusIdle =>
      'Step on the scale to wake it, then start the scan.';

  @override
  String get renphoStatusDiscovering => 'Looking for the scale...';

  @override
  String get renphoStatusConnecting => 'Connecting...';

  @override
  String get renphoStatusPreparing => 'Preparing the measurement...';

  @override
  String get renphoStatusReady =>
      'Stand barefoot on the scale, then hold both handles until the result appears.';

  @override
  String get renphoStatusSaving => 'Saving the measurement...';

  @override
  String get renphoStatusRetrying =>
      'The scale did not answer. Retrying setup...';

  @override
  String get renphoErrorBluetooth =>
      'Bluetooth is unavailable or permission was refused.';

  @override
  String get renphoErrorNotFound =>
      'No scale found. Step on it to wake it, then scan again.';

  @override
  String get renphoErrorScan => 'The Bluetooth scan failed.';

  @override
  String get renphoErrorConnect =>
      'Could not connect to the scale. Step on it to wake it, then try again.';

  @override
  String get renphoErrorSetup =>
      'The scale stopped responding during setup. Step on it to wake it, then scan again.';

  @override
  String get renphoErrorSave => 'Could not save the measurement.';

  @override
  String get renphoErrorSessionLost =>
      'The connection to the scale ended before the measurement finished.';

  @override
  String get renphoPhaseComplete => 'Done';

  @override
  String get renphoStatusComplete => 'Measurement complete and saved.';

  @override
  String get renphoStepWeight => 'Weight';

  @override
  String get renphoStepImpedance => 'Handles';

  @override
  String get renphoStepResult => 'Result';

  @override
  String get renphoStepHintWeight =>
      'Stand barefoot on the scale and keep still.';

  @override
  String get renphoStepHintImpedance =>
      'Grab both handles, arms straight, and hold still.';

  @override
  String get renphoStepHintComputing => 'Calculating the body composition...';

  @override
  String get renphoImportTitle => 'Import old data';

  @override
  String get renphoImportSubtitle =>
      'Read a Renpho JSON export into the local history';

  @override
  String get renphoImportNothing => 'Nothing to import from that file.';

  @override
  String renphoImportDone(int added, int duplicates, int skipped) {
    return 'Imported $added, skipped $duplicates already present and $skipped unusable.';
  }

  @override
  String get renphoSourceImported => 'Imported from an export';

  @override
  String get renphoPhaseIdle => 'Idle';

  @override
  String get renphoPhaseDiscovering => 'Searching';

  @override
  String get renphoPhaseConnecting => 'Connecting';

  @override
  String get renphoPhasePreparing => 'Preparing';

  @override
  String get renphoPhaseReady => 'Ready';

  @override
  String get renphoPhaseSaving => 'Saving';

  @override
  String renphoImportedStored(int count) {
    return 'Also imported $count earlier measurement(s) from the scale memory';
  }

  @override
  String get renphoSyncNow => 'Sync now';

  @override
  String get renphoSectionLatest => 'Latest measurement';

  @override
  String get renphoSectionHistory => 'History';

  @override
  String get renphoDevicesTitle => 'Scale';

  @override
  String get renphoAutoConnect => 'Connect automatically';

  @override
  String get renphoAutoConnectSubtitle =>
      'Connect to the known scale as soon as it is found';

  @override
  String get renphoNoDevices => 'No scale found yet. Step on it to wake it.';

  @override
  String get renphoConnect => 'Connect';

  @override
  String get renphoConnected => 'Connected';

  @override
  String get renphoForgetDevice => 'Forget this scale';

  @override
  String get renphoNoRememberedDevice => 'No scale paired yet';

  @override
  String get renphoProfileTitle => 'Measurement profile';

  @override
  String get renphoProfileFirstRunHint =>
      'Sex, height and birth date drive every calculated value. Enter them before the first scan.';

  @override
  String get renphoProfileName => 'Name';

  @override
  String get renphoProfileNameHelper =>
      'Sent to the scale to select the user slot';

  @override
  String get renphoProfileSex => 'Sex';

  @override
  String get renphoProfileHeight => 'Height (cm)';

  @override
  String get renphoProfileHeightInvalid =>
      'Enter a height between 80 and 250 cm';

  @override
  String get renphoProfileBirthDate => 'Birth date';

  @override
  String get renphoSexMale => 'Male';

  @override
  String get renphoSexFemale => 'Female';

  @override
  String get renphoSettingsTitle => 'Scale settings';

  @override
  String get renphoSyncToHealthConnect => 'Write to Health Connect';

  @override
  String get renphoSyncToHealthConnectSubtitle =>
      'Weight, body fat, lean mass, bone mass, body water and BMR';

  @override
  String get renphoBackendSyncHint =>
      'Backend sync follows the global sync switch in the app settings.';

  @override
  String get renphoPublishNow => 'Publish now';

  @override
  String get renphoPublishNowSubtitle =>
      'Write every unpublished measurement to Health Connect';

  @override
  String get renphoRemoveFromHealthConnect => 'Remove from Health Connect';

  @override
  String get renphoRemoveFromHealthConnectSubtitle =>
      'Delete every scale record this app wrote';

  @override
  String get renphoRemoveFromHealthConnectConfirm =>
      'Delete every body-composition record this app wrote to Health Connect? The local history is kept and can be published again.';

  @override
  String get renphoRemoveFromHealthConnectFailed =>
      'Could not remove the Health Connect records';

  @override
  String renphoRemoveFromHealthConnectDone(int count) {
    return 'Removed the records; $count measurement(s) can be published again';
  }

  @override
  String get renphoPublishNothing => 'Health Connect is already up to date';

  @override
  String get renphoPublishUnsupported =>
      'Health Connect is only available on Android';

  @override
  String get renphoPublishDisabled =>
      'Writing to Health Connect is switched off';

  @override
  String get renphoPublishNoPermission =>
      'Health Connect write permission was not granted';

  @override
  String get renphoPublishThrottled => 'Already published a moment ago';

  @override
  String renphoPublishFailed(int count) {
    return '$count measurement(s) could not be published';
  }

  @override
  String renphoPublishDone(int count) {
    return 'Published $count measurement(s) to Health Connect';
  }

  @override
  String get renphoMetricWeight => 'Weight';

  @override
  String get renphoMetricBodyFat => 'Body fat';

  @override
  String get renphoMetricMuscle => 'Muscle';

  @override
  String get renphoMetricBmi => 'BMI';

  @override
  String get renphoMetricBmiOnScale => 'BMI reported by the scale';

  @override
  String get renphoMetricFatMass => 'Fat mass';

  @override
  String get renphoMetricFatFreeMass => 'Fat-free mass';

  @override
  String get renphoMetricBodyWater => 'Body water';

  @override
  String get renphoMetricVisceralFat => 'Visceral score';

  @override
  String get renphoMetricSkeletalMuscleMass => 'Skeletal muscle mass';

  @override
  String get renphoMetricProtein => 'Protein';

  @override
  String get renphoMetricLeanSoftTissue => 'Lean soft tissue';

  @override
  String get renphoMetricSubcutaneousFat => 'Subcutaneous fat';

  @override
  String get renphoMetricBoneMass => 'Bone mass';

  @override
  String get renphoMetricBmr => 'Basal metabolic rate';

  @override
  String get renphoMetricBodyScore => 'Body score';

  @override
  String get renphoMetricBodyType => 'Body type';

  @override
  String get renphoMetricObesityDegree => 'Obesity degree';

  @override
  String get renphoMetricWeightControl => 'Weight control';

  @override
  String get renphoMetricTargetWeight => 'Target weight';

  @override
  String get renphoMetricSmi => 'Skeletal muscle index';

  @override
  String get renphoTrendWeightBodyFat => 'Weight and body fat, last 7 days';

  @override
  String get renphoTrendMuscleWater => 'Muscle and body water, last 7 days';

  @override
  String get renphoHistoryEmpty =>
      'No measurements yet. Everything you scan stays on this device.';

  @override
  String get renphoDeleteMeasurement => 'Delete measurement';

  @override
  String get renphoDeleteMeasurementConfirm =>
      'Delete this measurement? It is removed from the backend and from Health Connect on the next sync.';

  @override
  String get renphoSectionReported => 'Reported by the scale';

  @override
  String get renphoSectionReportedHint =>
      'These five values plus the ten segment impedances are the whole measurement. The visceral figure is a device score, not a fat mass.';

  @override
  String get renphoSectionExact => 'Exact calculations';

  @override
  String get renphoSectionModel => 'Renpho model';

  @override
  String get renphoModelUncalibrated =>
      'These coefficients were fitted against one profile (male, 173 cm). For a different body they are indicative, not measured.';

  @override
  String get renphoSectionSegments => 'Segment composition';

  @override
  String get renphoSectionImpedance => 'Impedance';

  @override
  String get renphoSectionEnergy => 'Resting energy estimates';

  @override
  String get renphoEnergyHint =>
      'Resting-energy estimates, not measured metabolism.';

  @override
  String get renphoSectionPublished => 'Independent published equations';

  @override
  String renphoPublishedHint(String ohms) {
    return 'Peer-reviewed equations, as a cross-check. They are specified for 50 kHz resistance, which this scale does not measure; the 50 kHz column reconstructs $ohms ohm along the Cole dispersion and is the weakest assumption here.';
  }

  @override
  String get renphoSectionRecord => 'Record';

  @override
  String get renphoWholeBody20 => 'Whole body at 20 kHz';

  @override
  String get renphoWholeBody100 => 'Whole body at 100 kHz';

  @override
  String get renphoImpedanceRatio => '100/20 kHz ratio';

  @override
  String get renphoArmDifference => 'Left/right arm difference';

  @override
  String get renphoLegDifference => 'Left/right leg difference';

  @override
  String get renphoImpedanceHint =>
      'The whole-body value is an arm + torso + leg path approximation. The 100/20 kHz ratio is an extracellular-water and cell-integrity proxy.';

  @override
  String get renphoEquation => 'Equation';

  @override
  String get renphoAgeAtScan => 'Age at measurement';

  @override
  String get renphoSource => 'Source';

  @override
  String get renphoSourceStored => 'From the scale memory';

  @override
  String get renphoSourceLive => 'Live scan';

  @override
  String get renphoRawPacket => 'Raw packet';

  @override
  String get renphoCopyPacket => 'Copy packet';

  @override
  String get renphoPacketCopied => 'Packet copied';

  @override
  String get renphoSegment => 'Segment';

  @override
  String get renphoSegmentMuscle => 'Muscle';

  @override
  String get renphoSegmentOfStandard => 'Of standard';

  @override
  String get renphoSegmentFat => 'Fat';

  @override
  String get renphoSegmentLeftArm => 'Left arm';

  @override
  String get renphoSegmentRightArm => 'Right arm';

  @override
  String get renphoSegmentLeftLeg => 'Left leg';

  @override
  String get renphoSegmentRightLeg => 'Right leg';

  @override
  String get renphoSegmentTrunk => 'Trunk';

  @override
  String get renphoSegmentMuscleOfStandard => 'Muscle of standard';

  @override
  String get renphoSegmentFatOfStandard => 'Fat of standard';

  @override
  String get renphoSegmentMapHint =>
      'Tap a body part or its label for the full breakdown of that segment.';

  @override
  String get renphoSegmentTable => 'All segments as a table';

  @override
  String get renphoReportTooltip => 'Create PDF report';

  @override
  String get renphoReportTitle => 'Body composition report';

  @override
  String get renphoReportGenerated => 'Created';

  @override
  String get renphoReportMeasured => 'Measured';

  @override
  String get renphoReportYears => 'years';

  @override
  String get renphoReportAssessment => 'Assessment';

  @override
  String get renphoReportMetric => 'Metric';

  @override
  String get renphoReportValue => 'Result';

  @override
  String get renphoReportReference => 'Reference';

  @override
  String get renphoReportRating => 'Rating';

  @override
  String get renphoReportTrends => 'Last 7 days';

  @override
  String get renphoReportDisclaimer =>
      'Bioimpedance estimates from a consumer scale, not a clinical measurement. The reference ranges follow population data (WHO for BMI, ACE for body fat, EWGSOP2 for the muscle index) and do not replace a medical diagnosis.';

  @override
  String get renphoReportFailed => 'Could not create the report';

  @override
  String get renphoReportNoMeasurement => 'No measurement to report yet';

  @override
  String get renphoAssessmentSegmentMuscle => 'Weakest segment vs standard';

  @override
  String get renphoAssessmentSymmetry => 'Left/right difference';

  @override
  String get renphoRatingLow => 'Low';

  @override
  String get renphoRatingOptimal => 'Optimal';

  @override
  String get renphoRatingElevated => 'Elevated';

  @override
  String get renphoRatingHigh => 'High';

  @override
  String get renphoAnalysisTitle => 'Independent analysis';

  @override
  String get renphoAnalysisAction => 'Recalculate from raw impedance';

  @override
  String get renphoAnalysisActionHint =>
      'Rebuild this measurement from the ten raw segment impedances with published equations, then compare it against what the scale reported.';

  @override
  String get renphoAnalysisUnavailable =>
      'This measurement carries no segment impedance, so there is nothing to recalculate.';

  @override
  String get renphoAnalysisOverall => 'Overall health status';

  @override
  String get renphoAnalysisScore => 'Composite score';

  @override
  String get renphoAnalysisScoreHint =>
      'Not a published index: a roll-up of how many values below sit inside their reference range, weighted by how far outside the rest are.';

  @override
  String renphoAnalysisSummary(int inRange, int total) {
    return '$inRange of $total values are inside their reference range.';
  }

  @override
  String get renphoAnalysisFindings => 'Values against reference ranges';

  @override
  String get renphoAnalysisWholeBody => 'Whole body, recalculated';

  @override
  String get renphoAnalysisSegments => 'Arms, legs and trunk, recalculated';

  @override
  String get renphoAnalysisSegmentsHint =>
      'Absolute mass comes from the whole-body equation; the split between segments follows the volume-conductor model, in which a segment\'s conducting volume goes with its path length squared over its impedance.';

  @override
  String get renphoAnalysisComparison => 'Where the scale differs';

  @override
  String get renphoAnalysisComparisonHint =>
      'The scale reports skeletal muscle where this analysis reports lean tissue, so a positive difference there is expected. Fat and water differences are a genuine disagreement between two models of the same body.';

  @override
  String get renphoAnalysisFrequency => '50 kHz reconstruction';

  @override
  String get renphoAnalysisFrequencyHint =>
      'Validated bioimpedance equations are specified for 50 kHz resistance, which this scale never measures. Between 20 and 100 kHz the magnitude falls along the Cole dispersion, close to linear in log frequency, so the value used is interpolated there.';

  @override
  String get renphoAnalysisZ50Cole => 'Cole reconstruction (used)';

  @override
  String get renphoAnalysisZ50Linear => 'Linear in frequency';

  @override
  String get renphoAnalysisMethod => 'Method and sources';

  @override
  String get renphoAnalysisMethodText =>
      'Every figure here comes from a published, profile-independent equation applied to the reconstructed 50 kHz impedance. Two limits carry through all of them: the scale reports magnitude and no reactance, so there is no phase angle and no true extracellular/intracellular split, and magnitude runs a few percent above resistance, which biases lean estimates slightly low.';

  @override
  String get renphoAnalysisScaleColumn => 'Scale';

  @override
  String get renphoAnalysisOwnColumn => 'Recalculated';

  @override
  String get renphoAnalysisDeltaColumn => 'Difference';

  @override
  String get renphoAnalysisSegmentLean => 'Lean mass';

  @override
  String get renphoAnalysisSegmentFat => 'Fat mass';

  @override
  String get renphoAnalysisSegmentLength => 'Path length';

  @override
  String get renphoAnalysisZ50 => 'Z at 50 kHz';

  @override
  String get renphoAnalysisRatio => '100/20 kHz';

  @override
  String get renphoAnalysisVsScaleMuscle => 'vs. scale muscle';

  @override
  String get renphoMetricTotalBodyWater => 'Total body water';

  @override
  String get renphoMetricAppendicularLeanMass => 'Appendicular lean mass';

  @override
  String get renphoMetricVisceralArea => 'Visceral fat area (estimated)';

  @override
  String get renphoMetricVisceralRatingOwn =>
      'Visceral rating (own estimate, 1–30)';

  @override
  String get renphoAnalysisVisceralHint =>
      'No consumer scale measures visceral fat: the current crosses the trunk as one conductor and cannot tell fat around the organs from fat under the skin. This estimate is an anthropometric regression on age, BMI and trunk fat mass, where only trunk fat carries any impedance signal, and its 1–30 index is not the scale\'s own 1–59 rating. Read the trend, not the number, and never as a diagnosis. 100 cm² is the threshold the cardiometabolic literature is written around.';

  @override
  String get renphoAnalysisFluidModel =>
      'Dual-frequency fluid model (20/100 kHz)';

  @override
  String get renphoAnalysisFluidModelHint =>
      'Read straight from both measured frequencies: the 20/100 kHz pair fixes a Cole dispersion, its endpoints R₀ and R∞ feed the Hanai mixture model, and fat-free mass follows from the 73.2 % hydration of lean tissue instead of a population regression. The characteristic frequency and dispersion exponent are assumed, not measured — R₀ and extracellular water barely move with them, intracellular water does. The extracellular ratio is shown but not rated: |Z| standing in for resistance biases its level a few points high, so its trend carries more than its value.';

  @override
  String get renphoAnalysisDualFrequency => '20/100 kHz direct';

  @override
  String get renphoAnalysisSingleFrequency => '50 kHz reconstructed';

  @override
  String get renphoMetricExtracellularWater => 'Extracellular water (ECW)';

  @override
  String get renphoMetricIntracellularWater => 'Intracellular water (ICW)';

  @override
  String get renphoMetricEcwRatio => 'ECW / TBW';

  @override
  String get renphoMetricResistanceZero => 'Resistance at 0 Hz (R₀)';

  @override
  String get renphoMetricResistanceInfinity => 'Resistance at ∞ (R∞)';

  @override
  String get renphoMetricAppendicularMuscleMass =>
      'Appendicular skeletal muscle mass';

  @override
  String get renphoMetricAppendicularMuscleIndex =>
      'Appendicular skeletal muscle index';

  @override
  String get renphoMetricSkeletalMuscleFromLimbs =>
      'Skeletal muscle mass (from limbs)';

  @override
  String get renphoMetricFatFreeMassIndex => 'Fat-free mass index';

  @override
  String get renphoMetricFatMassIndex => 'Fat mass index';

  @override
  String get renphoMetricHydration => 'Hydration of lean mass';

  @override
  String get renphoFindingSegmentBalance => 'Left/right lean balance';

  @override
  String get renphoFindingConductionSpread => 'Segment conduction spread';

  @override
  String get renphoFindingAgreement => 'Agreement with the scale';

  @override
  String get renphoOverallExcellent => 'Excellent';

  @override
  String get renphoOverallGood => 'Good';

  @override
  String get renphoOverallFair => 'Mixed';

  @override
  String get renphoOverallAttention => 'Needs attention';

  @override
  String get renphoGuidanceBmi =>
      'Weight against height, and nothing else. It says nothing about what the weight is made of, which is why a muscular body reads high and the fat figures below matter more.';

  @override
  String get renphoGuidanceBodyFat =>
      'Fat as a share of body weight. Below the range costs hormone and immune function; above it is the figure most tied to metabolic risk.';

  @override
  String get renphoGuidanceFatMassIndex =>
      'Fat mass normalised by height, the way BMI normalises weight. It separates a heavy, lean body from a heavy, fat one, which BMI cannot.';

  @override
  String get renphoGuidanceFatFreeMassIndex =>
      'Everything that is not fat, normalised by height. It shows whether a change in weight moved muscle or fat, and is the figure to watch during a diet.';

  @override
  String get renphoGuidanceMuscleIndex =>
      'Muscle in the arms and legs over height squared, the index sarcopenia is defined on. Falling below the cut-off is linked to weakness, falls and slower recovery.';

  @override
  String get renphoGuidanceVisceralFat =>
      'The scale\'s own score for fat around the organs. It is the fat depot most tied to blood pressure, blood sugar and cardiovascular risk, and it responds well to activity.';

  @override
  String get renphoGuidanceHydration =>
      'Water as a share of fat-free mass sits near a biological constant. Far off it usually means the day was unusual — a hard session, a salty meal, too little to drink — rather than the body changing.';

  @override
  String get renphoGuidanceSegmentBalance =>
      'How far the two sides differ in lean mass. A persistent gap points at a training imbalance or an old injury; a one-off gap is often just how the handles were held.';

  @override
  String get renphoGuidanceConductionSpread =>
      'How differently one segment conducts compared to the rest of the same body. A standing-out segment can mean local fluid retention, or simply poor contact with that electrode.';

  @override
  String get renphoReportSubtitle => 'Bioelectrical impedance analysis';

  @override
  String get renphoReportPerson => 'Person';

  @override
  String renphoReportPage(int page, int pages) {
    return 'Page $page of $pages';
  }

  @override
  String get renphoReportSummary => 'Summary';

  @override
  String get renphoReportKeyValues => 'Key values';

  @override
  String get renphoReportGuidance => 'How to read these values';

  @override
  String get renphoReportRangePosition => 'Position in range';

  @override
  String get renphoReportMethodology => 'Method and sources';

  @override
  String get renphoReportMethodologyText =>
      'The scale measures weight and ten impedance magnitudes — five body segments at 20 and 100 kHz — and derives its own body composition from them. This report repeats that derivation independently, from the same raw impedances, with published equations, and prints both. Where the two disagree, neither is a reference measurement: bioimpedance estimates composition, it does not measure it.';

  @override
  String get renphoReportReferences => 'References';

  @override
  String get renphoReportNoImpedance =>
      'This measurement carries no segment impedance, so the recalculated sections are omitted.';

  @override
  String get renphoReportScaleModel => 'Reported by the scale';

  @override
  String get treadmillHistoryDeleteTitle => 'Delete Workout?';

  @override
  String get treadmillHistoryDeleteMessage =>
      'Are you sure you want to delete this workout session permanently?';

  @override
  String get treadmillHistoryExportEmpty => 'No sessions to export';

  @override
  String get treadmillHistoryExportSaved =>
      'Workouts backup saved to Downloads';

  @override
  String treadmillHistoryExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String treadmillHistoryImportFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get treadmillHistoryJsonLabel => 'JSON Backup';

  @override
  String get treadmillSimulateDevice => 'Simulate Device';

  @override
  String get treadmillConnectedDevices => 'Connected Devices';

  @override
  String get treadmillFallbackName => 'Treadmill';

  @override
  String get treadmillHrmFallbackName => 'Heart Rate Monitor';

  @override
  String treadmillConnectedStatus(String id) {
    return 'Connected | $id';
  }

  @override
  String get treadmillDisconnect => 'Disconnect';

  @override
  String get treadmillConnect => 'Connect';

  @override
  String get treadmillScanTreadmills => 'Treadmills';

  @override
  String get treadmillScanNoTreadmills => 'No treadmills found';

  @override
  String get treadmillScanHrms => 'Heart Rate Monitors';

  @override
  String get treadmillScanNoHrms => 'No heart rate monitors found';

  @override
  String get treadmillHrHistoryTitle => 'Heart Rate History';

  @override
  String get treadmillHrHistoryEmpty => 'No heart rate data recorded yet.';

  @override
  String get treadmillHrCurrent => 'Current';

  @override
  String get treadmillHrMax => 'Max';

  @override
  String get treadmillHrMin => 'Min';

  @override
  String get treadmillHrAccumulating => 'Accumulating data for chart...';

  @override
  String get treadmillLabel => 'Treadmill';

  @override
  String get codeHighlightCreateBlankFile => 'Create Blank File';

  @override
  String get imageViewerFormatPng => 'PNG (.png)';

  @override
  String get imageViewerFormatJpeg => 'JPEG (.jpg)';

  @override
  String get imageViewerFormatBmp => 'BMP (.bmp)';

  @override
  String get imageViewerFormatWebp => 'WebP (.webp)';

  @override
  String noteFailedToProcessImage(String error) {
    return 'Failed to process image: $error';
  }

  @override
  String get fastDropNotificationTitle => 'Fast Drop transfer';

  @override
  String get fastDropUploading => 'Uploading';

  @override
  String get fastDropDownloading => 'Downloading';

  @override
  String get sfMorseLiveTranslate => 'Live Translate';

  @override
  String get sfMorseDecodingAudioFile => 'Decoding audio file...';

  @override
  String get toolNameTextEditor => 'Text Editor';

  @override
  String get toolDescTextEditor =>
      'Edit text files, local or from network shares';

  @override
  String get textEditorOpenTitle => 'Open text file';

  @override
  String get textEditorDropSubtitle => 'Drop file here or click to choose';

  @override
  String get textEditorTypeLabel => 'Text and source code files';

  @override
  String get textEditorNewBlank => 'New file';

  @override
  String get textEditorPasteClipboard => 'Paste text';

  @override
  String get textEditorClipboardEmpty =>
      'Clipboard is empty or contains no text';

  @override
  String get textEditorRecentFiles => 'Recent files';

  @override
  String get textEditorNoRecentFiles => 'No recent files yet';

  @override
  String get textEditorReopenFailed => 'Could not reopen file';

  @override
  String get textEditorUnsavedTitle => 'Unsaved changes';

  @override
  String get textEditorUnsavedMessage =>
      'The document has unsaved changes. Save before closing?';

  @override
  String get textEditorDiscardChanges => 'Discard';

  @override
  String get textEditorSaveAndClose => 'Save & close';

  @override
  String get textEditorFileNameTitle => 'File name';

  @override
  String get textEditorSaveAs => 'Save as…';

  @override
  String textEditorSavedTo(Object path) {
    return 'Saved to $path';
  }

  @override
  String get textEditorFind => 'Find';

  @override
  String get textEditorFindHint => 'Search';

  @override
  String get textEditorReplaceHint => 'Replace with';

  @override
  String get textEditorFindNoResults => 'No matches';

  @override
  String get textEditorFindSearching => 'Searching…';

  @override
  String get textEditorFindPrevious => 'Previous match';

  @override
  String get textEditorFindNext => 'Next match';

  @override
  String get textEditorReplaceOne => 'Replace';

  @override
  String get textEditorReplaceAll => 'Replace all';

  @override
  String get textEditorFindMode => 'Find mode';

  @override
  String get textEditorReplaceMode => 'Replace mode';

  @override
  String get textEditorUndo => 'Undo';

  @override
  String get textEditorRedo => 'Redo';

  @override
  String get textEditorFontSmaller => 'Smaller font';

  @override
  String get textEditorFontLarger => 'Larger font';

  @override
  String get textEditorWordWrap => 'Wrap';

  @override
  String get textEditorSyntaxHighlight => 'Highlighting';

  @override
  String get textEditorUnsavedChanges => 'Unsaved changes';

  @override
  String get textEditorRemote => 'Remote';

  @override
  String get textEditorTools => 'Tools';

  @override
  String get textEditorSettings => 'Settings';

  @override
  String get textEditorDefaultsSubtitle =>
      'Defaults applied when opening a file';

  @override
  String get textEditorFontSize => 'Font size';

  @override
  String get commonCut => 'Cut';

  @override
  String get commonPaste => 'Paste';

  @override
  String get textEditorSelectAll => 'Select all';

  @override
  String get fileManagerChooseDestination => 'Choose destination folder';

  @override
  String get fileManagerSelectFolder => 'Select folder';

  @override
  String get fileManagerMoveTitle => 'Move selected files?';

  @override
  String fileManagerMoveMessage(int count, String folder) {
    return 'Move $count selected item(s) to \"$folder\"?';
  }

  @override
  String get fileManagerDateToday => 'Today';

  @override
  String get fileManagerDateYesterday => 'Yesterday';

  @override
  String get fileManagerZoomIn => 'Larger previews';

  @override
  String get fileManagerZoomOut => 'Smaller previews';

  @override
  String get fileManagerUnknownDate => 'Unknown date';

  @override
  String get fileManagerDeselectAll => 'Deselect all';

  @override
  String get fileManagerImagePreviews => 'Image previews';

  @override
  String get fileManagerCropPreviews => 'Fill the tile';

  @override
  String get fileManagerCropPreviewsHint =>
      'Crop previews to a square. Off shows the whole image, which also uses less memory.';

  @override
  String get sectionTitleGames => 'Games';

  @override
  String get toolNameRicochet => 'Ricochet';

  @override
  String get toolDescRicochet =>
      'Aim bouncing balls and destroy numbered bricks.';

  @override
  String get ricochetScore => 'Score';

  @override
  String get ricochetBest => 'Best';

  @override
  String get ricochetLevel => 'Level';

  @override
  String get ricochetBalls => 'Balls';

  @override
  String get ricochetPowerMenu => 'Power-ups';

  @override
  String get ricochetRestartLevel => 'Replay this level';

  @override
  String get ricochetRecall => 'Recall';

  @override
  String get ricochetSpeed => 'Speed';

  @override
  String ricochetSpeedActive(int multiplier) {
    return 'Speed x$multiplier';
  }

  @override
  String get ricochetGameOver => 'GAME OVER';

  @override
  String get ricochetNewBest => 'New best score!';

  @override
  String ricochetBestScore(int best) {
    return 'Best: $best';
  }

  @override
  String ricochetReachedLevel(int level) {
    return 'Reached level $level';
  }

  @override
  String get ricochetRetryLevel => 'Retry level';

  @override
  String get ricochetStartOver => 'Start over';

  @override
  String get ricochetPowerBalls => '+10 Balls';

  @override
  String get ricochetPowerBallsDesc => 'Adds 10 balls to your stash';

  @override
  String get ricochetPowerPierce => 'Pierce volley';

  @override
  String get ricochetPowerPierceDesc =>
      'One ball drills straight through bricks';

  @override
  String get ricochetPowerBomb => 'Bomb volley';

  @override
  String get ricochetPowerBombDesc => 'One ball explodes on every impact';

  @override
  String get ricochetPowerClearRow => 'Clear row';

  @override
  String get ricochetPowerClearRowDesc => 'Wipes the lowest brick row';

  @override
  String get ricochetToastPierceArmed => 'PIERCE ARMED';

  @override
  String get ricochetToastBombArmed => 'BOMB ARMED';

  @override
  String get ricochetToastRecalled => 'RECALLED';

  @override
  String get ricochetToastRowCleared => 'ROW CLEARED';

  @override
  String get ricochetToastPlusOneBall => '+1 BALL';

  @override
  String get ricochetHintDragToAim => 'Drag anywhere to aim';

  @override
  String get ricochetChipPierce => 'PIERCE';

  @override
  String get ricochetChipBomb => 'BOMB';

  @override
  String ricochetToastPlusBalls(int count) {
    return '+$count BALLS';
  }

  @override
  String ricochetToastSpeed(int multiplier) {
    return 'SPEED x$multiplier';
  }

  @override
  String ricochetToastAutoSpeed(int multiplier) {
    return 'AUTO SPEED x$multiplier';
  }

  @override
  String ricochetBannerLevel(int level) {
    return 'LEVEL $level';
  }

  @override
  String ricochetPopupDoubled(int points) {
    return '+$points x2!';
  }

  @override
  String get ricochetSoundOn => 'Sound on';

  @override
  String get ricochetSoundOff => 'Sound off';

  @override
  String get ricochetHowToPlay => 'How to play';

  @override
  String get ricochetHelpTitle => 'How to play Ricochet';

  @override
  String get ricochetHelpText =>
      'Drag on the board and release to aim and fire. Each volley moves the bricks down one row. Clear every brick before one reaches the red line.\n\nCollect green (+) pickups for permanent extra balls. Pink split tiles create one temporary angled ball when broken. Power-ups can add balls, arm a piercing ball, arm an explosive ball, or clear the lowest row.\n\nKeyboard: Left/Right or A/D aim, Space or Enter fires, R recalls balls, and F speeds up a volley.';

  @override
  String get toolName2048 => '2048';

  @override
  String get toolDesc2048 =>
      'Swipe to slide the board, merge equal tiles, and chase a single 2048 out of a grid that keeps filling up.';

  @override
  String get twenty48Score => 'Score';

  @override
  String get twenty48Best => 'Best';

  @override
  String get twenty48Moves => 'Moves';

  @override
  String get twenty48Highest => 'Highest';

  @override
  String get twenty48Undo => 'Undo';

  @override
  String get twenty48NewGame => 'New game';

  @override
  String get twenty48NoMovesLeft => 'NO MOVES LEFT';

  @override
  String twenty48ReachedTile(int value) {
    return 'Reached $value';
  }

  @override
  String get twenty48NewBest => 'New best score!';

  @override
  String twenty48BestScore(int best) {
    return 'Best: $best';
  }

  @override
  String get twenty48YouWin => 'YOU WIN!';

  @override
  String twenty48WinSubtitle(int score) {
    return 'Score: $score';
  }

  @override
  String get twenty48KeepPlaying => 'Keep playing';

  @override
  String get twenty48SettingsTitle => '2048 Settings';

  @override
  String get twenty48Sound => 'Sound';

  @override
  String get twenty48SoundSubtitle => 'Play sound effects';

  @override
  String get twenty48Haptics => 'Haptics';

  @override
  String get twenty48HapticsSubtitle => 'Vibrate on merges';

  @override
  String get toolNameChainDrop => 'Chain Drop';

  @override
  String get toolDescChainDrop =>
      'Drop numbered discs into a 7x7 well, clear runs that match their value, and chase the chain reactions before the rising cracked discs bury you.';

  @override
  String get chaindropScore => 'Score';

  @override
  String get chaindropBest => 'Best';

  @override
  String get chaindropLevel => 'Level';

  @override
  String get chaindropNewGame => 'New game';

  @override
  String get chaindropGameOver => 'GAME OVER';

  @override
  String get chaindropNewBest => 'New best score!';

  @override
  String chaindropBestScore(int best) {
    return 'Best: $best';
  }

  @override
  String chaindropLevelReached(int level) {
    return 'Reached level $level';
  }

  @override
  String get chaindropSettingsTitle => 'Chain Drop Settings';

  @override
  String get chaindropSound => 'Sound';

  @override
  String get chaindropSoundSubtitle => 'Play sound effects';

  @override
  String get chaindropHaptics => 'Haptics';

  @override
  String get chaindropHapticsSubtitle => 'Vibrate on pops and breaks';

  @override
  String get chaindropFaithfulRules => 'Classic rules';

  @override
  String get chaindropFaithfulRulesSubtitle =>
      'Raise a full bottom row; second hits reveal numbers';

  @override
  String get chaindropUndo => 'Undo last drop';

  @override
  String get chaindropPowerMenu => 'Power-ups';

  @override
  String get chaindropPowerClearColumn => 'Clear column';

  @override
  String get chaindropPowerClearColumnDesc =>
      'Empties the tallest column on the board';

  @override
  String get chaindropPowerDefuse => 'Defuse';

  @override
  String get chaindropPowerDefuseDesc =>
      'Removes the most-damaged cracked disc';

  @override
  String get chaindropPowerReroll => 'Reroll queue';

  @override
  String get chaindropPowerRerollDesc => 'Rerolls all 3 upcoming discs';

  @override
  String get chaindropPowerWildDisc => 'Wild disc';

  @override
  String get chaindropPowerWildDiscDesc =>
      'Your next disc copies a neighbor\'s number';

  @override
  String get toolNameLumaWell => 'Luma Well';

  @override
  String get toolDescLumaWell =>
      'Place glowing orbs around a turning well and combine equals into brighter forms.';

  @override
  String get toolNameDriftBloom => 'Drift Bloom';

  @override
  String get toolDescDriftBloom =>
      'Steer a drifting seed through wind rings and bloom petals.';

  @override
  String get driftBloomScore => 'Score';

  @override
  String get driftBloomBest => 'Best';

  @override
  String get driftBloomPetals => 'Petals';

  @override
  String get driftBloomNewGame => 'New game';

  @override
  String driftBloomCombo(int combo) {
    return 'Combo x$combo';
  }

  @override
  String get driftBloomCoachHint => 'Drag to steer the seed through the rings';

  @override
  String get driftBloomSettingsTitle => 'Drift Bloom Settings';

  @override
  String get driftBloomHaptics => 'Haptics';

  @override
  String get driftBloomHapticsSubtitle => 'Vibrate when a petal blooms';

  @override
  String get driftBloomSound => 'Sound';

  @override
  String get driftBloomSoundSubtitle => 'Bloom chimes and ambient breeze';

  @override
  String get driftBloomEasyMode => 'Gentle breeze';

  @override
  String get driftBloomEasyModeSubtitle => 'Slower drift and fewer wind rings';

  @override
  String get driftBloomRingLife => 'Ring lifetime';

  @override
  String get driftBloomRingLifeSubtitle => 'How long wind rings stay open';

  @override
  String driftBloomRingLifeOptionSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String get driftBloomHelpTitle => 'How to play';

  @override
  String get driftBloomHelpSubtitle => 'Steer, bloom, and chain';

  @override
  String get driftBloomGoal =>
      'Guide the seed through rings and bloom a full flower';

  @override
  String get driftBloomHelpSteer => 'Steer the seed';

  @override
  String get driftBloomHelpSteerText =>
      'Touch and drag anywhere. The seed drifts with the breeze and follows your finger with a soft pull.';

  @override
  String get driftBloomHelpRings => 'Wind rings';

  @override
  String get driftBloomHelpRingsText =>
      'Rings fade after a while. The outer circle only grazes; the small gold center blooms.';

  @override
  String get driftBloomHelpBloom => 'Bloom petals';

  @override
  String get driftBloomHelpBloomText =>
      'Fly through a gold center to bloom a petal. Bloomed petals orbit your seed.';

  @override
  String get driftBloomHelpGolden => 'Golden rings';

  @override
  String get driftBloomHelpGoldenText =>
      'Some rings glow gold all over. Their centers are worth double points and burst more sparks.';

  @override
  String get driftBloomHelpCombo => 'Chain blooms';

  @override
  String get driftBloomHelpComboText =>
      'Blooms within 5 seconds chain a combo worth up to 5x points. Letting a fresh ring expire resets it.';

  @override
  String get lumaWellScore => 'Score';

  @override
  String get lumaWellBest => 'Best';

  @override
  String get lumaWellMerges => 'Merges';

  @override
  String get lumaWellStage => 'Stage';

  @override
  String get lumaWellNewGame => 'New game';

  @override
  String get lumaWellNewGameConfirmTitle => 'Start a new game?';

  @override
  String get lumaWellNewGameConfirmText =>
      'Your current planet and score will be replaced.';

  @override
  String get lumaWellGameOver => 'WELL FULL';

  @override
  String get lumaWellNewBest => 'New best score!';

  @override
  String lumaWellBestScore(int best) {
    return 'Best: $best';
  }

  @override
  String lumaWellMergesMade(int merges) {
    return '$merges merges made';
  }

  @override
  String get lumaWellPowerMenu => 'Power-ups';

  @override
  String get lumaWellPulse => 'Pulse';

  @override
  String get lumaWellPulseSubtitle => 'Push loose matter away to clear a path';

  @override
  String get lumaWellStabilize => 'Stabilize';

  @override
  String get lumaWellStabilizeSubtitle =>
      'Slow drifting matter for a short time';

  @override
  String get lumaWellGrow => 'Focus field';

  @override
  String get lumaWellGrowSubtitle => 'Make the next 3 capture rings smaller';

  @override
  String lumaWellPowerMenuCharges(int charges) {
    return 'Power-ups ($charges)';
  }

  @override
  String get lumaWellSettingsTitle => 'Luma Well Settings';

  @override
  String get lumaWellSound => 'Sound';

  @override
  String get lumaWellSoundSubtitle => 'Play sound effects';

  @override
  String get lumaWellHaptics => 'Haptics';

  @override
  String get lumaWellHapticsSubtitle => 'Vibrate when orbs combine';

  @override
  String get lumaWellEasyMode => 'Gentle start';

  @override
  String get lumaWellEasyModeSubtitle => 'Begin with fewer drifting orbs';

  @override
  String get lumaWellUnlimitedPowers => 'Unlimited power-ups';

  @override
  String get lumaWellUnlimitedPowersSubtitle =>
      'Use power-ups without spending charges';

  @override
  String get lumaWellCaptureTime => 'Capture time';

  @override
  String get lumaWellCaptureTimeSubtitle => 'How long to hold a valid ring';

  @override
  String lumaWellCaptureTimeOptionSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String get lumaWellTouchOffset => 'Touch offset';

  @override
  String get lumaWellTouchOffsetSubtitle =>
      'Shift the capture point away from your finger';

  @override
  String get lumaWellTouchOffsetDirectionNone => 'Off';

  @override
  String get lumaWellTouchOffsetDirectionNorth => 'Up';

  @override
  String get lumaWellTouchOffsetDirectionNorthEast => 'Up-right';

  @override
  String get lumaWellTouchOffsetDirectionEast => 'Right';

  @override
  String get lumaWellTouchOffsetDirectionSouthEast => 'Down-right';

  @override
  String get lumaWellTouchOffsetDirectionSouth => 'Down';

  @override
  String get lumaWellTouchOffsetDirectionSouthWest => 'Down-left';

  @override
  String get lumaWellTouchOffsetDirectionWest => 'Left';

  @override
  String get lumaWellTouchOffsetDirectionNorthWest => 'Up-left';

  @override
  String get lumaWellTouchOffsetDistance => 'Offset distance';

  @override
  String lumaWellTouchOffsetDistancePixels(int pixels) {
    return '${pixels}px';
  }

  @override
  String get lumaWellExpandField => 'Expand field';

  @override
  String get lumaWellExpandFieldSubtitle => 'Next 3 rings are wider but slower';

  @override
  String get lumaWellFocusField => 'Focus field';

  @override
  String get lumaWellFocusFieldSubtitle =>
      'Next 3 rings are smaller but faster';

  @override
  String get lumaWellThinField => 'Thin field';

  @override
  String get lumaWellThinFieldSubtitle =>
      'Remove the outermost 25% of floating orbs';

  @override
  String get lumaWellGoal =>
      'Merge compatible matter and feed the growing planet';

  @override
  String get lumaWellHelpTitle => 'How to play';

  @override
  String get lumaWellHelpSubtitle => 'Capture, merge, and grow';

  @override
  String get lumaWellHelpCapture => 'Capture a group';

  @override
  String get lumaWellHelpCaptureText =>
      'Touch and hold around two or more nearby orbs. Values may differ by one at most: 1 and 2 work; 1 and 3 do not.';

  @override
  String get lumaWellHelpHold => 'Hold for 1.5 seconds';

  @override
  String get lumaWellHelpHoldText =>
      'Keep the ring still for 1.5 seconds. If the highest and lowest values differ by more than one, the merge fails.';

  @override
  String get lumaWellHelpGrow => 'Grow the planet';

  @override
  String get lumaWellHelpGrowText =>
      'Merged matter flies into the planet. Reach each mass target to advance a stage and earn a power charge.';

  @override
  String get lumaWellHelpChallenge => 'Manage the field';

  @override
  String get lumaWellHelpChallengeText =>
      'New orb values and faster spawning make compatible groups harder to find. Use power charges when the field gets crowded.';

  @override
  String get lumaWellHelpValues => 'Value releases';

  @override
  String get lumaWellHelpValuesText =>
      'Stage 1 starts with 1 and 2. Stages 2, 3, 4, and 5 add 3, 4, 5, and 6. Values stop at 6.';

  @override
  String get lumaWellHelpPowerOrb => 'Power orb';

  @override
  String get lumaWellHelpPowerOrbText =>
      'Star orbs fit any value range, but need at least two normal orbs in the ring. Gold grants a charge, cyan expands the next 3 rings, and violet focuses the next 3 rings.';

  @override
  String get lumaWellPowerOrbCollected =>
      'Power orb collected: +1 power-up charge';

  @override
  String get lumaWellExpandOrbCollected =>
      'Expand orb collected: next 3 rings are wider and slower';

  @override
  String get lumaWellFocusOrbCollected =>
      'Focus orb collected: next 3 rings are smaller and faster';

  @override
  String get lumaWellStatsTitle => 'Run stats';

  @override
  String get lumaWellBestCombo => 'Best combo';

  @override
  String get lumaWellAccuracy => 'Capture accuracy';

  @override
  String get lumaWellAttempts => 'Capture attempts';

  @override
  String get lumaWellVolatileDrained =>
      'Volatile matter drained the merge and broke the combo';

  @override
  String get lumaWellHelpVolatile => 'Volatile matter';

  @override
  String get lumaWellHelpVolatileText =>
      'Dark ✕ orbs fit any value range but add no planet mass, shrink the payout, and break your combo. Merge quickly before they drift into your ring.';

  @override
  String get lumaWellHelpCombo => 'Combo streak';

  @override
  String get lumaWellHelpComboText =>
      'Merges within 6 seconds chain a combo that multiplies score up to 5x. A volatile orb or a long pause resets it.';

  @override
  String get lumaWellCoachHint => 'Touch and hold a group of orbs';

  @override
  String get toolNameVoiceDistorter => 'Voice Distorter';

  @override
  String get toolDescVoiceDistorter =>
      'Record a voice clip and remix it with fun voice effects';

  @override
  String get voiceDistorterModeClip => 'Clip';

  @override
  String get voiceDistorterModeLive => 'Live';

  @override
  String get voiceDistorterTapToRecord => 'Tap to record';

  @override
  String get voiceDistorterTapToStop => 'Tap to stop';

  @override
  String get voiceDistorterHoldToTalk => 'Hold to talk';

  @override
  String get voiceDistorterRecording => 'Recording…';

  @override
  String get voiceDistorterNoClipHint =>
      'Record a short clip, then try an effect below';

  @override
  String get voiceDistorterPlay => 'Play';

  @override
  String get voiceDistorterStop => 'Stop';

  @override
  String get voiceDistorterReRecord => 'Re-record';

  @override
  String get voiceDistorterClipTooShort =>
      'Too short — hold the button while you talk';

  @override
  String get voiceDistorterClipFailed => 'The recording could not be loaded';

  @override
  String get voiceDistorterSaveClip => 'Save clip';

  @override
  String get voiceDistorterExportFormatTitle => 'Save as';

  @override
  String get voiceDistorterFormatUncompressed => 'Uncompressed, largest file';

  @override
  String get voiceDistorterFormatCompressed => 'Compressed, small file';

  @override
  String get voiceDistorterFormatLossless => 'Lossless, compressed';

  @override
  String get voiceDistorterExporting => 'Rendering…';

  @override
  String get voiceDistorterExportFailed => 'Could not render the clip';

  @override
  String get voiceDistorterPresetsTitle => 'Effects';

  @override
  String get voiceDistorterCustomTitle => 'Custom';

  @override
  String get voiceDistorterPitch => 'Pitch';

  @override
  String get voiceDistorterFormant => 'Formant';

  @override
  String get voiceDistorterRobot => 'Robot';

  @override
  String get voiceDistorterEcho => 'Echo';

  @override
  String get voiceDistorterReverb => 'Reverb';

  @override
  String get voiceDistorterLofi => 'Lo-Fi';

  @override
  String get voiceDistorterDistortion => 'Distortion';

  @override
  String get voiceDistorterSaveAsPreset => 'Save as preset';

  @override
  String get voiceDistorterSavePresetTitle => 'Save preset';

  @override
  String get voiceDistorterPresetNameLabel => 'Preset name';

  @override
  String get voiceDistorterDeletePresetTitle => 'Delete preset?';

  @override
  String voiceDistorterDeletePresetMessage(String name) {
    return 'Delete \"$name\"? This can\'t be undone.';
  }

  @override
  String get voiceDistorterMicDenied => 'Microphone permission denied';

  @override
  String get voiceDistorterMicUnavailable => 'Microphone unavailable';

  @override
  String get voiceDistorterPresetChipmunk => 'Chipmunk';

  @override
  String get voiceDistorterPresetHelium => 'Helium';

  @override
  String get voiceDistorterPresetDeepVoice => 'Deep Voice';

  @override
  String get voiceDistorterPresetGiant => 'Giant';

  @override
  String get voiceDistorterPresetRobot => 'Robot';

  @override
  String get voiceDistorterPresetCyborg => 'Cyborg';

  @override
  String get voiceDistorterPresetAlien => 'Alien';

  @override
  String get voiceDistorterPresetTelephone => 'Telephone';

  @override
  String get voiceDistorterPresetRadio => 'Radio';

  @override
  String get voiceDistorterPresetGhost => 'Ghost';

  @override
  String get voiceDistorterPresetMonster => 'Monster';

  @override
  String get voiceDistorterPresetDarkLord => 'Dark Lord';

  @override
  String get toolNameDepot => 'Depot';

  @override
  String get toolDescDepot =>
      'Portfolio overview and broker PDF import for Parqet';

  @override
  String get depotTabOverview => 'Overview';

  @override
  String get depotTabAllocation => 'Allocation';

  @override
  String get depotTabImport => 'PDF Import';

  @override
  String get depotTabActivities => 'Activities';

  @override
  String get depotTabWishlist => 'Wishlist';

  @override
  String get depotWishlistAddTitle => 'Add to wishlist';

  @override
  String get depotWishlistAdd => 'Add security';

  @override
  String get depotWishlistRefresh => 'Refresh quotes';

  @override
  String get depotWishlistCopy => 'Copy wishlist as image';

  @override
  String get depotWishlistCopied => 'Wishlist copied to clipboard';

  @override
  String get depotWishlistCopyFailed => 'Could not copy wishlist to clipboard';

  @override
  String get depotWishlistSearchHint => 'Search by name, ticker or ISIN';

  @override
  String get depotWishlistShowEuro => 'Show prices in euros';

  @override
  String get depotWishlistEuroSwitchHint =>
      'Converted prices are estimates (≈).';

  @override
  String get depotWishlistLinkIsin => 'Add ISIN to existing entry';

  @override
  String get depotWishlistEmpty => 'Your wishlist is empty';

  @override
  String get depotWishlistEmptyHint =>
      'Follow stocks, ETFs and crypto without adding them to your portfolio.';

  @override
  String get depotWishlistNoResults => 'No matching securities.';

  @override
  String get depotWishlistSearchFailed =>
      'Search failed. Check your connection.';

  @override
  String get depotWishlistLoadFailed =>
      'Could not load the wishlist. Reopen the app to try again.';

  @override
  String get depotWishlistAddFailed =>
      'Could not add this security. Check your connection and try again.';

  @override
  String get depotWishlistAlreadyAdded => 'On wishlist';

  @override
  String get depotWishlistRemove => 'Remove from wishlist';

  @override
  String get depotWishlistRemoveFailed => 'Could not remove this security.';

  @override
  String get depotWishlistQuoteFailed => 'Quote unavailable';

  @override
  String get depotWishlistPrice => 'Price';

  @override
  String get depotWishlistOriginalPrice => 'Listing price';

  @override
  String get depotWishlistEuroPrice => 'Approx. price in EUR';

  @override
  String get depotWishlistNativeHistory =>
      'Chart and returns use the listing currency';

  @override
  String get depotWishlistHistoryLoading => 'Loading price history…';

  @override
  String get depotWishlistHistoryUnavailable => 'Price history unavailable.';

  @override
  String depotHoldingDayTrend(String symbol, String currency) {
    return 'Last 24 hours · Yahoo $symbol · $currency';
  }

  @override
  String get depotWishlistFxNote =>
      'EUR price uses the latest exchange rate. Historical prices and returns are in the listing currency.';

  @override
  String get depotWishlistFxUnavailable =>
      'EUR exchange rate unavailable; showing the listing currency.';

  @override
  String get depotWishlistToday => 'Today';

  @override
  String get depotWishlistAddedPrice => 'Price when added';

  @override
  String get depotWishlistAddedOn => 'Added on';

  @override
  String get depotWishlistSinceAdded => 'Since added';

  @override
  String get depotWishlistDayRange => 'Day range';

  @override
  String get depotWishlistYearRange => '52-week range';

  @override
  String get depotWishlistChart => 'Price, last 12 months';

  @override
  String get depotWishlistRange1m => '1 month';

  @override
  String get depotWishlistRange6m => '6 months';

  @override
  String get depotWishlistRange1y => '1 year';

  @override
  String get depotConnectTitle => 'Connect Parqet';

  @override
  String get depotConnectBody =>
      'Sign in with your Parqet account to mirror your portfolios, holdings and activities on this device.';

  @override
  String get depotConnectAction => 'Set up';

  @override
  String get depotNoDataYet => 'No data synced yet';

  @override
  String get depotAllPortfolios => 'All portfolios';

  @override
  String depotLastSync(String time) {
    return 'Synced $time';
  }

  @override
  String get depotNeverSynced => 'Never synced';

  @override
  String get depotSyncNow => 'Sync now';

  @override
  String get depotWorkSyncText => 'Syncing with Parqet…';

  @override
  String get depotWorkAllocationText => 'Loading allocation data…';

  @override
  String get depotSettingsTitle => 'Parqet connection';

  @override
  String get depotSettingsSectionParqet => 'Parqet integration';

  @override
  String get depotSettingsIntro =>
      'Create a private integration with read and write access in the Parqet developer console (write is used to upload imported PDFs), register the redirect URL below and paste its client ID here.';

  @override
  String get depotSettingsOpenConsole => 'Open developer console';

  @override
  String get depotSettingsClientId => 'Client ID';

  @override
  String get depotSettingsRedirectUri => 'Redirect URL';

  @override
  String get depotSettingsCopied => 'Copied';

  @override
  String get depotSettingsConnect => 'Connect with Parqet';

  @override
  String get depotSettingsReconnect => 'Reconnect';

  @override
  String get depotSettingsConnecting => 'Waiting for the browser login…';

  @override
  String get depotSettingsDisconnect => 'Disconnect';

  @override
  String get depotSettingsDisconnectConfirm =>
      'Remove the Parqet login? Synced data stays on this device as an offline copy.';

  @override
  String get depotSettingsConnected => 'Connected';

  @override
  String get depotSettingsNotConnected => 'Not connected';

  @override
  String get depotSettingsGrantedAccess => 'Granted access';

  @override
  String get depotSettingsAccessReadWrite => 'Read and write';

  @override
  String get depotSettingsAccessReadOnly =>
      'Read only - reconnect to allow uploads';

  @override
  String get depotSettingsSectionSync => 'Sync';

  @override
  String get depotExportSection => 'Data';

  @override
  String get depotExportTitle => 'Export all data';

  @override
  String get depotExportSubtitle =>
      'All synced tables as a SQLite database and CSV files in one ZIP, usable without Parqet';

  @override
  String get depotExportDone => 'Data exported';

  @override
  String get depotClearDataTitle => 'Delete local data';

  @override
  String get depotClearDataSubtitle =>
      'Removes all synced depot data from this device. The wishlist and the Parqet login stay';

  @override
  String get depotClearDataConfirm =>
      'Delete all depot data on this device, including positions, transactions, dividends, logos and allocation data? This cannot be undone. Export the data first if you want to keep a copy. While connected, the next sync downloads everything from Parqet again.';

  @override
  String get depotClearDataAction => 'Delete';

  @override
  String get depotClearDataDone => 'Local data deleted';

  @override
  String get depotReportPdf => 'PDF report';

  @override
  String get depotReportFailed => 'Could not create the PDF report';

  @override
  String get depotReportTitle => 'Portfolio report';

  @override
  String depotReportCreated(String time) {
    return 'Created $time';
  }

  @override
  String get depotReportWithSold => 'incl. sold';

  @override
  String depotReportSorted(String sort) {
    return 'sorted by $sort';
  }

  @override
  String depotMoversTitle(String period) {
    return 'Biggest movers ($period)';
  }

  @override
  String get depotMoversCopy => 'Copy as image';

  @override
  String get depotMoversCopied => 'Movers copied to clipboard';

  @override
  String get depotMoversCopyFailed => 'Could not copy movers to clipboard';

  @override
  String depotReportHoldings(int count, String period) {
    return 'Holdings ($count) · $period';
  }

  @override
  String get depotReportDetails => 'All-time figures per holding';

  @override
  String get depotReportColHolding => 'Holding';

  @override
  String get depotReportColPrice => 'Price';

  @override
  String get depotReportColUnrealized => 'Unrealized';

  @override
  String get depotReportColRealized => 'Realized';

  @override
  String get depotReportColSince => 'Since';

  @override
  String get depotReportTotal => 'Total';

  @override
  String get depotReportDisclaimer =>
      'Figures from Parqet as of the last sync, in the portfolio currency. Gain and return per holding cover the selected period; the all-time table covers the whole history. Not investment advice.';

  @override
  String depotReportPage(int page, int pages) {
    return 'Page $page of $pages';
  }

  @override
  String get depotLogosTitle => 'Holding logos';

  @override
  String get depotLogosDescription =>
      'Download Parqet logos for offline use. Scrolling never fetches images; sync does so only with automatic download on.';

  @override
  String get depotLogosDownload => 'Download missing logos';

  @override
  String get depotLogosAuto => 'Download new logos automatically';

  @override
  String get depotLogosAutoDescription =>
      'After each sync, fetch the logos of positions that have none yet.';

  @override
  String depotLogosCached(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logos saved on this device',
      one: '1 logo saved on this device',
    );
    return '$_temp0';
  }

  @override
  String depotLogosProgress(int completed, int total) {
    return 'Processed $completed of $total';
  }

  @override
  String depotLogosFailed(int count) {
    return '$count logos could not be downloaded. Tap to retry missing logos.';
  }

  @override
  String get depotLogosCacheError =>
      'Could not read or save the logo cache. Tap to retry.';

  @override
  String get depotSyncAllTitle => 'Sync all data again';

  @override
  String get depotSyncAllSubtitle =>
      'Re-read every activity from Parqet, for example after deleting bookings there';

  @override
  String get depotSettingsBackgroundTitle => 'Background sync';

  @override
  String get depotSettingsBackgroundSubtitle =>
      'Pull portfolio values from Parqet while the app is closed';

  @override
  String get depotLoginBrowserTitle => 'Parqet connected';

  @override
  String get depotLoginInAppTitle => 'Connect with Parqet';

  @override
  String get depotLoginBrowserBody =>
      'You can close this tab and return to ToolLab.';

  @override
  String get depotSettingsClientIdRequired =>
      'Enter the integration\'s client ID first.';

  @override
  String get depotParqetPairClientTitle => 'Enter your Parqet client ID';

  @override
  String get depotParqetPairReceive => 'Log in from your phone';

  @override
  String get depotParqetPairReceiveHint =>
      'On your phone, open ToolLab › Depot › Parqet connection › Send login to a TV, then scan this code. Both devices must be on the same network.';

  @override
  String get depotParqetPairNoNetwork =>
      'This device has no network address to receive the login on.';

  @override
  String get depotParqetPairFailed =>
      'The phone\'s login could not be completed. Close this and try again.';

  @override
  String get depotParqetPairSendTitle => 'Send login to a TV';

  @override
  String get depotParqetPairSendSubtitle =>
      'Scan the code a TV shows under Log in from your phone';

  @override
  String get depotParqetPairSendHint =>
      'Scan the code on the TV, then enter your Parqet integration\'s client ID and sign in. The response is encrypted over your local network.';

  @override
  String get depotParqetPairInvalidCode => 'This is not a Parqet login code.';

  @override
  String get depotParqetPairSent => 'Login sent to the TV';

  @override
  String get depotParqetPairSendFailed =>
      'The TV could not be reached. Check that both devices are on the same network.';

  @override
  String get depotKpiValue => 'Value';

  @override
  String get depotKpiNetInvested => 'Net invested';

  @override
  String depotKpiOnNetInvested(String percent) {
    return '$percent on net invested';
  }

  @override
  String depotKpiCostBasis(String amount) {
    return 'Cost basis $amount';
  }

  @override
  String get depotKpiInvestedInfo =>
      'Net invested: everything bought minus all sale proceeds, so the money of your own still in the depot. Realized gains are already taken out.\n\nCost basis: purchase cost of the positions held now, as Parqet shows it. It still contains gains from sales that were reinvested.';

  @override
  String get depotKpiTotalGain => 'Total gain';

  @override
  String get depotKpiUnrealized => 'Unrealized return';

  @override
  String get depotKpiRealized => 'Realized gains';

  @override
  String get depotKpiDividends => 'Dividends';

  @override
  String get depotKpiXirr => 'IRR (p.a.)';

  @override
  String get depotKpiTtwror => 'TTWROR';

  @override
  String get depotKpiCosts => 'Fees & taxes';

  @override
  String depotKpiTtwrorDetail(String percent) {
    return 'TTWROR $percent';
  }

  @override
  String get depotKpiValueInfo =>
      'Market value of all open positions at the end of the selected period.';

  @override
  String get depotKpiTotalGainInfo =>
      'Price gains of the open positions, realized gains from sales and dividends in the selected period, after fees and taxes. The line below relates it to the net invested money.';

  @override
  String get depotKpiUnrealizedInfo =>
      'Price gain of the positions you still hold in the selected period, as percent and in money below. It only becomes realized when you sell.';

  @override
  String get depotKpiReturnInfo =>
      'IRR (internal rate of return, p.a.): your personal yearly return. It counts when and how much money you paid in or took out, like the interest rate of a savings account would.\n\nTTWROR (true time-weighted rate of return): the return of the selected period with all deposits and withdrawals taken out. It only measures how well the holdings did and compares with funds and indices.';

  @override
  String get depotKpiRealizedInfo =>
      'Gains and losses from sales in the selected period, after fees and taxes.';

  @override
  String get depotKpiDividendsInfo =>
      'Dividends and interest paid out in the selected period, after taxes.';

  @override
  String get depotKpiCostsInfo =>
      'Order fees and taxes paid in the selected period.';

  @override
  String get depotChartTitle => 'Portfolio value';

  @override
  String get depotChartValue => 'Value';

  @override
  String get depotChartInvested => 'Net invested';

  @override
  String get depotChartChange => 'Change';

  @override
  String get depotChartGain => 'Performance';

  @override
  String get depotDetailSector => 'Sector';

  @override
  String get depotDetailIndustry => 'Industry';

  @override
  String get depotDetailCountry => 'Country';

  @override
  String get depotDetailDividendYield => 'Expected dividend yield';

  @override
  String get depotDetailDividendFrequency => 'Payout frequency';

  @override
  String get depotDetailNextExDate => 'Next ex-date';

  @override
  String get depotDetailNextPayDate => 'Next pay date';

  @override
  String get depotRangeToday => 'Today';

  @override
  String get depotRange7d => '7D';

  @override
  String get depotRange1m => '1M';

  @override
  String get depotRange3m => '3M';

  @override
  String get depotRangeYtd => 'YTD';

  @override
  String get depotRange1y => '1Y';

  @override
  String get depotRange3y => '3Y';

  @override
  String get depotRangeMax => 'Max';

  @override
  String get depotAllocationTitle => 'Allocation';

  @override
  String get depotAllocationRefresh => 'Update missing allocation data';

  @override
  String get depotAllocationByRegion => 'By region';

  @override
  String depotAllocationUsdExposure(String share, String loss) {
    return '≈ $share in USD · a 10 % weaker dollar ≈ $loss';
  }

  @override
  String get depotAllocationBySector => 'By sector';

  @override
  String get depotAllocationByIndustry => 'By industry';

  @override
  String get depotAllocationPositions => 'Weight by position';

  @override
  String get depotAllocationUnclassified => 'Unclassified';

  @override
  String get depotAllocationOtherIndustries => 'Other industries';

  @override
  String get depotAllocationFundRest => 'ETFs & funds (other holdings)';

  @override
  String get depotAllocationEmpty =>
      'There are no open positions to break down.';

  @override
  String get depotRegionNorthAmerica => 'North America';

  @override
  String get depotRegionSouthAmerica => 'South America';

  @override
  String get depotRegionEurope => 'Europe';

  @override
  String get depotRegionAsia => 'Asia';

  @override
  String get depotRegionOceania => 'Oceania';

  @override
  String get depotRegionAfrica => 'Africa';

  @override
  String get depotRegionOther => 'Other';

  @override
  String get depotSectorTechnology => 'Technology';

  @override
  String get depotSectorFinancialServices => 'Financial Services';

  @override
  String get depotSectorConsumerCyclical => 'Consumer Cyclical';

  @override
  String get depotSectorConsumerDefensive => 'Consumer Defensive';

  @override
  String get depotSectorHealthcare => 'Healthcare';

  @override
  String get depotSectorIndustrials => 'Industrials';

  @override
  String get depotSectorEnergy => 'Energy';

  @override
  String get depotSectorBasicMaterials => 'Basic Materials';

  @override
  String get depotSectorCommunicationServices => 'Communication Services';

  @override
  String get depotSectorUtilities => 'Utilities';

  @override
  String get depotSectorRealEstate => 'Real Estate';

  @override
  String get depotSectorConsumerGoods => 'Consumer Goods';

  @override
  String get depotXRayTitle => 'X-Ray';

  @override
  String get depotXRayNote =>
      'Direct stocks plus the top holdings of your ETFs and funds, weighted by position value.';

  @override
  String get depotXRayDirect => 'Held directly';

  @override
  String depotXRayFundShare(String percent) {
    return '$percent of fund';
  }

  @override
  String depotXRaySources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'via $count positions',
      one: 'via 1 position',
    );
    return '$_temp0';
  }

  @override
  String get depotXRayUncovered => 'Other fund holdings';

  @override
  String depotXRayShowAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String get depotXRayShowLess => 'Show less';

  @override
  String get depotFundCostTitle => 'Running costs';

  @override
  String get depotFundCostNav => 'Costs';

  @override
  String get depotFundCostFundRatio => 'Avg. TER funds';

  @override
  String get depotFundCostDepotRatio => 'Avg. TER depot';

  @override
  String get depotFundCostYearly => 'Costs per year';

  @override
  String depotFundCostMissing(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count funds without a TER: $names',
      one: '1 fund without a TER: $names',
    );
    return '$_temp0';
  }

  @override
  String get depotDetailExpenseRatio => 'TER';

  @override
  String depotDetailExpenseRatioValue(String ratio, String cost) {
    return '$ratio · ≈ $cost per year';
  }

  @override
  String get depotOverlapTitle => 'ETF overlap';

  @override
  String get depotOverlapNote =>
      'How much your ETFs and funds hold the same companies. Tap a pair for the shared holdings.';

  @override
  String depotOverlapShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shared holdings',
      one: '1 shared holding',
      zero: 'No shared holdings',
    );
    return '$_temp0';
  }

  @override
  String get depotOverlapLevelLow => 'Low overlap';

  @override
  String get depotOverlapLevelModerate => 'Moderate overlap';

  @override
  String get depotOverlapLevelHigh => 'High overlap';

  @override
  String depotOverlapCoverage(String percent) {
    return 'Top holdings cover $percent of the fund';
  }

  @override
  String get depotOverlapLowerBound =>
      'Only the published top holdings are compared, so the real overlap is usually higher.';

  @override
  String get depotOverlapNone =>
      'These funds share none of their published top holdings.';

  @override
  String get depotOverlapHeldDirectly => 'Also held directly';

  @override
  String get depotAllocationDataTitle => 'Allocation data';

  @override
  String get depotAllocationDataDescription =>
      'Sector, region and ETF holdings are stored on this device. Refresh only fetches new or incomplete positions.';

  @override
  String get depotAllocationDataReload => 'Reload all allocation data';

  @override
  String depotAllocationDataCount(int count, int total) {
    return '$count of $total positions classified';
  }

  @override
  String get depotAllocationDataFetching => 'Fetching allocation data…';

  @override
  String get depotIncomeTitle => 'Dividends & interest (12 months)';

  @override
  String depotIncomeTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String depotIncomeMedian(String amount) {
    return 'Median $amount';
  }

  @override
  String depotIncomeAverage(String amount) {
    return 'Avg. $amount';
  }

  @override
  String depotHoldingsTitle(int count) {
    return 'Holdings ($count)';
  }

  @override
  String get depotHoldingsSearch => 'Search name or ISIN';

  @override
  String get depotHoldingsShowSold => 'Sold';

  @override
  String get depotHoldingsSort => 'Sort';

  @override
  String get depotHoldingsEmpty => 'No holdings match the filter';

  @override
  String depotHoldingShares(String shares) {
    return '$shares shares';
  }

  @override
  String get depotHoldingSold => 'Sold';

  @override
  String get depotHoldingMoveUp => 'Move up';

  @override
  String get depotHoldingMoveDown => 'Move down';

  @override
  String get depotSortValue => 'Value';

  @override
  String get depotSortGain => 'Gain';

  @override
  String get depotSortGainPercent => 'Return %';

  @override
  String get depotSortName => 'Name';

  @override
  String get depotSortCustom => 'Custom';

  @override
  String get depotKindStock => 'Stock';

  @override
  String get depotKindStocks => 'Stocks';

  @override
  String get depotKindPartDividend => 'With dividend';

  @override
  String get depotKindPartNoDividend => 'No dividend';

  @override
  String get depotKindPartDistributing => 'Distributing';

  @override
  String get depotKindPartAccumulating => 'Accumulating';

  @override
  String get depotKindEtf => 'ETF';

  @override
  String get depotKindEtfs => 'ETFs';

  @override
  String get depotKindEtc => 'ETC';

  @override
  String get depotKindEtcs => 'ETCs';

  @override
  String get depotKindFund => 'Fund';

  @override
  String get depotKindFunds => 'Funds';

  @override
  String get depotKindBond => 'Bond';

  @override
  String get depotKindBonds => 'Bonds';

  @override
  String get depotDetailNominal => 'Nominal';

  @override
  String get depotDetailBondPurchasePrice => 'Ø purchase price per 100 nominal';

  @override
  String get depotDetailBondPrice => 'Price per 100 nominal';

  @override
  String get depotDetailCoupon => 'Coupon';

  @override
  String get depotDetailMaturity => 'Maturity';

  @override
  String get depotDetailCoupons => 'Coupons (total)';

  @override
  String get depotDetailIssuer => 'Issuer';

  @override
  String get depotDetailUnderlying => 'Underlying';

  @override
  String get depotDetailSettlement => 'Settlement';

  @override
  String get depotDetailSettlementPhysical => 'Physical';

  @override
  String get depotDetailSettlementCash => 'Cash';

  @override
  String get depotDetailTerm => 'Term';

  @override
  String get depotDetailOpenEnded => 'Open-ended';

  @override
  String get depotDetailSpread => 'Spread';

  @override
  String get depotDetailNextCoupon => 'Next coupon';

  @override
  String depotDetailMaturityCallable(String date) {
    return '$date (callable)';
  }

  @override
  String get depotDetailYieldToMaturity => 'Yield to maturity p.a.';

  @override
  String get depotDetailCurrentYield => 'Current yield';

  @override
  String get depotDetailDuration => 'Modified duration';

  @override
  String get depotDetailBondQuote => 'Price in % (onvista)';

  @override
  String get depotDetailType => 'Type';

  @override
  String get depotDetailIsin => 'ISIN';

  @override
  String get depotDetailSymbol => 'Symbol';

  @override
  String get depotDetailShares => 'Shares';

  @override
  String get depotDetailPurchasePrice => 'Avg. buy price';

  @override
  String get depotDetailCurrentPrice => 'Current price';

  @override
  String get depotDetailQuoteAt => 'Quote from';

  @override
  String get depotDetailPurchaseValue => 'Cost basis';

  @override
  String get depotDetailCurrentValue => 'Current value';

  @override
  String get depotDetailWeight => 'Weight';

  @override
  String depotDetailPeriodGain(String period) {
    return 'Gain ($period)';
  }

  @override
  String depotDetailPeriodReturn(String period) {
    return 'Return ($period)';
  }

  @override
  String get depotDetailUnrealized => 'Unrealized (total)';

  @override
  String get depotDetailRealized => 'Realized (total)';

  @override
  String get depotDetailDividends => 'Dividends (total)';

  @override
  String get depotDetailFirstActivity => 'First activity';

  @override
  String get depotDetailExchange => 'Exchange';

  @override
  String get depotDetailPreviousClose => 'Previous close';

  @override
  String depotDetailStartPrice(String period) {
    return 'Price at start ($period)';
  }

  @override
  String get depotChartLive => 'now';

  @override
  String get depotYearTitle => 'Realized per year';

  @override
  String get depotMoversPercent => 'Return %';

  @override
  String get depotMoversAmount => 'Contribution';

  @override
  String get depotHoldingTotalGain => 'Total gain and income';

  @override
  String get depotHoldingShowSales => 'Show sales';

  @override
  String get depotHoldingAddToWishlist => 'Add to wishlist';

  @override
  String get depotHoldingInWishlist => 'On wishlist';

  @override
  String get depotHoldingOpenDetails => 'Details';

  @override
  String get depotHoldingDetailsOpenFailed => 'Could not open the browser';

  @override
  String get depotDetailsLinkTitle => 'Details links';

  @override
  String depotDetailsLinkDescription(String placeholders) {
    return 'Web page opened from an expanded holding in the overview. Leave empty to hide the button. Placeholders: $placeholders';
  }

  @override
  String get depotDetailsLinkEtf => 'ETF URL';

  @override
  String get depotDetailsLinkEtc => 'ETC URL';

  @override
  String get depotDetailsLinkFund => 'Fund URL';

  @override
  String get depotDetailsLinkStock => 'Stock URL';

  @override
  String get depotDetailsLinkBond => 'Bond URL';

  @override
  String get depotSalesTitle => 'Sales details';

  @override
  String get depotSalesProceeds => 'Net proceeds';

  @override
  String get depotSalesKnownGain => 'Known realized gains';

  @override
  String get depotSalesLargestGains => 'Largest gains · up to 3 sales';

  @override
  String get depotSalesLargestLosses => 'Largest losses · up to 3 sales';

  @override
  String depotSalesMissingGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sales have no reported gain.',
      one: '1 sale has no reported gain.',
    );
    return '$_temp0';
  }

  @override
  String get depotFeesTitle => 'Fee details';

  @override
  String get depotFeesTotal => 'Total fees';

  @override
  String get depotFeesTrades => 'Trades';

  @override
  String depotFeesFree(int count) {
    return '$count free';
  }

  @override
  String get depotFeesAverage => 'Avg. per trade';

  @override
  String get depotFeesRate => 'Fee rate of trade volume';

  @override
  String depotFeesBuys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buys',
      one: '1 buy',
    );
    return '$_temp0';
  }

  @override
  String depotFeesSells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sales',
      one: '1 sale',
    );
    return '$_temp0';
  }

  @override
  String depotFeesOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other bookings',
      one: '1 other booking',
    );
    return '$_temp0';
  }

  @override
  String get depotFeesByBroker => 'By broker';

  @override
  String get depotFeesUnknownBroker => 'Unknown broker';

  @override
  String get depotFeesPriciest => 'Most expensive trades · fee in % of volume';

  @override
  String depotFeesPreviousYear(String total, String change) {
    return 'Previous year: $total ($change)';
  }

  @override
  String get depotDividendHistoryTitle => 'Booked dividends by year';

  @override
  String depotDividendHistoryChange(String value) {
    return 'vs previous year: $value';
  }

  @override
  String depotDividendHistoryShare(String value) {
    return 'share: $value';
  }

  @override
  String depotYearRealized(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sales',
      one: '1 sale',
    );
    return 'Realized gains ($_temp0)';
  }

  @override
  String get depotYearIncomeTotal => 'Total gains and income';

  @override
  String depotYearNetLabel(String label) {
    return '$label (net)';
  }

  @override
  String get depotYearTaxes => 'Taxes paid';

  @override
  String get depotYearFees => 'Fees paid';

  @override
  String get depotYearCostsSeparate => 'Costs overview · do not subtract again';

  @override
  String depotYearUnknownCurrency(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities have an unknown currency',
      one: '1 activity has an unknown currency',
    );
    return '$_temp0 and cannot be included in the totals.';
  }

  @override
  String get depotAssetSecurity => 'Securities';

  @override
  String get depotAssetCrypto => 'Crypto';

  @override
  String get depotAssetCommodity => 'Commodities';

  @override
  String get depotAssetCash => 'Cash';

  @override
  String get depotAssetCustom => 'Other';

  @override
  String get depotAssetInsurance => 'Insurance';

  @override
  String get depotAssetP2p => 'P2P loans';

  @override
  String get depotAssetRealEstate => 'Real estate';

  @override
  String get depotActivitiesSearch => 'Search holding or broker';

  @override
  String get depotActivitiesChooseRange => 'Choose dates';

  @override
  String get depotActivitiesStartDate => 'Choose start date';

  @override
  String get depotActivitiesEndDate => 'Choose end date';

  @override
  String get depotActivitiesClearRange => 'Clear date filter';

  @override
  String depotActivitiesRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get depotActivitiesExport => 'Export filtered CSV';

  @override
  String get depotActivitiesEmpty => 'No activities match the filter';

  @override
  String depotActivitiesCount(int count) {
    return '$count activities';
  }

  @override
  String get depotTabDividends => 'Dividends';

  @override
  String depotDividendSource(String date) {
    return 'Dividend data: Yahoo Finance · $date';
  }

  @override
  String get depotDividendSourceNever => 'Dividend data not loaded yet';

  @override
  String get depotDividendRefresh => 'Reload dividend data';

  @override
  String get depotDividendDataTitle => 'Dividend data';

  @override
  String get depotDividendDataDescription =>
      'Dividend history and upcoming dates from Yahoo Finance are stored on this device. A position is fetched again on its own once its data is a day old; reloading fetches every position.';

  @override
  String get depotDividendDataFetching => 'Fetching dividend data…';

  @override
  String depotDividendFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions could not be loaded',
      one: '1 position could not be loaded',
    );
    return '$_temp0';
  }

  @override
  String get depotDividendLoading => 'Loading dividend data…';

  @override
  String get depotDividendNone =>
      'No dividends yet. Bookings come from Parqet, upcoming dates from Yahoo Finance.';

  @override
  String get depotDividendReceived12m => 'Received (12 mo.)';

  @override
  String depotDividendReceivedYear(String year) {
    return 'Received $year';
  }

  @override
  String get depotDividendExpected12m => 'Expected (12 mo.)';

  @override
  String get depotDividendYield => 'Forward yield';

  @override
  String get depotDividendStatusBooked => 'Booked';

  @override
  String get depotDividendStatusMissing => 'Not booked';

  @override
  String get depotDividendStatusUpcoming => 'Announced';

  @override
  String get depotDividendStatusProjected => 'Projected';

  @override
  String get depotDividendMissingTitle => 'Paid but not booked';

  @override
  String get depotDividendMissingHint =>
      'You held shares on the ex-date and the usual payment date has passed, but Parqet has no booking.';

  @override
  String get depotDividendCalendarTitle => 'Dividend calendar';

  @override
  String get depotDividendPrevYear => 'Previous year';

  @override
  String get depotDividendNextYear => 'Next year';

  @override
  String depotDividendYearTotal(String amount) {
    return 'Year total (net) $amount';
  }

  @override
  String get depotDividendMonthEmpty => 'No dividends this month';

  @override
  String get depotDividendYearsTitle => 'Dividends per year (net)';

  @override
  String get depotFlowTitle => 'Growth per year';

  @override
  String get depotFlowNewMoney => 'New money';

  @override
  String get depotFlowMarket => 'Market gain';

  @override
  String get depotFlowValueChange => 'Value change';

  @override
  String get depotFlowDividends => 'Dividends';

  @override
  String get depotFlowModeAmount => 'Amount';

  @override
  String get depotFlowModeReturn => 'Return %';

  @override
  String get depotTaxTitle => 'Allowance & losses';

  @override
  String depotTaxFree(String free, String allowance) {
    return '$free of $allowance still free';
  }

  @override
  String depotTaxUsedUp(String taxes) {
    return 'Allowance used up · $taxes tax';
  }

  @override
  String depotTaxOffsettable(String amount) {
    return '$amount open losses could offset gains';
  }

  @override
  String get depotTaxIncome => 'Dividends & interest';

  @override
  String get depotTaxStockGains => 'Gains on stocks';

  @override
  String get depotTaxOtherGains => 'Gains on other';

  @override
  String get depotTaxPaid => 'Tax paid';

  @override
  String get depotTaxExempt => 'Partial exemption of funds';

  @override
  String get depotTaxSettingsTitle => 'Taxes';

  @override
  String get depotTaxSettingsDescription =>
      'For the allowance card in Activities. The BMF publishes the base rate of the advance lump sum each January.';

  @override
  String get depotTaxAllowance => 'Saver\'s allowance';

  @override
  String depotTaxBaseRate(String year) {
    return 'Base rate $year';
  }

  @override
  String get depotTaxBaseRateFetch => 'Load from Bundesbank';

  @override
  String depotTaxBaseRateFetched(String date, String rate) {
    return '$date: $rate';
  }

  @override
  String get depotTaxBaseRateApply => 'Apply';

  @override
  String get depotTaxBaseRateFetchFailed => 'Bundesbank not reachable';

  @override
  String depotTaxBaseRateNone(String year) {
    return 'No data for $year yet';
  }

  @override
  String depotTaxAdvanceLumpSummary(String amount, String tax) {
    return '≈ $amount advance lump sum in January · ≈ $tax tax';
  }

  @override
  String depotTaxAdvanceLumpTitle(String year) {
    return 'Advance lump sum January $year';
  }

  @override
  String get depotTaxLosers => 'In the red';

  @override
  String depotFlowYearSummary(
    String year,
    String newMoney,
    String market,
    String dividends,
  ) {
    return '$year: $newMoney new money · $market market gain · $dividends dividends';
  }

  @override
  String depotFlowTotalSummary(
    String capital,
    String market,
    String dividends,
  ) {
    return 'In total: $capital net invested ·$market market gain · $dividends dividends';
  }

  @override
  String get depotNavMovers => 'Movers';

  @override
  String get depotNavGrowth => 'Growth';

  @override
  String get depotNavPlans => 'Plans';

  @override
  String get depotPlansTitle => 'Savings plans';

  @override
  String depotPlansSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plans',
      one: '1 plan',
    );
    return '$_temp0 · $amount per month';
  }

  @override
  String depotPlansNext(String date, int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plans',
      one: '1 plan',
    );
    return 'Next run around $date · $_temp0, $amount';
  }

  @override
  String depotPlansOverdue(String names) {
    return 'Run missing: $names';
  }

  @override
  String depotPlansMissedMonth(String month) {
    return 'No run in $month';
  }

  @override
  String get depotPlansInvested => 'Invested through plans';

  @override
  String get depotPlansOneOff => 'One-off buys';

  @override
  String get depotPlansPerYear => 'Plans per year';

  @override
  String depotPlansAroundDay(int day) {
    return 'Around day $day';
  }

  @override
  String depotPlansRun(String amount, String since, int runs) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs runs',
      one: '1 run',
    );
    return '$amount · since $since · $_temp0';
  }

  @override
  String depotPlansFirstPlan(String date) {
    return 'first plan $date';
  }

  @override
  String get depotPlansHint =>
      'Detected from equal buys in consecutive months, not confirmed by the broker. Invested amounts include ended plans. Tap a plan for its buys.';

  @override
  String get depotHoldingSavingsPlan => 'Savings plan';

  @override
  String depotHoldingSavingsPlanValue(String amount, int day) {
    return '$amount per month, around day $day';
  }

  @override
  String get depotNavHighsLows => 'Highs & lows';

  @override
  String get depotHighsLowsTitle => 'Highs and lows';

  @override
  String get depotDrawdownModeDrops => 'Drops';

  @override
  String get depotDrawdownModeRises => 'Rises';

  @override
  String depotRiseStrongest(String percent, String date, String duration) {
    return 'Strongest rise: $percent from $date, $duration';
  }

  @override
  String get depotRiseCurrent => 'Current rise';

  @override
  String depotRiseCurrentValue(String percent, String date) {
    return '$percent since $date';
  }

  @override
  String depotRiseCount(String percent) {
    return 'Rises of $percent or more';
  }

  @override
  String get depotRiseAverage => 'Average duration';

  @override
  String depotRiseUntil(String date) {
    return 'until $date';
  }

  @override
  String get depotRiseOngoing => 'ongoing';

  @override
  String depotRiseHint(String percent) {
    return 'From the low of a listed drop to the high where the next one starts. The return is worked out from the Max chart with deposits and withdrawals left out; the amount is the value change minus new money. Rises of $percent or more are listed, strongest first.';
  }

  @override
  String get depotDrawdownAtHigh => 'At an all-time high';

  @override
  String depotDrawdownBelowHigh(String percent, String date, String duration) {
    return '$percent below the high of $date · $duration';
  }

  @override
  String depotDrawdownDeepest(String percent, String year, String duration) {
    return 'Deepest: $percent in $year, back after $duration';
  }

  @override
  String depotDrawdownDeepestOpen(String percent, String date) {
    return 'Deepest: $percent since $date, not back yet';
  }

  @override
  String get depotDrawdownCurrent => 'Current';

  @override
  String depotDrawdownCount(String percent) {
    return 'Drops of $percent or more';
  }

  @override
  String get depotDrawdownAverageRecovery => 'Average time to recover';

  @override
  String depotDrawdownLow(String date) {
    return 'low $date';
  }

  @override
  String depotDrawdownBack(String date) {
    return 'back $date';
  }

  @override
  String get depotDrawdownStillBelow => 'still below';

  @override
  String depotDrawdownDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String depotDrawdownMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String depotDrawdownHint(String percent) {
    return 'Parqet\'s drawdown over the whole history, with deposits and withdrawals left out. Drops of $percent or more are listed, deepest first. Older chart points are weekly, so dates can be a few days off.';
  }

  @override
  String get depotNavRisk => 'Risk';

  @override
  String get depotNavHoldings => 'Holdings';

  @override
  String get depotDividendExpectedLegend => 'Expected';

  @override
  String get depotDividendPositionsTitle => 'Dividends per position';

  @override
  String get depotDividendNavMissing => 'Not booked';

  @override
  String get depotDividendNavCalendar => 'Calendar';

  @override
  String get depotDividendNavYears => 'Per year';

  @override
  String get depotDividendNavIncome => 'Income';

  @override
  String get depotDividendNavPositions => 'Per position';

  @override
  String get depotDividendNavChanges => 'Changes';

  @override
  String get depotReportOverview => 'Overview';

  @override
  String get depotYearReviewPdf => 'Year in review (PDF)';

  @override
  String depotYearReviewTitle(String year) {
    return 'Year in review $year';
  }

  @override
  String depotYearReviewUntil(String date) {
    return 'as of $date';
  }

  @override
  String get depotYearReviewStart => 'Value at start';

  @override
  String get depotYearReviewEnd => 'Value at end';

  @override
  String get depotYearReviewReturn => 'Return (time-weighted)';

  @override
  String get depotYearReviewMonths => 'Monthly returns';

  @override
  String depotYearReviewDeepest(String depth, String peak, String low) {
    return 'Deepest fall: $depth ($peak – $low)';
  }

  @override
  String get depotYearReviewBest => 'Best holdings';

  @override
  String get depotYearReviewWorst => 'Weakest holdings';

  @override
  String get depotYearReviewActivity => 'Buys & sales';

  @override
  String depotYearReviewBuys(int count) {
    return '$count buys';
  }

  @override
  String depotYearReviewSells(int count) {
    return '$count sales';
  }

  @override
  String depotYearReviewPayments(int count) {
    return '$count payments, net';
  }

  @override
  String get depotYearReviewTaxes => 'Taxes & fees';

  @override
  String get depotYearReviewFees => 'Fees';

  @override
  String get depotYearReviewUsedUp => 'used up';

  @override
  String get depotYearReviewDisclaimer =>
      'Values from Parqet as of the last sync, in portfolio currency. The return is time-weighted from the stored chart, with dividends paid out counted as return. Holding returns, allowance and dividend changes are only shown for the running year. No investment or tax advice.';

  @override
  String depotDividendChangesTitle(String year) {
    return 'Dividend changes $year';
  }

  @override
  String depotDividendChangesSummary(int raised, int cut) {
    return '$raised raised · $cut cut';
  }

  @override
  String depotDividendNext(String date) {
    return 'next $date';
  }

  @override
  String depotDividendLastPerShare(String amount) {
    return 'last $amount/share';
  }

  @override
  String depotDividendYieldShort(String value) {
    return 'yield $value';
  }

  @override
  String depotDividendPerYear(String amount) {
    return '$amount/yr';
  }

  @override
  String depotDividendReceivedShort(String amount) {
    return '$amount received';
  }

  @override
  String depotDividendGross(String amount) {
    return 'gross $amount';
  }

  @override
  String depotDividendExDate(String date) {
    return 'ex $date';
  }

  @override
  String get depotDividendFreqMonthly => 'monthly';

  @override
  String get depotDividendFreqQuarterly => 'quarterly';

  @override
  String get depotDividendFreqSemiannual => 'semi-annual';

  @override
  String get depotDividendFreqAnnual => 'annual';

  @override
  String get depotDividendFreqIrregular => 'irregular';

  @override
  String get depotDividendDetailStatus => 'Status';

  @override
  String get depotDividendDetailBookedOn => 'Booked on';

  @override
  String get depotDividendDetailPayDate => 'Payment date';

  @override
  String get depotDividendDetailExDate => 'Ex-date';

  @override
  String get depotDividendDetailPerShare => 'Per share';

  @override
  String get depotDividendDetailGross => 'Gross';

  @override
  String get depotDividendDetailDeductions => 'Taxes & fees';

  @override
  String get depotDividendDetailNet => 'Net';

  @override
  String depotDividendNoteMissing(String exDate, String shares) {
    return 'On the ex-date $exDate you held $shares shares, but Parqet has no dividend booking for this position from 5 days before to 75 days after it.';
  }

  @override
  String get depotDividendNoteUpcoming =>
      'Ex-date from Yahoo Finance; the payment date is estimated from your broker\'s usual delay.';

  @override
  String get depotDividendNoteProjected =>
      'Extrapolated from the payment rhythm; date and amount are estimates.';

  @override
  String get depotDividendNoteEstimatedAmount =>
      'Amount per share taken from an earlier payment.';

  @override
  String get depotDividendNoteNet =>
      'Gross converted at today\'s exchange rate, net after your past tax ratio.';

  @override
  String depotDividendListSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments',
      one: '1 payment',
    );
    return '$_temp0 · net $amount';
  }

  @override
  String get depotDividendListEmpty => 'No payments';

  @override
  String get depotUploadAction => 'Send to Parqet';

  @override
  String get depotUploadTitle => 'Send to Parqet';

  @override
  String get depotUploadPortfolio => 'Portfolio';

  @override
  String depotUploadSinglePortfolio(String name) {
    return 'Portfolio: $name';
  }

  @override
  String depotUploadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities will be created',
      one: '1 activity will be created',
      zero: 'Nothing new to send',
    );
    return '$_temp0';
  }

  @override
  String depotUploadExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count are already in Parqet and will be skipped',
      one: '1 is already in Parqet and will be skipped',
    );
    return '$_temp0';
  }

  @override
  String get depotUploadHint =>
      'Each activity carries an ID derived from the document, so sending the same PDF twice does not create a duplicate.';

  @override
  String get depotUploadConfirm => 'Send';

  @override
  String depotUploadDone(int uploaded, int existing, int rejected) {
    return 'Sent: $uploaded · already in Parqet: $existing · rejected: $rejected';
  }

  @override
  String get depotUploadNeedsWriteTitle => 'Write access needed';

  @override
  String get depotUploadNeedsWrite =>
      'The current Parqet login can only read. Allow write access for the integration in the Parqet developer console, then reconnect in the settings.';

  @override
  String get depotUploadNotConnected =>
      'Connect to Parqet with write access in the settings first.';

  @override
  String get depotUploadNoPortfolio => 'No Parqet portfolio found. Sync first.';

  @override
  String get depotUploadStatusSent => 'Sent to Parqet';

  @override
  String get depotUploadStatusExisting => 'Already in Parqet';

  @override
  String get depotUploadStatusRejected => 'Rejected by Parqet';

  @override
  String depotTxNet(String amount) {
    return 'net $amount';
  }

  @override
  String get depotTxBuy => 'Buy';

  @override
  String get depotTxSell => 'Sell';

  @override
  String get depotTxDividend => 'Dividend';

  @override
  String get depotTxInterest => 'Interest';

  @override
  String get depotTxTransferIn => 'Transfer in';

  @override
  String get depotTxTransferOut => 'Transfer out';

  @override
  String get depotTxFeesTaxes => 'Fees & taxes';

  @override
  String get depotTxDeposit => 'Deposit';

  @override
  String get depotTxWithdrawal => 'Withdrawal';

  @override
  String get depotErrorNotConnected => 'Not connected to Parqet';

  @override
  String get depotErrorUnauthorized =>
      'The Parqet login expired, please reconnect';

  @override
  String get depotErrorDenied => 'Access was not granted in Parqet';

  @override
  String get depotErrorScopeNotAllowed =>
      'The Parqet integration does not allow write access. Enable it in the developer console and connect again.';

  @override
  String depotErrorPortBusy(int port) {
    return 'Port $port is in use. Close other apps using it and try again.';
  }

  @override
  String get depotErrorTimeout => 'The browser login timed out';

  @override
  String get depotErrorNetwork => 'Parqet is not reachable';

  @override
  String get depotErrorRateLimited => 'Too many requests, try again later';

  @override
  String get depotErrorServer => 'Parqet reported an error';

  @override
  String get depotErrorInvalidResponse => 'Unexpected answer from Parqet';

  @override
  String get depotErrorLocalStorage =>
      'The local database could not be accessed';

  @override
  String get depotErrorDetails => 'Details';

  @override
  String get depotErrorDetailsTitle => 'Error details';

  @override
  String get depotErrorDetailsEmpty => 'No further details';

  @override
  String get depotErrorDetailsCopied => 'Error details copied';

  @override
  String depotErrorRetryAfter(int seconds) {
    return 'Parqet asks to wait $seconds seconds before retrying';
  }

  @override
  String get depotImportTypeLabel => 'PDF statements';

  @override
  String get depotImportOpenTitle => 'Add depot PDFs';

  @override
  String get depotImportDropSubtitle =>
      'Drop DKB, ING, Postbank or Trade Republic buy, sell, dividend and coupon statements here';

  @override
  String get depotImportAdd => 'Add PDFs';

  @override
  String get depotImportClear => 'Clear';

  @override
  String get depotImportExport => 'Export CSV';

  @override
  String depotImportReading(int current, int total) {
    return 'Reading $current/$total';
  }

  @override
  String depotImportActivityCount(int count) {
    return '$count activities ready';
  }

  @override
  String depotImportIssueCount(int count) {
    return '$count need attention';
  }

  @override
  String get depotImportNothingToExport =>
      'Select at least one complete activity';

  @override
  String get depotImportExported => 'Parqet CSV saved';

  @override
  String get depotImportRawTextTitle => 'Extracted text';

  @override
  String get depotImportRawTextEmpty =>
      'No text could be extracted from this PDF';

  @override
  String get depotImportRawTextTooltip => 'Show extracted text';

  @override
  String get depotImportEditTitle => 'Edit activity';

  @override
  String get depotImportEditTooltip => 'Edit';

  @override
  String get depotImportRemoveTooltip => 'Remove';

  @override
  String get depotImportNoData => 'Nothing could be parsed from this file';

  @override
  String get depotImportTypeBuy => 'Buy';

  @override
  String get depotImportTypeSell => 'Sell';

  @override
  String get depotImportTypeDividend => 'Dividend';

  @override
  String get depotImportFieldType => 'Type';

  @override
  String get depotImportFieldDate => 'Date';

  @override
  String get depotImportFieldIsin => 'ISIN';

  @override
  String get depotImportFieldName => 'Security';

  @override
  String get depotImportFieldShares => 'Shares';

  @override
  String get depotImportFieldPrice => 'Price (EUR)';

  @override
  String get depotImportFieldAmount => 'Amount (EUR)';

  @override
  String get depotImportFieldTax => 'Tax (EUR)';

  @override
  String get depotImportFieldFee => 'Fee (EUR)';

  @override
  String depotImportFxNote(String currency, String rate) {
    return 'Converted from $currency at $rate per EUR';
  }

  @override
  String get depotImportBankUnknown => 'Unknown bank';

  @override
  String get depotImportIssueNoText => 'No readable text (scanned PDF?)';

  @override
  String get depotImportIssueUnknownType => 'Activity type unclear';

  @override
  String get depotImportIssueMissingIsin => 'ISIN missing';

  @override
  String get depotImportIssueMissingDate => 'Date missing';

  @override
  String get depotImportIssueMissingShares => 'Share count missing';

  @override
  String get depotImportIssueMissingPrice => 'Price missing';

  @override
  String get depotImportIssueMissingAmount => 'Total amount missing';

  @override
  String get depotImportIssueMissingFxRate =>
      'No exchange rate found for a foreign currency';

  @override
  String get depotImportIssueAmountMismatch =>
      'Total does not match price x shares +/- costs';

  @override
  String get depotImportIssueTotalMismatch =>
      'Booked total does not match gross less costs';

  @override
  String get depotImportIssueDuplicate => 'Possible duplicate import';

  @override
  String get depotImportIssueInvalidIsin => 'ISIN checksum invalid';

  @override
  String get depotImportExportIssuesTitle => 'Export with warnings?';

  @override
  String depotImportExportIssuesBody(int count) {
    return '$count of the selected activities have warnings (e.g. total does not match price x shares). The CSV will still be written.';
  }

  @override
  String get depotImportExportAnyway => 'Export anyway';

  @override
  String get depotImportInvalidNumber => 'Enter a number';

  @override
  String get depotImportInvalidDate => 'Use DD.MM.YYYY';

  @override
  String get toolNamePaperless => 'Paperless';

  @override
  String get toolDescPaperless =>
      'Browse, search and upload documents on your Paperless server';

  @override
  String get paperlessTabDocuments => 'Documents';

  @override
  String get paperlessTabUpload => 'Upload';

  @override
  String get paperlessTabStats => 'Stats';

  @override
  String get paperlessNotConfiguredTitle => 'Connect your Paperless server';

  @override
  String get paperlessNotConfiguredBody =>
      'Enter the server address and an API token, or sign in once with your username and password. The token is stored securely on this device.';

  @override
  String get paperlessConnect => 'Connect';

  @override
  String get paperlessSettingsTitle => 'Paperless settings';

  @override
  String get paperlessConnected => 'Connected';

  @override
  String paperlessSignedInAs(String username) {
    return 'Signed in as $username';
  }

  @override
  String get paperlessTestConnection => 'Test connection';

  @override
  String get paperlessDisconnect => 'Disconnect';

  @override
  String get paperlessDisconnectConfirm =>
      'Remove the stored API token from this device? The server address is kept.';

  @override
  String get paperlessServerSection => 'Server';

  @override
  String get paperlessServerSectionHint =>
      'The address you open Paperless with in the browser.';

  @override
  String get paperlessServerUrl => 'Server address';

  @override
  String get paperlessAuthSection => 'Authentication';

  @override
  String get paperlessAuthToken => 'API token';

  @override
  String get paperlessAuthPassword => 'Password';

  @override
  String get paperlessApiToken => 'API token';

  @override
  String get paperlessTokenHint =>
      'Find it in Paperless under your profile, or in the Django admin under Auth Token.';

  @override
  String get paperlessTokenKeepHint => 'Leave empty to keep the stored token.';

  @override
  String get paperlessUsername => 'Username';

  @override
  String get paperlessPassword => 'Password';

  @override
  String get paperlessPasswordHint =>
      'Used once to request an API token. The password is not stored.';

  @override
  String get paperlessSignIn => 'Sign in';

  @override
  String get paperlessInvalidUrl =>
      'Enter a full address starting with http:// or https://';

  @override
  String get paperlessCredentialsRequired => 'Enter username and password';

  @override
  String get paperlessTokenRequired => 'Enter an API token';

  @override
  String paperlessConnectionOk(int count) {
    return 'Connected · $count documents';
  }

  @override
  String paperlessConnectionOkVersion(int count, String version) {
    return 'Connected · $count documents · version $version';
  }

  @override
  String paperlessConnectionFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String paperlessSavedButUnreachable(String error) {
    return 'Saved, but the server could not be reached: $error';
  }

  @override
  String paperlessErrorNetwork(String detail) {
    return 'Server not reachable ($detail)';
  }

  @override
  String get paperlessErrorUnauthorized =>
      'The API token was rejected. Check it in the settings.';

  @override
  String get paperlessErrorInvalidCredentials => 'Wrong username or password';

  @override
  String get paperlessErrorNotFound =>
      'Not found on the server. Check the server address.';

  @override
  String paperlessErrorRejected(String detail) {
    return 'Paperless rejected the file: $detail';
  }

  @override
  String get paperlessErrorRejectedNoDetail =>
      'Paperless rejected the file without giving a reason.';

  @override
  String paperlessErrorDuplicate(String detail) {
    return 'Duplicate: $detail';
  }

  @override
  String paperlessErrorDuplicateWithId(int id, String detail) {
    return 'Duplicate of document #$id: $detail';
  }

  @override
  String paperlessErrorDuplicateNoDetail(int id) {
    return 'Duplicate of document #$id: already in Paperless.';
  }

  @override
  String paperlessErrorServer(String detail) {
    return 'Server error ($detail)';
  }

  @override
  String get paperlessErrorInvalidResponse =>
      'The server did not answer like Paperless. Is the address right, or is a login proxy in between?';

  @override
  String get paperlessSearchHint => 'Search title and content';

  @override
  String get paperlessSort => 'Sort';

  @override
  String get paperlessSortAddedNewest => 'Added, newest first';

  @override
  String get paperlessSortAddedOldest => 'Added, oldest first';

  @override
  String get paperlessSortCreatedNewest => 'Document date, newest first';

  @override
  String get paperlessSortCreatedOldest => 'Document date, oldest first';

  @override
  String get paperlessSortModifiedNewest => 'Modified, newest first';

  @override
  String get paperlessSortTitle => 'Title A–Z';

  @override
  String get paperlessFilters => 'Filters';

  @override
  String get paperlessAny => 'Any';

  @override
  String get paperlessAutomatic => 'Automatic';

  @override
  String get paperlessInboxOnly => 'Inbox only';

  @override
  String get paperlessTags => 'Tags';

  @override
  String get paperlessNoTags => 'No tags';

  @override
  String get paperlessFilterTags => 'Filter tags';

  @override
  String get paperlessNoMatchingTags => 'No matching tags';

  @override
  String get paperlessCorrespondent => 'Correspondent';

  @override
  String get paperlessDocumentType => 'Document type';

  @override
  String paperlessDocumentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
    );
    return '$_temp0';
  }

  @override
  String get paperlessNoDocuments => 'No documents found';

  @override
  String get paperlessCreated => 'Document date';

  @override
  String get paperlessAdded => 'Added';

  @override
  String get paperlessArchiveNumber => 'Archive serial number';

  @override
  String get paperlessOriginalFile => 'Original file';

  @override
  String get paperlessOpenInBrowser => 'Browser';

  @override
  String paperlessDownloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get paperlessUploadTypeLabel => 'Documents';

  @override
  String get paperlessUploadDropTitle => 'Upload to Paperless';

  @override
  String get paperlessUploadDropSubtitle =>
      'PDFs and images. Share from other tools to land here.';

  @override
  String get paperlessUploadTitle => 'Title';

  @override
  String get paperlessEditUpload => 'Edit details';

  @override
  String get paperlessAnalysisFailed => 'Could not read the document';

  @override
  String get paperlessAnalysisEmpty => 'No suggestions found';

  @override
  String get paperlessAnalyzing => 'Reading document…';

  @override
  String get paperlessAnalyze => 'Suggest details';

  @override
  String get paperlessUploadClearFinished => 'Clear finished';

  @override
  String get paperlessUploadNeedsConnection => 'Connect a server to upload';

  @override
  String get paperlessUploading => 'Uploading…';

  @override
  String paperlessUploadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upload $count files',
      one: 'Upload 1 file',
    );
    return '$_temp0';
  }

  @override
  String get paperlessUploadOptionsTitle => 'Apply to all uploads';

  @override
  String get paperlessUploadOptionsHint =>
      'Leave on Automatic to let Paperless match them itself.';

  @override
  String get paperlessUploadStatusPending => 'Ready to upload';

  @override
  String paperlessUploadStatusUploading(int percent) {
    return 'Uploading $percent%';
  }

  @override
  String get paperlessUploadStatusProcessing => 'Paperless is processing it…';

  @override
  String get paperlessUploadStatusQueued =>
      'Sent · Paperless will consume it shortly';

  @override
  String get paperlessUploadStatusDone => 'Added to Paperless';

  @override
  String get paperlessStatDocuments => 'Documents';

  @override
  String get paperlessStatInbox => 'In inbox';

  @override
  String get paperlessStatCorrespondents => 'Correspondents';

  @override
  String get paperlessStatDocumentTypes => 'Document types';

  @override
  String get paperlessStatTags => 'Tags';

  @override
  String get paperlessStatCharacters => 'Characters';

  @override
  String get paperlessStatFileTypes => 'File types';

  @override
  String get paperlessStatTopCorrespondents => 'Top correspondents';

  @override
  String get paperlessStatTopDocumentTypes => 'Top document types';

  @override
  String get paperlessStatTopTags => 'Top tags';

  @override
  String get toolNameWifiHeatmap => 'WiFi Signal Heatmap';

  @override
  String get toolDescWifiHeatmap => 'Map Wi-Fi signal strength across a space';

  @override
  String get toolNameTotpAuth => 'TOTP Authenticator';

  @override
  String get toolDescTotpAuth => 'Two-factor authentication codes';

  @override
  String get totpSearchHint => 'Search accounts';

  @override
  String totpNoResults(String query) {
    return 'No accounts match “$query”';
  }

  @override
  String get totpEmptyTitle => 'No accounts yet';

  @override
  String get totpEmptyDescription =>
      'Scan a setup QR code, paste a setup link, or import a backup from 2FAS, Aegis, andOTP and other authenticator apps.';

  @override
  String get totpAddAccount => 'Add account';

  @override
  String get totpScanQr => 'Scan QR code';

  @override
  String get totpScanQrHint => 'Point the camera at the setup code';

  @override
  String get totpEnterManually => 'Enter manually';

  @override
  String get totpEnterManuallyHint => 'Paste a setup link or type the secret';

  @override
  String get totpImportAccounts => 'Import accounts';

  @override
  String get totpBackupFileType => 'Authenticator backups';

  @override
  String get totpImageFileType => 'Images';

  @override
  String get totpImportShortHint => 'Restore from another authenticator';

  @override
  String get totpMoreActions => 'More actions';

  @override
  String get totpAccountActions => 'Account actions';

  @override
  String get totpUnnamedAccount => 'Unnamed account';

  @override
  String get totpCopyCode => 'Copy code';

  @override
  String totpCodeCopied(String title) {
    return 'Code for $title copied';
  }

  @override
  String get totpCopyUri => 'Copy setup link';

  @override
  String get totpUriCopied => 'Setup link copied';

  @override
  String get totpDeleteAccount => 'Delete account';

  @override
  String get totpDeleteTitle => 'Delete account?';

  @override
  String totpDeleteMessage(String title) {
    return '“$title” will be removed from this device. You can still restore it from a backup.';
  }

  @override
  String totpAccountAdded(String title) {
    return '$title added';
  }

  @override
  String get totpEditAccount => 'Edit account';

  @override
  String get totpFieldUri => 'Setup link (optional)';

  @override
  String get totpUriHelper =>
      'Paste an otpauth:// link to fill the fields automatically.';

  @override
  String get totpPaste => 'Paste';

  @override
  String get totpFieldIssuer => 'Service / issuer';

  @override
  String get totpFieldAccount => 'Account name';

  @override
  String get totpFieldSecret => 'Secret key (Base32)';

  @override
  String get totpShowSecret => 'Show secret';

  @override
  String get totpPreview => 'Preview';

  @override
  String get totpAdvancedOptions => 'Advanced options';

  @override
  String get totpTypeTotp => 'Time based';

  @override
  String get totpTypeHotp => 'Counter based';

  @override
  String get totpAlgorithm => 'Algorithm';

  @override
  String get totpDigits => 'Digits';

  @override
  String get totpPeriod => 'Period (s)';

  @override
  String get totpCounter => 'Counter';

  @override
  String get totpInvalidSecret => 'Enter a valid Base32 secret.';

  @override
  String get totpMissingFields => 'Enter a service or account name.';

  @override
  String get totpInvalidPeriod =>
      'The period must be between 1 and 3600 seconds.';

  @override
  String get totpInvalidCounter => 'The counter must be zero or greater.';

  @override
  String get totpScanTitle => 'Scan QR code';

  @override
  String get totpScanHint =>
      'Point the camera at the authenticator setup code.';

  @override
  String get totpScanImageHint => 'Open an image that contains the setup code.';

  @override
  String get totpChooseImage => 'Choose image';

  @override
  String get totpNoQrFound => 'No QR code found in that image.';

  @override
  String get totpNotOtpQr => 'That QR code is not an authenticator setup code.';

  @override
  String get totpImportTitle => 'Import accounts';

  @override
  String get totpImportHint =>
      'Choose a backup file from another authenticator app. Secrets are imported straight into this device.';

  @override
  String get totpChooseFile => 'Choose backup file';

  @override
  String get totpChooseAnotherFile => 'Choose a different file';

  @override
  String totpImportDetected(int count, String format) {
    return '$count accounts found ($format)';
  }

  @override
  String get totpImportPassword => 'Backup password';

  @override
  String get totpImportPasswordHint =>
      'This backup is encrypted with a password.';

  @override
  String get totpImportFormats =>
      'Supported: 2FAS, Aegis (unencrypted), andOTP, FreeOTP, Bitwarden, Google Authenticator migration, otpauth links, and ToolLab backups.';

  @override
  String get totpImportErrorPasswordRequired =>
      'This backup is encrypted. Enter its password.';

  @override
  String get totpImportErrorWrongPassword =>
      'Could not decrypt the backup with this password.';

  @override
  String totpImportErrorEncrypted(String format) {
    return 'Encrypted $format backups are not supported. Export an unencrypted backup instead.';
  }

  @override
  String get totpImportErrorEmpty => 'No accounts were found in this file.';

  @override
  String get totpImportErrorInvalid => 'This file could not be read.';

  @override
  String get totpImportErrorUnsupported =>
      'This backup format is not supported.';

  @override
  String totpImportSummary(int added, int skipped) {
    return '$added accounts imported, $skipped duplicates skipped';
  }

  @override
  String get totpImportNothing => 'No new accounts were imported.';

  @override
  String get totpExportBackup => 'Export backup';

  @override
  String get totpExportTitle => 'Export accounts';

  @override
  String totpExportAccountCount(int count) {
    return '$count accounts will be exported';
  }

  @override
  String get totpExportEncrypted => 'Encrypted backup';

  @override
  String get totpExportEncryptedDesc =>
      'Password-protected .totpbackup file. Recommended.';

  @override
  String get totpExportPlain => 'Plain JSON backup';

  @override
  String get totpExportPlainDesc =>
      'Readable file with all secrets in plain text.';

  @override
  String get totpExportPlainWarning =>
      'Anyone with this file can generate your codes. Store it somewhere safe.';

  @override
  String get totpExportLinks => 'Setup links';

  @override
  String get totpExportLinksDesc =>
      'Text file with one otpauth:// link per account.';

  @override
  String get totpExportPassword => 'Password';

  @override
  String get totpExportPasswordConfirm => 'Confirm password';

  @override
  String get totpExportAction => 'Export';

  @override
  String get totpPasswordTooShort => 'Use at least 8 characters.';

  @override
  String get totpPasswordMismatch => 'Passwords do not match.';

  @override
  String totpExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get totpBackupSaved => 'Backup exported';

  @override
  String get totpShowPassword => 'Show password';

  @override
  String get totpHidePassword => 'Hide password';

  @override
  String get toolLockTitle => 'Tool security';

  @override
  String get toolLockSetup => 'Set your encryption password';

  @override
  String get toolLockSetupDescription =>
      'Use the same password as sync on every device. If you forget it, encrypted data cannot be recovered without a backup.';

  @override
  String get toolLockUnlock => 'Unlock tool';

  @override
  String get toolLockPassword => 'Encryption password';

  @override
  String get toolLockConfirmPassword => 'Confirm password';

  @override
  String get toolLockShowPassword => 'Show password';

  @override
  String get toolLockHidePassword => 'Hide password';

  @override
  String get toolLockPasswordTooShort => 'Use at least 8 characters.';

  @override
  String get toolLockPasswordMismatch => 'Passwords do not match.';

  @override
  String get toolLockWrongPassword => 'Incorrect password.';

  @override
  String get toolLockCreate => 'Protect data';

  @override
  String get toolLockUnlockAction => 'Unlock';

  @override
  String get toolLockBiometric =>
      'Unlock with fingerprint or device credential';

  @override
  String get toolLockReset => 'Reset local data';

  @override
  String get toolLockResetTitle => 'Reset local data?';

  @override
  String get toolLockResetDescription =>
      'This permanently deletes this tool\'s local data and its encryption key. Backend data is not deleted and still requires its original password.';

  @override
  String get toolLockResetConfirm => 'Delete local data';

  @override
  String get toolLockSettings => 'Security settings';

  @override
  String get toolLockAutomatic => 'Open without unlocking';

  @override
  String get toolLockAutomaticDescription =>
      'Keep the password in device secure storage. Local data remains encrypted.';

  @override
  String get toolLockBiometricSetting =>
      'Allow fingerprint or device credential';

  @override
  String get toolLockBiometricTimeout => 'Ask for authentication again';

  @override
  String get toolLockBiometricEveryTime => 'Every time';

  @override
  String toolLockBiometricMinutes(int minutes) {
    return 'After $minutes min';
  }

  @override
  String get toolLockBiometricTimeoutDescription =>
      'Measured from the last successful device authentication. Authentication is required again when the app process ends.';

  @override
  String get toolLockBiometricAutomaticWarning =>
      'Open without unlocking bypasses device authentication.';

  @override
  String get totpChangePassword => 'Change password';

  @override
  String get totpCurrentPassword => 'Current password';

  @override
  String get totpNewPassword => 'New password';

  @override
  String get totpConfirmNewPassword => 'Confirm new password';

  @override
  String get totpChangePasswordDescription =>
      'Update ToolLab on all devices and close the authenticator on the others until the change completes. If interrupted, unlock this device with the old password and resume here; do not reset it. Automatic and biometric unlock must be enabled again afterwards. Existing exports keep their original password.';

  @override
  String get totpAdoptPasswordTitle => 'Update sync password';

  @override
  String get totpAdoptPasswordDescription =>
      'The backend password differs from this device. Enter the new password to verify the backend and update this device. Local accounts are kept. Automatic and biometric unlock must be enabled again afterwards.';

  @override
  String get totpRotationPending => 'Password change incomplete';

  @override
  String get totpRotationPendingDescription =>
      'Keep other devices closed. Sync stays paused until you resume the password change on this device.';

  @override
  String get totpRotationResume => 'Resume password change';

  @override
  String get totpPasswordChanged => 'Password updated';

  @override
  String get totpPasswordWrongCurrent => 'Current password is incorrect';

  @override
  String get totpPasswordSame => 'Choose a different password';

  @override
  String toolLockError(String error) {
    return 'Security operation failed: $error';
  }

  @override
  String get toolLockBackupNeedsSetup =>
      'Open the authenticator and complete encryption before exporting the database.';

  @override
  String get toolLockCleanupPending =>
      'Database cleanup is waiting for another process. Close other ToolLab windows and try again.';

  @override
  String get totpSyncPasswordMismatch =>
      'The authenticator sync password does not match the backend data. Use the same password on every device.';

  @override
  String get totpSyncUnsupportedFormat =>
      'The backend contains unsupported older authenticator sync data. It must be removed before syncing the new format.';

  @override
  String get totpSyncNow => 'Sync now';

  @override
  String get totpSyncNotConfigured => 'Sync is not set up in Settings';

  @override
  String totpSyncFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String totpSyncFinished(int pulled, int pushed, int deleted) {
    return 'Sync finished. Pulled: $pulled, Pushed: $pushed, Deleted: $deleted.';
  }

  @override
  String get totpHotpNext => 'Next code';

  @override
  String get emfMapScanner => 'Scanner';

  @override
  String get emfMapAnomaly => 'Anomaly Map';

  @override
  String get emfMapRoom => 'Room';

  @override
  String get emfMapWall => 'Wall';

  @override
  String get emfMapStartScanning =>
      'Start scanning to sample the magnetic field.';

  @override
  String emfMapSamples(int count) {
    return 'Samples: $count';
  }

  @override
  String get emfMapClear => 'Clear';

  @override
  String get toolNameSudoku => 'Sudoku';

  @override
  String get toolDescSudoku =>
      'Classic 9x9 Sudoku with endless puzzles and difficulty levels';

  @override
  String get sudokuNewGame => 'New game';

  @override
  String get sudokuDifficultyEasy => 'Easy';

  @override
  String get sudokuDifficultyMedium => 'Medium';

  @override
  String get sudokuDifficultyHard => 'Hard';

  @override
  String get sudokuDifficultyExpert => 'Expert';

  @override
  String get sudokuNotesOn => 'Notes on';

  @override
  String get sudokuNotesOff => 'Notes off';

  @override
  String get sudokuHint => 'Hint';

  @override
  String get sudokuErase => 'Erase';

  @override
  String get sudokuUndo => 'Undo';

  @override
  String get sudokuPause => 'Pause';

  @override
  String get sudokuResume => 'Resume';

  @override
  String get sudokuCompleted => 'Puzzle complete!';

  @override
  String sudokuHintsUsed(int count) {
    return 'Hints used: $count';
  }

  @override
  String get sudokuSelectDifficulty => 'Select difficulty';

  @override
  String get sudokuSettingsTitle => 'Sudoku Settings';

  @override
  String get sudokuHaptics => 'Haptics';

  @override
  String get sudokuHapticsSubtitle => 'Vibrate on input';

  @override
  String get sudokuHighlightConflicts => 'Highlight conflicts';

  @override
  String get sudokuHighlightSameNumber => 'Highlight same number';

  @override
  String get sudokuShowTimer => 'Show timer';

  @override
  String get sudokuAutoCheck => 'Auto-check mistakes';

  @override
  String get sudokuAutoNotes => 'Auto notes';

  @override
  String get sudokuClearNotes => 'Clear notes';

  @override
  String get sudokuStats => 'Statistics';

  @override
  String get sudokuGamesPlayed => 'Played';

  @override
  String get sudokuGamesWon => 'Won';

  @override
  String get sudokuBestTimes => 'Best times';

  @override
  String get sudokuCurrentStreak => 'Current streak';

  @override
  String get sudokuBestStreak => 'Best streak';

  @override
  String get sudokuPerfectGame => 'Perfect — no mistakes or hints!';

  @override
  String get sudokuPlayAgain => 'Play again';

  @override
  String get sudokuChangeDifficulty => 'Change difficulty';

  @override
  String get sudokuPausedTitle => 'PAUSED';

  @override
  String get sudokuTapToResume => 'Tap to resume';

  @override
  String get depotRiskTitle => 'Risk and concentration';

  @override
  String depotRiskLargestSummary(String name, String weight) {
    return 'Largest: $name · $weight';
  }

  @override
  String get depotRiskNoPositions => 'No open positions';

  @override
  String get depotRiskPortfolioWeights =>
      'Shares are percentages of the value of all open positions, not just the current filter.';

  @override
  String depotRiskCoverage(String weight) {
    return 'Portfolio coverage: $weight';
  }

  @override
  String get depotRiskNoExposure => 'No breakdown data';

  @override
  String get depotRiskMissingData => 'Missing security breakdowns';

  @override
  String get depotRiskOtherAssets => 'Other asset types';

  @override
  String get depotRiskOtherContributors => 'Other contributing positions';

  @override
  String get depotRiskOpenAllocation => 'Open allocation';

  @override
  String get depotRiskUnderlying => 'Largest known underlying holdings';

  @override
  String get depotRiskUnderlyingNote =>
      'Direct stocks and available fund top holdings only. Fund exposure can be incomplete.';

  @override
  String depotRiskVia(String names) {
    return 'Via: $names';
  }

  @override
  String get depotRiskValueChanges => 'Value changes';

  @override
  String depotRiskPeriod(String period) {
    return 'Value changes · $period';
  }

  @override
  String get depotRiskNoHistory => 'Not enough chart data for this period.';

  @override
  String get depotRiskTopThree => 'Top three positions';

  @override
  String get depotRiskCrypto => 'Crypto';

  @override
  String get depotRiskCurrentDrawdown => 'Current value drawdown';

  @override
  String get depotRiskMaxDrawdown => 'Maximum value drawdown';

  @override
  String get depotRiskBestDay => 'Best daily value change';

  @override
  String get depotRiskWorstDay => 'Worst daily value change';

  @override
  String get depotRiskCountry => 'Largest known country';

  @override
  String get depotRiskSector => 'Largest known sector';

  @override
  String depotYieldOnCost(String value) {
    return 'Net yield on cost (12 months): $value';
  }

  @override
  String get depotDividendMonthlyEstimate => 'Estimated monthly average';

  @override
  String get depotQuoteUnknown => 'Latest quote time unavailable';

  @override
  String depotQuoteFreshness(String date, String status) {
    return 'Latest quote: $date · $status';
  }

  @override
  String get depotQuoteRecent => 'recent';

  @override
  String get depotSyncStale => 'stale';

  @override
  String get depotQuoteStale => 'over 24 hours old; markets may be closed';

  @override
  String get depotTaxExport => 'Export selected year (CSV)';

  @override
  String get depotTaxExportFailed => 'Export failed';

  @override
  String get depotBenchmarkTitle => 'Benchmark comparison';

  @override
  String get depotBenchmarkNone => 'Off';

  @override
  String get depotBenchmarkPortfolio => 'Portfolio (estimated)';

  @override
  String depotBenchmarkDifference(String value) {
    return 'Difference: $value percentage points';
  }

  @override
  String get depotBenchmarkUnavailable =>
      'Comparison unavailable for this period or currency.';

  @override
  String get depotBenchmarkFailed => 'Could not load benchmark. Tap to retry.';

  @override
  String get depotBenchmarkModeIndex => 'Index %';

  @override
  String get depotBenchmarkModeMoney => 'With your money';

  @override
  String get depotBenchmarkDepot => 'Depot';

  @override
  String depotBenchmarkMoneyDifference(String value) {
    return 'Difference: $value';
  }

  @override
  String get depotBenchmarkMoneyHint =>
      'Same deposits and withdrawals on the same days, all in the ETF. Your dividends count as withdrawals.';

  @override
  String get depotBenchmarkCurrency =>
      'Benchmark currency must match the portfolio currency.';

  @override
  String get toolNameNews => 'News';

  @override
  String get toolDescNews =>
      'A timeline news reader with curated feeds and configurable sources';

  @override
  String get newsAddFeed => 'Add feed';

  @override
  String get newsAdding => 'Checking feed…';

  @override
  String get newsAddSource => 'Add source';

  @override
  String get newsAddSources => 'Add sources';

  @override
  String get newsAllSources => 'All';

  @override
  String get newsAlreadyAdded => 'Added';

  @override
  String get newsArticleFailedBody =>
      'The source did not return an article body. You can read the summary or open the original.';

  @override
  String get newsArticleFailedTitle => 'Could not load the full article';

  @override
  String get newsArticleLinks => 'Links in this article';

  @override
  String get newsArticleLoading => 'Loading article…';

  @override
  String get newsBrowseTab => 'Browse';

  @override
  String get newsCategoryAll => 'All';

  @override
  String get newsCategoryBusiness => 'Business';

  @override
  String get newsCategoryCulture => 'Culture';

  @override
  String get newsCategoryCustom => 'Custom';

  @override
  String get newsCategoryGermany => 'Germany';

  @override
  String get newsCategoryScience => 'Science';

  @override
  String get newsCategorySport => 'Sport';

  @override
  String get newsCategoryTechnology => 'Technology';

  @override
  String get newsCategoryTop => 'Top stories';

  @override
  String get newsCategoryWorld => 'World';

  @override
  String get newsClearCache => 'Clear cached articles';

  @override
  String get newsClearCacheBody =>
      'All downloaded stories and read marks will be removed.';

  @override
  String get newsClearCacheDone => 'Cached articles cleared';

  @override
  String get newsClearCacheSubtitle =>
      'Removes downloaded articles and read marks. Sources stay.';

  @override
  String get newsClearCacheTitle => 'Clear cached articles?';

  @override
  String get newsCustomHint =>
      'Paste a feed URL. Feeds from most news sites work.';

  @override
  String get newsCustomNameOptional => 'Name (optional)';

  @override
  String get newsCustomSection => 'Custom RSS or Atom feed';

  @override
  String get newsCustomTab => 'By URL';

  @override
  String get newsDataSection => 'Data';

  @override
  String newsDeleteSourceBody(String name) {
    return 'This removes $name and its cached articles.';
  }

  @override
  String get newsDeleteSourceTitle => 'Remove source?';

  @override
  String get newsEditSource => 'Edit source';

  @override
  String newsErrorHttpStatus(String status) {
    return 'The source answered with HTTP $status';
  }

  @override
  String get newsErrorInvalidUrl => 'Invalid feed URL';

  @override
  String get newsErrorInvalidXml => 'The feed is not valid XML';

  @override
  String get newsErrorNoArticleBody => 'Could not find the article text';

  @override
  String get newsErrorNoEntries => 'The feed has no entries';

  @override
  String get newsErrorNotAFeed => 'Not an RSS or Atom feed';

  @override
  String get newsErrorNotHtml => 'The source is not a web page';

  @override
  String get newsErrorTooLarge => 'The response is too large';

  @override
  String get newsErrorUnreachable => 'Could not reach the source';

  @override
  String get newsOpenFailed => 'Could not open the link';

  @override
  String get newsSaveFailed => 'Could not save the source';

  @override
  String get newsEmptyNoArticlesBody =>
      'Pull down or tap refresh to fetch the latest stories.';

  @override
  String get newsEmptyNoArticlesTitle => 'Nothing to read yet';

  @override
  String get newsEmptyNoSourcesBody =>
      'Add RSS feeds or pick from well-known publishers to build your timeline.';

  @override
  String get newsEmptyNoSourcesTitle => 'No news sources yet';

  @override
  String get newsEmptyNoUnreadBody =>
      'There are no unread articles in this selection.';

  @override
  String get newsEmptyNoUnreadTitle => 'All caught up';

  @override
  String get newsHideRead => 'Hide read articles';

  @override
  String get newsHideReadSubtitle => 'Keep the timeline to unread stories';

  @override
  String get newsMarkAllRead => 'Mark all as read';

  @override
  String get newsMarkAllReadDone => 'All articles marked as read';

  @override
  String get newsMarkReadAndRefresh => 'Mark as read and refresh';

  @override
  String get newsMarkReadOnScroll => 'Mark as read while scrolling';

  @override
  String get newsMarkReadOnScrollSubtitle =>
      'Articles you scroll past are marked as read';

  @override
  String get newsNoSearchResults => 'No matching sources';

  @override
  String get newsOpenInBrowser => 'Open in browser';

  @override
  String get newsPlayVideo => 'Play video';

  @override
  String newsPlayVideoNumber(int number) {
    return 'Play video $number';
  }

  @override
  String get newsVideoFailed => 'Could not open the video.';

  @override
  String get newsShareLink => 'Share link';

  @override
  String get newsShareFailed => 'Could not share the link.';

  @override
  String get newsCopyLink => 'Copy link';

  @override
  String get newsLinkCopied => 'Link copied to clipboard';

  @override
  String get newsCopyFailed => 'Could not copy the link.';

  @override
  String get newsOpenOriginal => 'Open original';

  @override
  String newsReadingMinutes(int minutes) {
    return '$minutes min read';
  }

  @override
  String get newsReaderSummaryLabel => 'Summary';

  @override
  String get newsReaderFontSmaller => 'Decrease text size';

  @override
  String get newsReaderFontLarger => 'Increase text size';

  @override
  String get newsListTextSize => 'List text size';

  @override
  String get newsReadingSection => 'Reading';

  @override
  String newsReadOnSource(String source) {
    return 'Read on $source';
  }

  @override
  String get newsRefresh => 'Refresh';

  @override
  String newsRefreshAdded(int count) {
    return '$count new articles';
  }

  @override
  String newsRefreshFailed(int count) {
    return '$count sources could not be refreshed';
  }

  @override
  String get newsRefreshNoNew => 'No new articles';

  @override
  String get newsRefreshOnOpen => 'Refresh when opened';

  @override
  String get newsRefreshOnOpenSubtitle =>
      'Fetch new stories at most every 10 minutes';

  @override
  String get newsSearchSources => 'Search publishers and categories';

  @override
  String get newsSettingsTitle => 'News settings';

  @override
  String get newsShowAll => 'Show all';

  @override
  String get newsSourceAdded => 'Source added';

  @override
  String get newsSourceCategory => 'Category';

  @override
  String get newsSourceDeleted => 'Source removed';

  @override
  String get newsSourceEnabled => 'Enabled';

  @override
  String get newsSourceExists => 'This feed is already in your list';

  @override
  String get newsSourceInvalid => 'That feed could not be read';

  @override
  String newsSourceInvalidDetail(String error) {
    return 'Could not read feed: $error';
  }

  @override
  String get newsSourceInvalidUrl => 'Enter a valid http or https feed URL';

  @override
  String get newsSourceLabel => 'Source';

  @override
  String get newsSourceName => 'Name';

  @override
  String get newsSourceNeverUpdated => 'Never updated';

  @override
  String get newsSourceRequired => 'Enter a feed URL';

  @override
  String get newsSourcesSection => 'Sources';

  @override
  String get newsSourcesSectionHint =>
      'Enable, edit or remove the feeds in your timeline.';

  @override
  String newsSourceUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get newsSourceUrl => 'Feed URL';

  @override
  String get newsSourceUrlHint => 'https://example.com/feed.xml';

  @override
  String newsTimeDaysAgo(int count) {
    return '$count d ago';
  }

  @override
  String newsTimeHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String get newsTimeJustNow => 'just now';

  @override
  String newsTimeMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String get newsTimeYesterday => 'yesterday';

  @override
  String get newsToday => 'Today';

  @override
  String get newsUnknownSource => 'Unknown source';

  @override
  String get newsUnreadOnly => 'Unread only';

  @override
  String get newsYesterday => 'Yesterday';

  @override
  String get webLoginReload => 'Reload';

  @override
  String get videoPlayerFailed => 'This video could not be played';

  @override
  String get videoPlayerPlay => 'Play';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerMute => 'Mute';

  @override
  String get videoPlayerUnmute => 'Unmute';

  @override
  String videoPlayerBack(int seconds) {
    return 'Back $seconds s';
  }

  @override
  String videoPlayerForward(int seconds) {
    return 'Forward $seconds s';
  }

  @override
  String get videoPlayerLive => 'LIVE';

  @override
  String get videoPlayerCopyFrame => 'Copy frame to clipboard';

  @override
  String get videoPlayerQuality => 'Quality';

  @override
  String get videoPlayerQualityAuto => 'Auto';

  @override
  String get videoSettingsTitle => 'Video player';

  @override
  String get coreSettingsDialogVideoSubtitle =>
      'Skipping, speed, gestures and playback options';

  @override
  String get videoSettingsSkip => 'Skip length';

  @override
  String get videoSettingsSkipHint =>
      'Skip buttons, swipes, double-tap, notification and media keys';

  @override
  String videoSettingsSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get videoSettingsSpeed => 'Default speed';

  @override
  String get videoSettingsDoubleTap => 'Double-tap';

  @override
  String get videoSettingsDoubleTapSides => 'Sides skip, middle plays/pauses';

  @override
  String get videoSettingsDoubleTapPlayPause => 'Play/pause anywhere';

  @override
  String get videoSettingsDoubleTapOff =>
      'Off (tap shows the controls without delay)';

  @override
  String get videoSettingsPip => 'Picture-in-picture when leaving';

  @override
  String get videoSettingsPipHint =>
      'Keep playing in a floating window when you leave the app';

  @override
  String get videoSettingsMediaControls => 'Media controls';

  @override
  String get videoSettingsMediaControlsHint =>
      'Playback notification, media keys and system media controls';

  @override
  String get videoSettingsHardwareDecoding => 'Hardware decoding';

  @override
  String get videoSettingsHardwareDecodingHint =>
      'Turn off if videos show artifacts or stay black';

  @override
  String get videoSettingsSwipeSkip => 'Swipe to skip';

  @override
  String get videoSettingsSwipeSkipHint => 'Swipe left or right on the video';

  @override
  String get videoSettingsSwipeVolume => 'Swipe for volume';

  @override
  String get videoSettingsSwipeVolumeHint => 'Swipe up or down on the video';

  @override
  String get videoSettingsSwipeBrightness => 'Swipe for brightness';

  @override
  String get videoSettingsSwipeBrightnessHint =>
      'Swipe up or down on the left half; volume moves to the right half';

  @override
  String get videoSettingsVolumeTarget => 'Volume swipe changes';

  @override
  String get videoSettingsVolumeSystem => 'Media volume of the device';

  @override
  String get videoSettingsVolumePlayer => 'Player volume only';

  @override
  String get videoSettingsSectionGestures => 'Gestures';

  @override
  String get videoSettingsSectionPlayback => 'Playback';

  @override
  String get videoSettingsSectionSubtitles => 'Subtitles & audio';

  @override
  String get videoSettingsSectionSystem => 'System';

  @override
  String get videoSettingsArrowSeek => 'Arrow key step';

  @override
  String get videoSettingsArrowSeekHint =>
      'Left and right arrow keys and the TV remote';

  @override
  String get videoSettingsHideDelay => 'Hide controls after';

  @override
  String get videoSettingsSubtitleSize => 'Subtitle size';

  @override
  String get videoSettingsSubtitleBackground => 'Subtitle background';

  @override
  String get videoSettingsSubtitleBackgroundHint =>
      'Dark box behind the text instead of an outline';

  @override
  String get videoSettingsSidecar => 'Load subtitle files automatically';

  @override
  String get videoSettingsSidecarHint =>
      'Subtitle files next to the video with the same name, like movie.en.srt';

  @override
  String get videoSettingsAudioLanguage => 'Preferred audio language';

  @override
  String get videoSettingsSubtitleLanguage => 'Preferred subtitle language';

  @override
  String get videoSettingsLanguageDefault => 'As in the file';

  @override
  String get videoSettingsLongPressHint =>
      'Long-press the video to play at 2× while held, pinch to zoom';

  @override
  String get videoSettingsReset => 'Reset to defaults';

  @override
  String get videoSettingsResetMessage =>
      'Reset all video player settings to their defaults?';

  @override
  String get videoSettingsResume => 'Resume where you left off';

  @override
  String get videoSettingsResumeHint =>
      'Videos from the Video Player and the file manager continue at the last position';

  @override
  String videoSettingsPercent(int percent) {
    return '$percent %';
  }

  @override
  String get videoPlayerSpeed => 'Playback speed';

  @override
  String get videoPlayerSpeedNormal => 'Normal';

  @override
  String get videoPlayerTracks => 'Audio & subtitles';

  @override
  String get videoPlayerAudio => 'Audio';

  @override
  String get videoPlayerSubtitles => 'Subtitles';

  @override
  String get videoPlayerSubtitlesOff => 'Off';

  @override
  String get videoPlayerLoadSubtitles => 'Load subtitle file…';

  @override
  String get videoPlayerSync => 'Sync…';

  @override
  String get videoPlayerSyncTitle => 'Audio & subtitle sync';

  @override
  String get videoPlayerSubtitleDelay => 'Subtitle delay';

  @override
  String get videoPlayerAudioDelay => 'Audio delay';

  @override
  String get videoPlayerDelayEarlier => 'Earlier';

  @override
  String get videoPlayerDelayLater => 'Later';

  @override
  String get videoPlayerSubtitleFailed => 'Could not load the subtitle file';

  @override
  String videoPlayerTrack(int number) {
    return 'Track $number';
  }

  @override
  String videoPlayerVolume(int percent) {
    return '$percent %';
  }

  @override
  String get videoPlayerPrevious => 'Previous video';

  @override
  String get videoPlayerNext => 'Next video';

  @override
  String videoPlayerBrightness(int percent) {
    return 'Brightness $percent %';
  }

  @override
  String videoPlayerZoom(int percent) {
    return 'Zoom $percent %';
  }

  @override
  String videoPlayerHoldSpeed(int speed) {
    return '$speed× while held';
  }

  @override
  String get videoPlayerInfo => 'Video info';

  @override
  String get videoPlayerInfoSource => 'Source';

  @override
  String get videoPlayerInfoFileSize => 'File size';

  @override
  String get videoPlayerInfoResolution => 'Resolution';

  @override
  String get videoPlayerInfoDuration => 'Duration';

  @override
  String get videoPlayerInfoVideoCodec => 'Video codec';

  @override
  String get videoPlayerInfoDecoder => 'Decoder';

  @override
  String get videoPlayerInfoFrameRate => 'Frame rate';

  @override
  String get videoPlayerInfoVideoBitrate => 'Video bitrate';

  @override
  String get videoPlayerInfoAudioCodec => 'Audio codec';

  @override
  String get videoPlayerInfoSampleRate => 'Sample rate';

  @override
  String get videoPlayerInfoChannels => 'Audio channels';

  @override
  String get videoPlayerInfoAudioBitrate => 'Audio bitrate';

  @override
  String get videoPlayerPictureInPicture => 'Picture-in-picture';

  @override
  String get videoPlayerNotificationTitle => 'Video';

  @override
  String videoPlayerQualityFallback(String quality) {
    return 'Not loading, switched to $quality';
  }

  @override
  String get toolNameXFeed => 'X Feed';

  @override
  String get toolDescXFeed =>
      'Your X timeline without ads, with native video playback and sharing';

  @override
  String get xFeedForYou => 'For you';

  @override
  String get xFeedFollowing => 'Following';

  @override
  String get xFeedBookmarks => 'Bookmarks';

  @override
  String get xFeedBookmarksEmpty => 'No bookmarks yet';

  @override
  String get xFeedNoMorePosts => 'No more posts';

  @override
  String get xFeedLoadMoreAgain => 'Try loading more';

  @override
  String get xFeedEmpty => 'Nothing here yet';

  @override
  String get xFeedRefresh => 'Refresh';

  @override
  String get xFeedMoreActions => 'More actions';

  @override
  String get xFeedPostTitle => 'Post';

  @override
  String get xFeedPosts => 'Posts';

  @override
  String get xFeedMedia => 'Media';

  @override
  String get xFeedNow => 'now';

  @override
  String xFeedMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String xFeedHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String get xFeedBroadcastReplay => 'Replay';

  @override
  String get xFeedBroadcastUpcoming => 'Upcoming';

  @override
  String get xFeedBroadcastTitle => 'Live broadcast';

  @override
  String get xFeedBroadcastLoading => 'Loading broadcast…';

  @override
  String get xFeedBroadcastFailed => 'This broadcast could not be loaded';

  @override
  String get xFeedBroadcastNotStarted => 'This broadcast has not started yet';

  @override
  String get xFeedBroadcastGeoblocked =>
      'This broadcast is not available in your region';

  @override
  String get xFeedGifBadge => 'GIF';

  @override
  String xFeedReplyingTo(String handle) {
    return 'Replying to @$handle';
  }

  @override
  String get xFeedSeenSent => 'Seen, reported to X';

  @override
  String get xFeedSeenPending => 'Seen, not yet sent to X';

  @override
  String xFeedReposted(String name) {
    return '$name reposted';
  }

  @override
  String xFeedFollowingCount(String count) {
    return '$count following';
  }

  @override
  String xFeedFollowersCount(String count) {
    return '$count followers';
  }

  @override
  String get xFeedReplies => 'Replies';

  @override
  String get xFeedRepost => 'Repost';

  @override
  String get xFeedUndoRepost => 'Undo repost';

  @override
  String get xFeedLike => 'Like';

  @override
  String get xFeedUnlike => 'Unlike';

  @override
  String get xFeedBookmark => 'Bookmark';

  @override
  String get xFeedRemoveBookmark => 'Remove bookmark';

  @override
  String get xFeedActionFailed => 'X did not accept that action';

  @override
  String get xFeedPlayMedia => 'Play video';

  @override
  String get xFeedViewImage => 'View image';

  @override
  String get xFeedShareMedia => 'Share media';

  @override
  String get xFeedSaveMedia => 'Save media';

  @override
  String get xFeedCopyImage => 'Copy image';

  @override
  String get xFeedCopyMediaLink => 'Copy video link';

  @override
  String get xFeedShareLink => 'Share link';

  @override
  String get xFeedTranslateTo => 'Translate posts to';

  @override
  String get xFeedTranslateToApp => 'App language';

  @override
  String get xFeedAutoTranslate => 'Translate automatically';

  @override
  String get xFeedAutoTranslateSubtitle =>
      'Posts in other languages than English and German, one at a time as they come into view';

  @override
  String get xFeedTranslate => 'Translate post';

  @override
  String get xFeedShowOriginal => 'Show original';

  @override
  String xFeedTranslatedFrom(String language) {
    return 'Translated from $language';
  }

  @override
  String get xFeedTranslationUnavailable => 'No translation available';

  @override
  String get xFeedCopyLink => 'Copy link';

  @override
  String get xFeedLinkCopied => 'Link copied';

  @override
  String get xFeedOpenInBrowser => 'Open in browser';

  @override
  String get xFeedOpenFailed => 'No app can open this link';

  @override
  String xFeedViewProfile(String handle) {
    return 'Profile of @$handle';
  }

  @override
  String get xFeedDownloading => 'Downloading…';

  @override
  String get xFeedDownloadFailed => 'Download failed';

  @override
  String get xFeedSearchHint => 'Search X';

  @override
  String get xFeedSearchTop => 'Top';

  @override
  String get xFeedSearchLatest => 'Latest';

  @override
  String get xFeedSearchEmpty => 'No results';

  @override
  String get xFeedErrorUnauthorized => 'X rejected the session. Log in again.';

  @override
  String get xFeedErrorRateLimited =>
      'X is rate limiting requests. Try again in a few minutes.';

  @override
  String get xFeedErrorNetwork => 'Could not reach X. Check the connection.';

  @override
  String get xFeedErrorUnsupported =>
      'X changed its web API. Refresh the API data in settings, or try again later.';

  @override
  String get xFeedErrorServer => 'X answered with an error';

  @override
  String get xFeedLoginIntro => 'Log in to your X account to see your timeline';

  @override
  String get xFeedLoginPrivacy =>
      'The session stays on this device in secure storage. The app talks to x.com directly, like a browser would.';

  @override
  String get xFeedSessionExpired => 'Your X session has ended. Log in again.';

  @override
  String get xFeedLoginTitle => 'Log in to X';

  @override
  String get xFeedLogIn => 'Log in';

  @override
  String get xFeedLogInAgain => 'Log in again';

  @override
  String get xFeedLogInSubtitle =>
      'Opens x.com\'s own login page inside the app';

  @override
  String get xFeedLoggedIn => 'Logged in';

  @override
  String xFeedLoggedInAs(String handle) {
    return 'Logged in as @$handle';
  }

  @override
  String get xFeedLogOut => 'Log out';

  @override
  String get xFeedLogOutBody => 'Removes the X session from this device.';

  @override
  String get xFeedPasteSessionTitle => 'Enter session cookies';

  @override
  String get xFeedPasteSessionSubtitle =>
      'Copy auth_token and ct0 from a logged-in browser';

  @override
  String get xFeedPasteSessionHint =>
      'In a browser where you are logged in to x.com, open the developer tools, go to Application (Storage) › Cookies › https://x.com and copy the values of auth_token and ct0.';

  @override
  String get xFeedPairReceiveTitle => 'Log in from your phone';

  @override
  String get xFeedPairReceiveSubtitle =>
      'Show a code here and scan it with ToolLab on a logged-in phone';

  @override
  String get xFeedPairReceiveHint =>
      'On your phone, open ToolLab › X Feed › Settings › Send login to a TV, then scan this code. Both devices must be on the same network.';

  @override
  String get xFeedPairNoNetwork =>
      'This device has no network address to receive the login on.';

  @override
  String get xFeedPairFailed => 'Could not start receiving the login';

  @override
  String get xFeedPairSendTitle => 'Send login to a TV';

  @override
  String get xFeedPairSendSubtitle =>
      'Scan the code a TV shows under Log in from your phone';

  @override
  String get xFeedPairSendHint =>
      'Point the camera at the code on the TV. The login is sent encrypted over your local network.';

  @override
  String get xFeedPairSent => 'Login sent to the TV';

  @override
  String get xFeedPairSendFailed =>
      'The TV could not be reached. Check that both devices are on the same network.';

  @override
  String get xFeedSettingsTitle => 'X Feed settings';

  @override
  String get xFeedAccountSection => 'Account';

  @override
  String get xFeedFeedSection => 'Feed';

  @override
  String get xFeedStartTab => 'Start with';

  @override
  String get xFeedHideReposts => 'Hide reposts';

  @override
  String get xFeedHideReplies => 'Hide replies';

  @override
  String get xFeedCropPortrait => 'Crop tall media';

  @override
  String get xFeedCropPortraitSubtitle =>
      'Show tall images and videos wider at 4:5, trimmed at the top and bottom';

  @override
  String get xFeedBoost => 'Boost: report as shared';

  @override
  String get xFeedBoosted => 'Boosted';

  @override
  String get xFeedNotInterested => 'Not interested in this post';

  @override
  String get xFeedNotInterestedDone =>
      'Thanks. You\'ll see fewer posts like this.';

  @override
  String get xFeedUndo => 'Undo';

  @override
  String get xFeedTextSize => 'Post text size';

  @override
  String xFeedTextSizePercent(int percent) {
    return '$percent%';
  }

  @override
  String get xFeedAdvancedSection => 'Advanced';

  @override
  String get xFeedApiRefreshHint =>
      'The app reads X\'s query ids and feature flags from x.com and refreshes them every few hours or when a request is rejected.';

  @override
  String get xFeedApiRefresh => 'Refresh API data now';

  @override
  String get xFeedApiRefreshed => 'API data refreshed';

  @override
  String get xFeedHistory => 'History';

  @override
  String get xFeedHistoryEmpty => 'No watched videos yet';

  @override
  String get xFeedHistoryToday => 'Today';

  @override
  String get xFeedHistoryWeek => 'Last 7 days';

  @override
  String get xFeedHistoryMonth => 'Last 30 days';

  @override
  String get xFeedHistoryYear => 'Last 12 months';

  @override
  String get xFeedHistoryOlder => 'Older';

  @override
  String xFeedHistoryVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String xFeedHistoryPlays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays',
      one: '1 play',
    );
    return '$_temp0';
  }

  @override
  String xFeedHistoryWatchedTotal(String time) {
    return '$time watched';
  }

  @override
  String xFeedHistoryWatched(String time) {
    return 'watched $time';
  }

  @override
  String xFeedHistoryTopAuthor(String name) {
    return 'mostly @$name';
  }

  @override
  String get xFeedHistoryRemove => 'Remove from history';

  @override
  String get xFeedHistoryRemoved => 'Removed from history';

  @override
  String get xFeedHistoryUnavailable => 'This video is no longer available';

  @override
  String get xFeedHistoryOpenOnX => 'Open post on X';

  @override
  String get xFeedHistorySection => 'Watch history';

  @override
  String get xFeedHistoryThreshold => 'Counts as watched after';

  @override
  String get xFeedHistoryThresholdSubtitle =>
      'Shorter videos count once half of them played';

  @override
  String xFeedHistorySeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get xFeedHistoryClear => 'Clear old history';

  @override
  String get xFeedHistoryClearSubtitle =>
      'Remove videos last watched before a chosen time';

  @override
  String get xFeedHistoryClearAll => 'Everything';

  @override
  String xFeedHistoryOlderThanDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Older than $_temp0';
  }

  @override
  String xFeedHistoryOlderThanMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return 'Older than $_temp0';
  }

  @override
  String xFeedHistoryOlderThanYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    return 'Older than $_temp0';
  }

  @override
  String xFeedHistoryCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed $count videos',
      one: 'Removed 1 video',
      zero: 'Nothing to remove',
    );
    return '$_temp0';
  }

  @override
  String get textAiTitle => 'AI text tools';

  @override
  String get textAiOpen => 'AI text tools';

  @override
  String get textAiProofread => 'Proofread';

  @override
  String get textAiFormal => 'Formal';

  @override
  String get textAiShorter => 'Shorter';

  @override
  String get textAiFriendly => 'Friendlier';

  @override
  String get textAiTranslate => 'Translate';

  @override
  String textAiTooLong(int limit) {
    return 'The text is too long. Select a passage of at most $limit characters.';
  }

  @override
  String get textAiLanguageUnknown =>
      'Could not detect the language of the text.';

  @override
  String get textAiDownloadingLanguage => 'Downloading language model…';

  @override
  String textAiTranslatedFrom(String source, String target) {
    return 'Translated $source → $target';
  }

  @override
  String get textAiCopied => 'Copied to clipboard';

  @override
  String get textAiInsert => 'Insert below';

  @override
  String get textAiReplace => 'Replace';

  @override
  String get textAiTargetAuto => 'Automatic';

  @override
  String get stringTransformerTypeTranslate => 'Translate (on device)';

  @override
  String stringTransformerDetected(String language) {
    return 'Detected: $language';
  }

  @override
  String get stringTransformerTranslating => 'Translating…';

  @override
  String get textAiSummaryTitle => 'Summary (AI)';

  @override
  String get imgViewPixelateFaces => 'Pixelate faces';

  @override
  String get imgViewNoFacesFound => 'No faces found';

  @override
  String imgViewFacesPixelated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faces pixelated',
      one: '1 face pixelated',
    );
    return '$_temp0';
  }

  @override
  String imgViewPixelateFacesFailed(String error) {
    return 'Face detection failed: $error';
  }

  @override
  String get imgViewInsightTitle => 'Image analysis';

  @override
  String get imgViewInsightTooltip => 'Analyze image';

  @override
  String get imgViewLabels => 'Detected content';

  @override
  String get imgViewNoLabels => 'Nothing recognized';

  @override
  String get imgViewLabelsFailed => 'Image labeling failed';

  @override
  String get imgViewDescription => 'Description (alt text)';

  @override
  String get imgViewDescribe => 'Describe';

  @override
  String get sketchInkToText => 'Handwriting to text';

  @override
  String get sketchInkToShape => 'Clean up shape';

  @override
  String get sketchInkRecognizing =>
      'Recognizing… (the model downloads on first use)';

  @override
  String get sketchInkNothingRecognized => 'Nothing recognized';

  @override
  String sketchInkFailed(String error) {
    return 'Recognition failed: $error';
  }

  @override
  String get groceryVoiceTitle => 'Add by voice';

  @override
  String get groceryVoiceHint =>
      'Say the items, e.g. \"two liters of milk, bread and five apples\".';

  @override
  String get groceryVoiceExample => '2 liters milk, bread, 5 apples';

  @override
  String get voiceInputUnavailable =>
      'Speech recognition is not available on this device. You can type instead.';

  @override
  String get voiceInputStart => 'Start listening';

  @override
  String get voiceInputStop => 'Stop listening';

  @override
  String get groceryScanReceipt => 'Scan receipt';

  @override
  String get groceryReadingReceipt => 'Reading receipt…';

  @override
  String groceryReceiptFailed(String error) {
    return 'Could not read the receipt: $error';
  }

  @override
  String get groceryNothingRecognized => 'No items recognized';

  @override
  String groceryDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items recognized',
      one: '1 item recognized',
    );
    return '$_temp0';
  }

  @override
  String groceryDraftsAdd(int count) {
    return 'Add $count';
  }

  @override
  String get groceryReceiptFromFile => 'Receipt from file';

  @override
  String get sfTranscribe => 'Transcribe';

  @override
  String get sfShowTranscript => 'Show transcript';

  @override
  String get sfTranscriptTitle => 'Transcript';

  @override
  String get sfTranscribingHint =>
      'Runs offline on this device and keeps going when you close this sheet.';

  @override
  String get sfTranscriptNotification => 'Transcribing memo';

  @override
  String get sfTranscriptEmpty => 'No speech recognized.';

  @override
  String sfTranscriptFailed(String error) {
    return 'Transcription failed: $error';
  }

  @override
  String get sfTranscriptSection => 'Transcription';

  @override
  String get sfTranscriptModelTitle => 'Speech recognition model';

  @override
  String get sfTranscriptModelHint =>
      'Memos are transcribed offline with Whisper. The model downloads once and stays on this device.';

  @override
  String get sfTranscriptModelBase => 'Base';

  @override
  String sfTranscriptModelBaseHint(int size) {
    return '$size MB · faster';
  }

  @override
  String get sfTranscriptModelSmall => 'Small (recommended)';

  @override
  String sfTranscriptModelSmallHint(int size) {
    return '$size MB · more accurate';
  }

  @override
  String get sfTranscriptLanguage => 'Language';

  @override
  String get sfTranscriptLanguageAuto => 'Detect automatically';

  @override
  String get sfTranscriptLanguageDe => 'German';

  @override
  String get sfTranscriptLanguageEn => 'English';

  @override
  String get sfTranscriptDownload => 'Download';

  @override
  String get sfTranscriptDownloading => 'Downloading…';

  @override
  String sfTranscriptDownloadingPercent(int percent) {
    return 'Downloading… $percent %';
  }

  @override
  String get sfTranscriptDownloadFailed =>
      'Download failed. Check the connection and try again.';

  @override
  String get sfTranscriptNoModel => 'No model downloaded yet.';

  @override
  String sfTranscriptModelInstalled(String model, int size) {
    return 'Model: $model ($size MB)';
  }

  @override
  String get sfTranscriptChooseModel => 'Choose model';

  @override
  String get sfTranscriptChangeModel => 'Change model';

  @override
  String get sfTranscriptRemoveModel => 'Remove model';

  @override
  String get sfTranscriptSummary => 'Summary';

  @override
  String get sfTranscriptSummarize => 'Summarize';

  @override
  String get sfTranscriptAsNote => 'As note';

  @override
  String get sfTranscriptRetranscribe => 'Transcribe again';

  @override
  String get sfTranscriptDelete => 'Delete transcript';

  @override
  String get sfTranscriptCancel => 'Cancel transcription';

  @override
  String sfTranscriptCancelling(String time) {
    return 'Stopping after the current section, about $time more.';
  }

  @override
  String get sfTranscriptPreparing => 'Preparing audio…';

  @override
  String sfTranscriptChunk(int current, int total) {
    return 'Section $current of $total';
  }

  @override
  String sfTranscriptRemaining(String time) {
    return 'about $time left';
  }

  @override
  String sfTranscriptSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String sfTranscriptMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get sfTranscriptCancellingUnknown =>
      'Stopping after the current section. This can take a few minutes.';

  @override
  String get toolNameTranslator => 'Translator';

  @override
  String get toolDescTranslator =>
      'Translate text offline from typing, photos and speech, and read the result aloud.';

  @override
  String get translatorDetectLanguage => 'Detect language';

  @override
  String translatorDetected(String language) {
    return 'Auto: $language';
  }

  @override
  String get translatorSourceLanguage => 'Source language';

  @override
  String get translatorTargetLanguage => 'Target language';

  @override
  String get translatorSwap => 'Swap languages';

  @override
  String get translatorInputHint => 'Type or paste text';

  @override
  String get translatorOutputHint => 'The translation appears here.';

  @override
  String get translatorFromCamera => 'Text from camera';

  @override
  String get translatorFromImage => 'Text from image';

  @override
  String get translatorNoTextFound => 'No text found in the image.';

  @override
  String translatorImageFailed(String error) {
    return 'Could not read the image: $error';
  }

  @override
  String get translatorVoiceTitle => 'Speak';

  @override
  String get translatorVoiceHint =>
      'Speak in the source language. With automatic detection the app language is used.';

  @override
  String get translatorSpeak => 'Read aloud';

  @override
  String get translatorStopSpeaking => 'Stop reading';

  @override
  String get translatorSpeechUnavailable =>
      'Text-to-speech is not available on this device.';

  @override
  String translatorSpeechLanguageMissing(String language) {
    return 'No voice installed for $language. Add it in the system text-to-speech settings.';
  }

  @override
  String get translatorCopied => 'Translation copied';

  @override
  String get translatorDetecting => 'Detecting language…';

  @override
  String translatorDownloadingModel(String language) {
    return 'Downloading language model $language (about 30 MB, once)…';
  }

  @override
  String get translatorTranslating => 'Translating…';

  @override
  String get translatorUndetermined =>
      'Language not recognized. Pick the source language.';

  @override
  String translatorFailed(String error) {
    return 'Translation failed: $error';
  }

  @override
  String get translatorModelsTitle => 'Language models';

  @override
  String get translatorModelsHint =>
      'Translation runs offline with one model per language (about 30 MB each). Missing models download on first use.';

  @override
  String get translatorModelBuiltIn => 'Built in';

  @override
  String get translatorModelDownloaded => 'Downloaded';

  @override
  String get translatorModelNotDownloaded => 'Not downloaded';

  @override
  String get translatorModelDownload => 'Download';

  @override
  String translatorModelChangeFailed(String language) {
    return 'Could not change the model for $language.';
  }

  @override
  String get translatorUnsupportedPlatform =>
      'The offline translator uses ML Kit and is only available on Android.';

  @override
  String get chatAiBackendTooltip => 'AI model';

  @override
  String get chatAiBackendNano => 'Gemini Nano (on device)';

  @override
  String get chatAiBackendDeepSeek => 'DeepSeek (web account)';

  @override
  String chatAiDeepSeekSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get chatAiDeepSeekSignOut => 'Sign out of DeepSeek';

  @override
  String get chatAiDeepSeekLoginTitle => 'Sign in to DeepSeek';

  @override
  String get chatAiDeepSeekLoginBody =>
      'Chat with your DeepSeek account, as on chat.deepseek.com. Sign in once; the login stays on this device. This uses DeepSeek\'s unofficial web interface, which can change or block access at any time.';

  @override
  String get chatAiDeepSeekLoginButton => 'Sign in';

  @override
  String get chatAiDeepSeekPasteToken => 'Paste token';

  @override
  String get chatAiDeepSeekTokenHelp =>
      'In a browser signed in to chat.deepseek.com, open the developer tools and copy the value of userToken from Local Storage.';

  @override
  String get chatAiDeepSeekSignedIn => 'Signed in to DeepSeek';

  @override
  String get chatAiDeepThink => 'DeepThink';

  @override
  String get chatAiDeepSeekSearch => 'Search';

  @override
  String get chatAiThoughts => 'Thoughts';

  @override
  String get chatAiDeepSeekErrorUnauthorized =>
      'The DeepSeek login is no longer valid. Please sign in again.';

  @override
  String get chatAiDeepSeekErrorBanned => 'DeepSeek has blocked this account.';

  @override
  String get chatAiDeepSeekErrorChallenge =>
      'DeepSeek\'s security check failed. Try again later.';

  @override
  String get chatAiDeepSeekErrorNetwork => 'No connection to DeepSeek.';

  @override
  String chatAiDeepSeekErrorServer(String detail) {
    return 'DeepSeek error: $detail';
  }

  @override
  String get chatAiModeLocal => 'Local';

  @override
  String get chatAiYou => 'You';

  @override
  String get chatAiDeepSeekCopyToken => 'Copy token';

  @override
  String get chatAiDeepSeekSetToken => 'Set token';

  @override
  String get chatAiDeepSeekTokenCopied =>
      'Token copied. Keep it secret: it gives full access to your DeepSeek account.';

  @override
  String get chatAiDeepSeekSignOutConfirm =>
      'Sign out of DeepSeek on this device? To chat with DeepSeek again you need to sign in or set the token.';

  @override
  String get toolNameVideoPlayer => 'Video Player';

  @override
  String get toolDescVideoPlayer =>
      'Play video files with gestures, speed and subtitles';

  @override
  String get videoPlayerToolTypeLabel => 'Videos';

  @override
  String get videoPlayerToolDropTitle => 'Open a Video';

  @override
  String get videoPlayerToolDropSubtitle => 'Drag & drop a video file here';

  @override
  String get videoPlayerToolRecent => 'Recent videos';

  @override
  String get videoPlayerToolClearRecent => 'Clear list';

  @override
  String get videoPlayerToolClearRecentMessage =>
      'Remove all videos from the list? Saved positions are lost.';

  @override
  String get videoPlayerToolRemoveRecent => 'Remove from list';

  @override
  String get videoPlayerToolWatched => 'Watched';

  @override
  String get videoPlayerToolMissing => 'File not found';

  @override
  String videoPlayerToolProgress(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String get toolNameTodo => 'Todo';

  @override
  String get toolDescTodo =>
      'Tasks with lists, folders, tags, due dates, recurring reminders and alarms';

  @override
  String get todoMyDay => 'My Day';

  @override
  String get todoImportant => 'Important';

  @override
  String get todoPlanned => 'Planned';

  @override
  String get todoAllTasks => 'All tasks';

  @override
  String get todoCompleted => 'Completed';

  @override
  String get todoDefaultList => 'Tasks';

  @override
  String get todoTags => 'Tags';

  @override
  String get todoNewList => 'New list';

  @override
  String get todoNewFolder => 'New folder';

  @override
  String get todoFolderEmpty => 'No lists in this folder';

  @override
  String get todoFolderName => 'Folder name';

  @override
  String get todoFolder => 'Folder';

  @override
  String get todoNoFolder => 'No folder';

  @override
  String get todoRenameFolder => 'Rename folder';

  @override
  String get todoDeleteFolder => 'Delete folder';

  @override
  String get todoDeleteFolderHint => 'Lists inside are kept';

  @override
  String get todoEditList => 'Edit list';

  @override
  String get todoListName => 'List name';

  @override
  String get todoEmoji => 'Icon';

  @override
  String get todoDeleteListTitle => 'Delete list';

  @override
  String todoDeleteListMessage(String name) {
    return 'Delete \"$name\" and all of its tasks?';
  }

  @override
  String get todoList => 'List';

  @override
  String get todoToday => 'Today';

  @override
  String get todoTomorrow => 'Tomorrow';

  @override
  String get todoYesterday => 'Yesterday';

  @override
  String get todoNextWeek => 'Next week';

  @override
  String get todoLaterToday => 'Later today';

  @override
  String get todoAddTaskHint => 'Add a task – try \"tomorrow 9:00 #home !\"';

  @override
  String get todoSearchHint => 'Search tasks, notes, steps and tags';

  @override
  String get todoSearchResults => 'Search results';

  @override
  String todoCompletedCount(int count) {
    return 'Completed ($count)';
  }

  @override
  String todoCompletedSnack(String title) {
    return 'Completed \"$title\"';
  }

  @override
  String todoDeletedSnack(String title) {
    return 'Deleted \"$title\"';
  }

  @override
  String get todoUndo => 'Undo';

  @override
  String todoStepsProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get todoGroupOverdue => 'Overdue';

  @override
  String get todoGroupThisWeek => 'This week';

  @override
  String get todoGroupLater => 'Later';

  @override
  String get todoEmptyMyDay =>
      'Focus on your day. Add tasks here or pick them from your lists.';

  @override
  String get todoEmptyImportant => 'Star tasks to see them here.';

  @override
  String get todoEmptyPlanned => 'Tasks with a due date show up here.';

  @override
  String get todoEmptyCompleted => 'Nothing completed yet.';

  @override
  String get todoEmptyList => 'No tasks yet. Add one below.';

  @override
  String get todoEmptySearch => 'No matching tasks.';

  @override
  String get todoTaskMissing => 'This task no longer exists.';

  @override
  String get todoAddNote => 'Add note';

  @override
  String get todoAddStep => 'Add step';

  @override
  String get todoNextStep => 'Next step';

  @override
  String get todoAddToMyDay => 'Add to My Day';

  @override
  String get todoAddedToMyDay => 'Added to My Day';

  @override
  String get todoRemindMe => 'Remind me';

  @override
  String get todoAddReminder => 'Add another reminder';

  @override
  String get todoReminder => 'Reminder';

  @override
  String get todoAlarm => 'Alarm';

  @override
  String get todoAlarmHint =>
      'Rings and shows full screen, even when the phone is locked';

  @override
  String get todoMakeAlarm => 'Turn into alarm';

  @override
  String get todoMakeReminder => 'Turn into reminder';

  @override
  String get todoAddDueDate => 'Add due date';

  @override
  String todoDueOn(String date) {
    return 'Due $date';
  }

  @override
  String get todoDue => 'Due';

  @override
  String get todoRepeat => 'Repeat';

  @override
  String get todoRemove => 'Remove';

  @override
  String get todoPickDate => 'Pick a date';

  @override
  String get todoPickDateTime => 'Pick date & time';

  @override
  String get todoAddTimeQuestion => 'Add a time?';

  @override
  String get todoAllDay => 'All day';

  @override
  String get todoSetTime => 'Set time';

  @override
  String get todoAtDueTime => 'At due time';

  @override
  String get todoOnDueDate => 'On due date';

  @override
  String get todoDayBefore => 'Day before';

  @override
  String todoMinutesBefore(int minutes) {
    return '$minutes min before';
  }

  @override
  String get todoHourBefore => '1 hour before';

  @override
  String get todoRepeatDaily => 'Daily';

  @override
  String get todoRepeatWeekdays => 'Weekdays';

  @override
  String get todoRepeatWeekly => 'Weekly';

  @override
  String get todoRepeatMonthly => 'Monthly';

  @override
  String get todoRepeatYearly => 'Yearly';

  @override
  String todoRepeatEveryDays(int count) {
    return 'Every $count days';
  }

  @override
  String todoRepeatEveryWeeks(int count) {
    return 'Every $count weeks';
  }

  @override
  String todoRepeatEveryMonths(int count) {
    return 'Every $count months';
  }

  @override
  String todoRepeatEveryYears(int count) {
    return 'Every $count years';
  }

  @override
  String todoRepeatUntil(String date) {
    return 'until $date';
  }

  @override
  String get todoRepeatForever => 'Never ends';

  @override
  String get todoRepeatCustom => 'Custom';

  @override
  String get todoRepeatEvery => 'Every';

  @override
  String get todoUnitDays => 'days';

  @override
  String get todoUnitWeeks => 'weeks';

  @override
  String get todoUnitMonths => 'months';

  @override
  String get todoUnitYears => 'years';

  @override
  String todoMonthlyOnDay(int day) {
    return 'On day $day';
  }

  @override
  String get todoNthFirst => 'First';

  @override
  String get todoNthSecond => 'Second';

  @override
  String get todoNthThird => 'Third';

  @override
  String get todoNthFourth => 'Fourth';

  @override
  String get todoNthLast => 'Last';

  @override
  String get todoAddTag => 'Add tag';

  @override
  String get todoAddFile => 'Add file';

  @override
  String get todoTakePhoto => 'Take photo';

  @override
  String get todoShare => 'Share';

  @override
  String get todoDeleteAttachment => 'Delete attachment?';

  @override
  String todoAttachmentTooLarge(String size) {
    return 'Attachments can be at most $size.';
  }

  @override
  String todoCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String todoCompletedOn(String date) {
    return 'Completed $date';
  }

  @override
  String get todoSort => 'Sort';

  @override
  String get todoSortManual => 'Manual';

  @override
  String get todoSortDue => 'Due date';

  @override
  String get todoSortImportance => 'Importance';

  @override
  String get todoSortAlphabetical => 'Alphabetical';

  @override
  String get todoSortCreated => 'Creation date';

  @override
  String get todoSyncNow => 'Sync now';

  @override
  String get todoSyncNotConfigured =>
      'Sync is off. Set up a server in the sync settings and enable it for Todo.';

  @override
  String get todoSyncFailed => 'Sync failed. Will retry later.';

  @override
  String get todoSettings => 'Todo settings';

  @override
  String get todoPermissionBanner => 'Reminders may arrive late or not at all.';

  @override
  String get todoPermissionNotifications => 'Allow notifications';

  @override
  String get todoPermissionExact => 'Allow exact alarms';

  @override
  String get todoPermissionFullScreen => 'Allow full-screen alarms';

  @override
  String get todoPermissionGranted => 'Allowed';

  @override
  String get todoPermissionMissing => 'Not allowed – tap to open settings';

  @override
  String get todoBackgroundTitle => 'Background refresh';

  @override
  String get todoBackgroundSubtitle =>
      'Syncs, applies widget taps and keeps recurring reminders scheduled';

  @override
  String get todoDesktopRemindersTitle => 'Desktop reminders';

  @override
  String get todoDesktopRemindersSubtitle =>
      'Reminders show as system notifications while ToolLab is running.';

  @override
  String get todoQuickAddHelpTitle => 'Quick add';

  @override
  String get todoSwipeTitle => 'Swipe gestures';

  @override
  String get todoSwipeRight => 'Swipe right';

  @override
  String get todoSwipeLeft => 'Swipe left';

  @override
  String get todoSwipeHint =>
      'Swipes starting at the screen edge are ignored so the back gesture stays safe.';

  @override
  String get todoSwipeNone => 'Off';

  @override
  String get todoSwipeComplete => 'Mark done';

  @override
  String get todoSwipeDelete => 'Delete';

  @override
  String get todoSwipeImportant => 'Toggle important';

  @override
  String get todoSwipeMyDay => 'Toggle My Day';

  @override
  String get todoDefaultReminderTime => 'Default reminder time';

  @override
  String get todoDefaultReminderTimeHint =>
      'Used for reminders on all-day due dates and for date presets.';

  @override
  String get todoSwipeTomorrow => 'Move to tomorrow';

  @override
  String get todoSwipeNextWeek => 'Move to next week';

  @override
  String todoMovedTomorrowSnack(String title) {
    return 'Moved \"$title\" to tomorrow';
  }

  @override
  String todoMovedNextWeekSnack(String title) {
    return 'Moved \"$title\" to next week';
  }

  @override
  String get todoMoveOverdue => 'Move';

  @override
  String todoMovedOverdueSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count tasks',
      one: 'Moved 1 task',
    );
    return '$_temp0';
  }

  @override
  String get todoRepeatAfterCompletion => 'After completion';

  @override
  String get todoRepeatAfterCompletionHint =>
      'Counts the interval from the day the task is done';

  @override
  String get todoEditNote => 'Edit note';

  @override
  String get todoShortcutsTitle => 'Keyboard shortcuts';

  @override
  String get todoShortcutsHelp =>
      'Ctrl+N new task · Ctrl+F search\n↑ ↓ select · Enter open · Esc deselect\nSpace done · Del delete · I important · M My Day · T tomorrow';

  @override
  String get todoUpcomingTitle => 'Upcoming reminders';

  @override
  String get todoUpcomingSubtitle => 'What is scheduled to ring next';

  @override
  String get todoUpcomingEmpty => 'No reminders scheduled';

  @override
  String get todoSnoozed => 'Snoozed';

  @override
  String get todoCalendarView => 'Calendar view';

  @override
  String get todoListView => 'List view';

  @override
  String get todoPreviousMonth => 'Previous month';

  @override
  String get todoNextMonth => 'Next month';

  @override
  String get todoCalendarEmptyDay => 'Nothing due on this day';

  @override
  String get todoCalendarDragHint =>
      'Long-press a task and drop it on a day to move it';

  @override
  String todoMovedToDaySnack(String title, String day) {
    return 'Moved \"$title\" to $day';
  }

  @override
  String get todoQuickAddHelp =>
      'today, tomorrow, friday, 24.12., in 3 days · 9:00, 7pm, at 18 · #tag · ! important · daily, weekdays, every monday, every 2 weeks';

  @override
  String get todoShowLists => 'Lists';

  @override
  String get todoThisWeek => 'This week';

  @override
  String get todoNoDate => 'No date';

  @override
  String get todoDigestTitle => 'Your day';

  @override
  String todoDigestDue(int count) {
    return '$count due today';
  }

  @override
  String todoDigestOverdue(int count) {
    return '$count overdue';
  }

  @override
  String todoDigestMyDay(int count) {
    return '$count in My Day';
  }

  @override
  String todoMinutes(int count) {
    return '$count min';
  }

  @override
  String todoDays(int count) {
    return '$count days';
  }

  @override
  String get todoOff => 'Off';

  @override
  String get todoNever => 'Never';

  @override
  String get todoSnoozeLength => 'Snooze length';

  @override
  String get todoSnoozeLengthHint =>
      'For the snooze button on reminders and alarms';

  @override
  String get todoAlarmSound => 'Alarm tone';

  @override
  String get todoAlarmSoundHint => 'Choose the tone in the system settings';

  @override
  String get todoAlarmPlaySound => 'Alarm sound';

  @override
  String get todoAlarmVibrate => 'Vibrate on alarm';

  @override
  String get todoAlarmRingHint =>
      'Stops after one minute; the notification stays';

  @override
  String get todoRepeatReminders => 'Repeat reminders';

  @override
  String get todoRepeatRemindersHint =>
      'Rings again at this interval until the task is done, snoozed or dismissed';

  @override
  String get todoRepeatAllTasks => 'Repeat for all tasks';

  @override
  String get todoRepeatAllTasksHint => 'Off: only important tasks';

  @override
  String get todoDigest => 'Daily summary';

  @override
  String get todoDigestHint => 'A notification with what is due and overdue';

  @override
  String get todoDigestTime => 'Summary time';

  @override
  String get todoCleanup => 'Remove completed tasks';

  @override
  String get todoCleanupHint => 'Deletes completed tasks after this time';

  @override
  String get todoTrash => 'Recently deleted';

  @override
  String get todoTrashHint =>
      'Deleted tasks are kept on this device for 30 days';

  @override
  String get todoTrashEmpty => 'Nothing was deleted recently';

  @override
  String get todoRestore => 'Restore';

  @override
  String get todoRestoreAll => 'Restore all';

  @override
  String get todoEmptyTrash => 'Empty';

  @override
  String get todoEmptyTrashTitle => 'Empty recently deleted?';

  @override
  String get todoEmptyTrashMessage => 'These tasks can no longer be restored.';

  @override
  String todoRestoredSnack(String title) {
    return 'Restored \"$title\"';
  }

  @override
  String todoDeletedOn(String date) {
    return 'Deleted $date';
  }

  @override
  String get todoStartDate => 'Hide until';

  @override
  String todoHiddenUntil(String date) {
    return 'Hidden until $date';
  }

  @override
  String todoStartsMeta(String date) {
    return 'From $date';
  }

  @override
  String todoDeferredCount(int count) {
    return 'Later ($count)';
  }

  @override
  String get todoFilters => 'Filters';

  @override
  String get todoNewFilter => 'New filter';

  @override
  String get todoEditFilter => 'Edit filter';

  @override
  String get todoDeleteFilter => 'Delete filter';

  @override
  String todoDeleteFilterMessage(String title) {
    return 'Delete the filter \"$title\"? Its tasks are kept.';
  }

  @override
  String get todoFilterName => 'Name';

  @override
  String get todoFilterList => 'List';

  @override
  String get todoFilterTag => 'Tag';

  @override
  String get todoFilterAny => 'Any';

  @override
  String get todoFilterDue => 'Due';

  @override
  String get todoFilterDueOverdue => 'Overdue';

  @override
  String get todoFilterDueToday => 'Today or earlier';

  @override
  String get todoFilterDueNext7 => 'Next 7 days';

  @override
  String get todoFilterImportantOnly => 'Only important';

  @override
  String get todoEmptyFilter => 'No task matches this filter';

  @override
  String get toolNameWeather => 'Weather';

  @override
  String get toolDescWeather =>
      'DWD forecast, live measurements, warnings and rain radar';

  @override
  String get weatherMyLocation => 'My location';

  @override
  String get weatherAddPlace => 'Add place';

  @override
  String get weatherSearchHint => 'Search city or place';

  @override
  String get weatherSearchPlaces => 'Places';

  @override
  String get weatherSearchStations => 'Weather stations';

  @override
  String get weatherSearchNoResults => 'No places found';

  @override
  String get weatherSearchFailed => 'Search failed. Check your connection.';

  @override
  String get weatherSearchPrompt => 'Press Enter to search';

  @override
  String get weatherUseMyLocation => 'Use my location';

  @override
  String get weatherLocalStation => 'Local weather station';

  @override
  String get weatherLocalStationSubtitle =>
      'Query your own station server by its address';

  @override
  String get weatherLocalStationAddress => 'Server address';

  @override
  String get weatherLocalStationHelper =>
      'The app reads weather-station.json at this address';

  @override
  String get weatherLocalStationCheck => 'Check';

  @override
  String get weatherLocalStationAdd => 'Add';

  @override
  String get weatherLocalStationInvalidAddress =>
      'Enter an http or https address';

  @override
  String get weatherLocalStationUnreachable => 'The server cannot be reached';

  @override
  String get weatherLocalStationNotFound =>
      'No weather-station.json at this address';

  @override
  String get weatherLocalStationInvalid =>
      'The answer is not a valid station description';

  @override
  String weatherLocalStationVersion(int version) {
    return 'The station uses interface version $version, which this app does not support yet';
  }

  @override
  String get weatherLocalStationOffers => 'Delivers';

  @override
  String get weatherLocalStationMeasurements => 'Measurements';

  @override
  String get weatherLocalStationForecast => 'Forecast';

  @override
  String get weatherLocalStationWarnings => 'Warnings';

  @override
  String get weatherLocalStationDays => 'Sunrise and sunset';

  @override
  String weatherLocalStationFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count values',
      one: '1 value',
    );
    return '$_temp0';
  }

  @override
  String get weatherLocalStationFallback =>
      'Whatever the station does not deliver comes from the DWD for its location.';

  @override
  String weatherSourceLocal(String station) {
    return '$station (local)';
  }

  @override
  String get weatherSearchAttribution =>
      'Place search © OpenStreetMap contributors';

  @override
  String get weatherEmptyTitle => 'Weather for your places';

  @override
  String get weatherEmptyMessage =>
      'Add a place to see the DWD forecast, live measurements and warnings.';

  @override
  String get weatherPlaces => 'Places';

  @override
  String get weatherDefaultPlace => 'Default place';

  @override
  String get weatherSetDefault => 'Set as default';

  @override
  String get weatherRename => 'Rename';

  @override
  String get weatherRenameTitle => 'Rename place';

  @override
  String get weatherStations => 'Stations';

  @override
  String get weatherDelete => 'Remove';

  @override
  String weatherRemovedSnack(String name) {
    return 'Removed \"$name\"';
  }

  @override
  String get weatherUndo => 'Undo';

  @override
  String get weatherRefresh => 'Refresh';

  @override
  String get weatherSettings => 'Settings';

  @override
  String weatherFeelsLike(String temp) {
    return 'Feels like $temp';
  }

  @override
  String weatherMeasuredAt(String time, String station) {
    return 'Measured $time · $station';
  }

  @override
  String get weatherForecastValue => 'Forecast for this hour';

  @override
  String weatherUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get weatherOffline => 'Offline – showing saved data';

  @override
  String get weatherLoadFailed => 'Weather data could not be loaded.';

  @override
  String get weatherRetry => 'Retry';

  @override
  String get weatherHourly => 'Next 48 hours';

  @override
  String get weatherDaily => '10-day forecast';

  @override
  String get weatherDetails => 'Details';

  @override
  String get weatherTrend => '10-day trend';

  @override
  String get weatherNow => 'Now';

  @override
  String get weatherToday => 'Today';

  @override
  String get weatherTomorrow => 'Tomorrow';

  @override
  String get weatherTemperature => 'Temperature';

  @override
  String get weatherWind => 'Wind';

  @override
  String weatherGusts(String value) {
    return 'Gusts $value';
  }

  @override
  String get weatherHumidity => 'Humidity';

  @override
  String get weatherDewPoint => 'Dew point';

  @override
  String get weatherPressure => 'Pressure';

  @override
  String get weatherVisibility => 'Visibility';

  @override
  String get weatherCloudCover => 'Cloud cover';

  @override
  String get weatherPrecipitation => 'Precipitation';

  @override
  String weatherPrecipitation24h(String value) {
    return '$value in the last 24 h';
  }

  @override
  String get weatherPrecipitationProbability => 'Chance of rain';

  @override
  String get weatherSunshine => 'Sunshine';

  @override
  String weatherSunshineHours(String hours) {
    return '$hours h';
  }

  @override
  String get weatherSun => 'Sun';

  @override
  String get weatherSunrise => 'Sunrise';

  @override
  String get weatherSunset => 'Sunset';

  @override
  String weatherDaylight(String duration) {
    return '$duration of daylight';
  }

  @override
  String get weatherMoon => 'Moon';

  @override
  String get weatherMoonPhase0 => 'New moon';

  @override
  String get weatherMoonPhase1 => 'Waxing crescent';

  @override
  String get weatherMoonPhase2 => 'First quarter';

  @override
  String get weatherMoonPhase3 => 'Waxing gibbous';

  @override
  String get weatherMoonPhase4 => 'Full moon';

  @override
  String get weatherMoonPhase5 => 'Waning gibbous';

  @override
  String get weatherMoonPhase6 => 'Last quarter';

  @override
  String get weatherMoonPhase7 => 'Waning crescent';

  @override
  String get weatherCondClear => 'Clear';

  @override
  String get weatherCondMostlyClear => 'Mostly clear';

  @override
  String get weatherCondPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherCondCloudy => 'Mostly cloudy';

  @override
  String get weatherCondOvercast => 'Overcast';

  @override
  String get weatherCondFog => 'Fog';

  @override
  String get weatherCondDrizzle => 'Drizzle';

  @override
  String get weatherCondFreezingDrizzle => 'Freezing drizzle';

  @override
  String get weatherCondLightRain => 'Light rain';

  @override
  String get weatherCondRain => 'Rain';

  @override
  String get weatherCondHeavyRain => 'Heavy rain';

  @override
  String get weatherCondFreezingRain => 'Freezing rain';

  @override
  String get weatherCondSleet => 'Sleet';

  @override
  String get weatherCondLightSnow => 'Light snow';

  @override
  String get weatherCondSnow => 'Snow';

  @override
  String get weatherCondHeavySnow => 'Heavy snow';

  @override
  String get weatherCondHail => 'Hail';

  @override
  String get weatherCondRainShower => 'Rain showers';

  @override
  String get weatherCondSleetShower => 'Sleet showers';

  @override
  String get weatherCondSnowShower => 'Snow showers';

  @override
  String get weatherCondThunderstorm => 'Thunderstorm';

  @override
  String get weatherDir0 => 'N';

  @override
  String get weatherDir1 => 'NNE';

  @override
  String get weatherDir2 => 'NE';

  @override
  String get weatherDir3 => 'ENE';

  @override
  String get weatherDir4 => 'E';

  @override
  String get weatherDir5 => 'ESE';

  @override
  String get weatherDir6 => 'SE';

  @override
  String get weatherDir7 => 'SSE';

  @override
  String get weatherDir8 => 'S';

  @override
  String get weatherDir9 => 'SSW';

  @override
  String get weatherDir10 => 'SW';

  @override
  String get weatherDir11 => 'WSW';

  @override
  String get weatherDir12 => 'W';

  @override
  String get weatherDir13 => 'WNW';

  @override
  String get weatherDir14 => 'NW';

  @override
  String get weatherDir15 => 'NNW';

  @override
  String get weatherWarningLevel1 => 'Weather warning';

  @override
  String get weatherWarningLevel2 => 'Severe weather';

  @override
  String get weatherWarningLevel3 => 'Storm warning';

  @override
  String get weatherWarningLevel4 => 'Extreme weather';

  @override
  String weatherWarningFrom(String time) {
    return 'from $time';
  }

  @override
  String weatherWarningUntil(String time) {
    return 'until $time';
  }

  @override
  String get weatherWarningInstruction => 'What to do';

  @override
  String get weatherWarningNowcast => 'Short-term warning';

  @override
  String get weatherWarningSource => 'Source: Deutscher Wetterdienst';

  @override
  String weatherWarningsMore(int count) {
    return '+$count more';
  }

  @override
  String get weatherStationForecast => 'Forecast station';

  @override
  String get weatherStationObservation => 'Measuring station';

  @override
  String get weatherStationAuto => 'Automatic (nearest)';

  @override
  String weatherStationDistance(String distance, String elevation) {
    return '$distance km · $elevation m';
  }

  @override
  String weatherSourceForecast(String station) {
    return 'Forecast: $station';
  }

  @override
  String weatherSourceObservation(String station) {
    return 'Measurements: $station';
  }

  @override
  String get weatherSourceAttribution => 'Data: Deutscher Wetterdienst (DWD)';

  @override
  String get weatherUnits => 'Units';

  @override
  String get weatherAutoRefresh => 'Refresh while open';

  @override
  String get weatherRefreshOff => 'Off';

  @override
  String weatherRefreshMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get weatherNotifyLevel => 'Notify from';

  @override
  String get weatherNotifyLevelHint =>
      'Each choice counts from that level up. Notifications are for the default place; while the app is closed they need background updates.';

  @override
  String get weatherNotificationsBlocked =>
      'Notifications are turned off for ToolLab';

  @override
  String get weatherNotificationsAllow => 'Allow';

  @override
  String get weatherAnimatedIcons => 'Animated weather icons';

  @override
  String get weatherSettingsPlaces => 'Places';

  @override
  String get weatherDefaultPlaceHint =>
      'Opens first and is used for background updates and warnings';

  @override
  String get weatherDefaultPlaceFirst => 'First place in the list';

  @override
  String get weatherSettingsDisplay => 'Display';

  @override
  String get weatherSettingsWarnings => 'Warnings';

  @override
  String get weatherShowLevel => 'Show in the overview and widget from';

  @override
  String get weatherSettingsWidget => 'Home screen widget';

  @override
  String get weatherWidgetDetails => 'Extra details';

  @override
  String get weatherWidgetDetailsHint =>
      'Lines a wide widget shows beside the temperature when there is room.';

  @override
  String get weatherFeelsLikeLabel => 'Feels like';

  @override
  String get weatherMoveUp => 'Move up';

  @override
  String get weatherMoveDown => 'Move down';

  @override
  String get weatherOpenMap => 'Show on map';

  @override
  String get weatherSettingsBackground => 'Background updates';

  @override
  String get weatherSettingsBackgroundHint =>
      'Keeps the weather current while the app is closed. Android decides the exact time and bundles runs with other apps to save battery.';

  @override
  String get weatherBackgroundTask => 'Refresh weather';

  @override
  String get weatherBackgroundTaskHint => 'Loads only data that is out of date';

  @override
  String get weatherBackgroundScope => 'Places to refresh';

  @override
  String get weatherBackgroundScopeDefault => 'Default place';

  @override
  String get weatherBackgroundScopeAll => 'All places';

  @override
  String get weatherQuietHours => 'Pause at night';

  @override
  String get weatherQuietHoursHint => 'No background updates in this time';

  @override
  String get weatherQuietFrom => 'From';

  @override
  String get weatherQuietTo => 'Until';

  @override
  String get weatherWifiOnly => 'Only on Wi-Fi';

  @override
  String get weatherWifiOnlyHint => 'Saves mobile data';

  @override
  String get weatherBatteryNotLow => 'Pause when the battery is low';

  @override
  String get weatherBatteryNotLowHint =>
      'Waits until the battery has recovered';

  @override
  String get weatherSettingsRadar => 'Rain radar';

  @override
  String get weatherRadarBaseMap => 'Map';

  @override
  String get weatherRadarPanelSetting => 'Radar beside the forecast';

  @override
  String get weatherRadarPanelSettingHint =>
      'On wide screens instead of the preview card';

  @override
  String get weatherSettingsData => 'Data';

  @override
  String get weatherClearCache => 'Clear saved weather data';

  @override
  String get weatherClearCacheHint =>
      'Forecasts, measurements and radar maps load again; places stay';

  @override
  String get weatherCacheCleared => 'Saved weather data cleared';

  @override
  String get weatherHistory => 'History';

  @override
  String get weatherHistoryOpen => 'Open history';

  @override
  String get weatherHistoryDay => 'Day';

  @override
  String get weatherHistoryWeek => 'Week';

  @override
  String get weatherHistoryMonth => 'Month';

  @override
  String get weatherHistoryYear => 'Year';

  @override
  String get weatherHistoryPrevious => 'Previous period';

  @override
  String get weatherHistoryNext => 'Next period';

  @override
  String get weatherHistoryPickDate => 'Choose a date';

  @override
  String get weatherHistoryEmpty => 'No weather recorded for this period.';

  @override
  String get weatherHistoryStartsNow =>
      'History is recorded from now on with every update; background updates fill the gaps.';

  @override
  String get weatherHistoryLast7 => 'Last 7 days';

  @override
  String get weatherHistoryLowest => 'Lowest';

  @override
  String get weatherHistoryHighest => 'Highest';

  @override
  String get weatherHistoryAverage => 'Average';

  @override
  String get weatherHistoryRainDays => 'Rain days (≥ 1 mm)';

  @override
  String get weatherHistoryMaxGust => 'Strongest gust';

  @override
  String get weatherHistoryWarmestDay => 'Warmest day';

  @override
  String get weatherHistoryColdestDay => 'Coldest day';

  @override
  String get weatherHistoryWettestDay => 'Wettest day';

  @override
  String weatherHistoryCoverage(int recorded, int measured) {
    return '$recorded % of hours recorded · $measured % measured';
  }

  @override
  String weatherHistoryCompare(String year) {
    return 'Compared with $year';
  }

  @override
  String weatherHistoryWarmer(String value) {
    return '$value warmer on average';
  }

  @override
  String weatherHistoryColder(String value) {
    return '$value colder on average';
  }

  @override
  String get weatherHistorySameTemperature => 'Same average temperature';

  @override
  String weatherHistoryMoreRain(String value) {
    return '$value more precipitation';
  }

  @override
  String weatherHistoryLessRain(String value) {
    return '$value less precipitation';
  }

  @override
  String get weatherHistoryTemperatureChart =>
      'Temperature: low, average, high';

  @override
  String get weatherHistoryKeep => 'Keep history';

  @override
  String weatherHistoryKeepMonths(int months) {
    return '$months months';
  }

  @override
  String get weatherHistoryKeepForever => 'Forever';

  @override
  String weatherHistorySize(int count, String size) {
    return '$count hours stored, about $size';
  }

  @override
  String get weatherHistoryClear => 'Delete history';

  @override
  String get weatherHistoryClearHint =>
      'Deletes the recorded weather of all places';

  @override
  String get weatherHistoryCleared => 'History deleted';

  @override
  String get weatherLocationDenied => 'Location permission denied';

  @override
  String get weatherLocationOff => 'Location services are turned off';

  @override
  String get weatherLocationFailed => 'Location could not be determined';

  @override
  String get weatherLocationUnsupported =>
      'Location is not available on this device';

  @override
  String get weatherDayDetails => 'Hourly';

  @override
  String get weatherRadarTitle => 'Rain radar';

  @override
  String get weatherRadarOpen => 'Open rain radar';

  @override
  String get weatherRadarForecast => 'Forecast';

  @override
  String get weatherRadarObserved => 'Radar';

  @override
  String get weatherRadarNowLabel => 'Now';

  @override
  String weatherRadarInMinutes(int minutes) {
    return 'in $minutes min';
  }

  @override
  String weatherRadarMinutesAgo(int minutes) {
    return '$minutes min ago';
  }

  @override
  String weatherRadarRainIn(int minutes) {
    return 'Rain in about $minutes min';
  }

  @override
  String get weatherRadarRainNow => 'Raining now';

  @override
  String weatherRadarRainStops(int minutes) {
    return 'Rain eases in about $minutes min';
  }

  @override
  String get weatherRadarNoRain => 'No rain expected in the next 2 hours';

  @override
  String get weatherRadarLoadingShort => 'Loading radar…';

  @override
  String get weatherRadarNoRainNow => 'No rain right now';

  @override
  String get weatherRadarLayers => 'Map layers';

  @override
  String get weatherRadarBaseLight => 'Light';

  @override
  String get weatherRadarBaseDark => 'Dark';

  @override
  String get weatherRadarBaseSatellite => 'Satellite';

  @override
  String get weatherRadarLightning => 'Lightning';

  @override
  String get weatherRadarWarnings => 'Warnings';

  @override
  String get weatherRadarLegend => 'Legend';

  @override
  String get weatherRadarPlay => 'Play';

  @override
  String get weatherRadarPause => 'Pause';

  @override
  String get weatherRadarStepBack => '5 minutes back';

  @override
  String get weatherRadarStepForward => '5 minutes forward';

  @override
  String get weatherRadarSpeed => 'Playback speed';

  @override
  String weatherRadarLoading(int loaded, int total) {
    return 'Loading radar $loaded/$total';
  }

  @override
  String get weatherRadarUnavailable => 'Rain radar could not be loaded';

  @override
  String get weatherRadarCenter => 'Center on place';

  @override
  String get weatherRadarZoomIn => 'Zoom in';

  @override
  String get weatherRadarZoomOut => 'Zoom out';

  @override
  String get weatherRadarAttribution => 'Radar © Deutscher Wetterdienst';

  @override
  String get weatherRadarClose => 'Hide rain radar';

  @override
  String get depotTabSimulation => 'Retirement';

  @override
  String get depotSimNavInputs => 'Assumptions';

  @override
  String get depotSimNavResult => 'Result';

  @override
  String get depotSimNavChart => 'Course';

  @override
  String get depotSimNavStrategies => 'Strategies';

  @override
  String get depotSimNavDividends => 'Dividends';

  @override
  String get depotSimInputsTitle => 'Assumptions';

  @override
  String get depotSimInputsHint =>
      'Empty fields use the depot\'s figures. Amounts in today\'s money.';

  @override
  String get depotSimGroupPerson => 'You';

  @override
  String get depotSimGroupMoney => 'Money';

  @override
  String get depotSimGroupMarket => 'Market';

  @override
  String get depotSimGroupTax => 'Tax and goal';

  @override
  String get depotSimAge => 'Age today';

  @override
  String get depotSimRetireAge => 'Retire at';

  @override
  String get depotSimPensionAge => 'State pension at';

  @override
  String get depotSimEndAge => 'Plan until age';

  @override
  String get depotSimUnitYears => 'yrs';

  @override
  String depotSimUnitPerMonth(String currency) {
    return '$currency/mo';
  }

  @override
  String get depotSimExpenses => 'Spending';

  @override
  String get depotSimPension => 'Pension (net)';

  @override
  String get depotSimSavings => 'Savings';

  @override
  String get depotSimStartValue => 'Depot value';

  @override
  String get depotSimInflation => 'Inflation';

  @override
  String get depotSimDividendYield => 'Dividend yield';

  @override
  String get depotSimReturnAdjustment => 'Return adjustment';

  @override
  String get depotSimManualReturn => 'Return p.a.';

  @override
  String get depotSimManualVolatility => 'Volatility p.a.';

  @override
  String get depotSimTaxRate => 'Tax rate';

  @override
  String get depotSimPartialExemption => 'Partial exemption';

  @override
  String get depotSimTargetSuccess => 'Target success';

  @override
  String get depotSimSource => 'Returns from';

  @override
  String get depotSimSourceWorld => 'MSCI World';

  @override
  String get depotSimSourceSp500 => 'S&P 500';

  @override
  String get depotSimSourceDepot => 'My depot';

  @override
  String get depotSimSourceManual => 'Manual';

  @override
  String get depotSimSourceIndexHint =>
      'Random years from the index\'s monthly history since 1985 (price index in US dollars); the dividend yield is added on top.';

  @override
  String get depotSimSourceDepotHint =>
      'Random years from your own time-weighted monthly returns. Needs a long history to say much.';

  @override
  String get depotSimSourceManualHint =>
      'Yearly returns drawn from a log-normal distribution with the entered return and volatility.';

  @override
  String depotSimSuccess(int age) {
    return 'Money lasts (retiring at $age)';
  }

  @override
  String depotSimEarliestAge(String target) {
    return 'Earliest retirement at $target';
  }

  @override
  String get depotSimAtRetirement => 'Depot at retirement (median)';

  @override
  String get depotSimLastsUntil => 'Lasts at least until (worst 10 %)';

  @override
  String depotSimAgeValue(int age) {
    return 'age $age';
  }

  @override
  String depotSimAgeBeyond(int age) {
    return 'beyond $age';
  }

  @override
  String depotSimResultHint(int runs, String history) {
    return '$runs simulated lives$history. Values in today\'s money, after tax. A model, not a forecast.';
  }

  @override
  String depotSimHistoryYears(int years) {
    return ', drawn from $years years of history';
  }

  @override
  String depotSimShortHistory(int years) {
    return 'Your depot history covers only $years years, too short to stand for decades. Prefer an index.';
  }

  @override
  String get depotSimIndexFailed =>
      'The index history could not be loaded. Check the connection or choose your depot or manual returns.';

  @override
  String get depotSimNoHistory =>
      'Not enough monthly returns for a simulation yet.';

  @override
  String get depotSimChartTitle => 'Depot value by age';

  @override
  String get depotSimChartHint => 'Dashed lines: retirement and state pension.';

  @override
  String depotSimChartTooltip(int age, String low, String median, String high) {
    return 'Age $age: $low · $median · $high';
  }

  @override
  String get depotSimLegendOuter => '10–90 %';

  @override
  String get depotSimLegendInner => '25–75 %';

  @override
  String get depotSimLegendMedian => 'Median';

  @override
  String depotSimLegendExpected(String rate) {
    return 'Constant $rate p.a.';
  }

  @override
  String get depotSimStrategiesTitle => 'Withdrawal strategies';

  @override
  String get depotSimStrategyFixed => 'Fixed';

  @override
  String get depotSimStrategyGuardrails => 'Guardrails';

  @override
  String get depotSimRowSuccess => 'Money lasts';

  @override
  String get depotSimRowLastsUntil => 'Worst 10 % until';

  @override
  String depotSimRowMedianEnd(int age) {
    return 'Median at $age';
  }

  @override
  String get depotSimRowWorstSpending => 'Spending in bad times';

  @override
  String get depotSimStrategyFixedHint =>
      'Fixed: the planned spending every year, rising with inflation, whatever the market does.';

  @override
  String get depotSimStrategyGuardrailsHint =>
      'Guardrails: withdrawals drop by 10 % when they climb 20 % above the starting rate and recover when the depot does. Money lasts more often, at the cost of leaner years.';

  @override
  String get depotSimDividendsTitle => 'Living off dividends';

  @override
  String get depotSimDividendsNow => 'Net dividends today per month';

  @override
  String get depotSimDividendsCoverage => 'Share of the spending gap';

  @override
  String get depotSimDividendsAgeMedian => 'Cover the gap from (median)';

  @override
  String get depotSimDividendsAgeLate => 'Cover the gap from (9 in 10 runs)';

  @override
  String get depotSimDividendsHint =>
      'Keeps saving and reinvesting until net dividends pay spending minus pension, without selling a share. Uses the dividend yield above.';

  @override
  String get toolNameTrimz => 'Trimz';

  @override
  String get toolDescTrimz => 'Browse and watch AI-made series from trimz.tv';

  @override
  String get trimzRefresh => 'Refresh';

  @override
  String get trimzSearchHint => 'Search series';

  @override
  String get trimzSearchPrompt => 'Search by title or creator.';

  @override
  String trimzNoResults(String query) {
    return 'No series found for “$query”.';
  }

  @override
  String get trimzAllGenres => 'All';

  @override
  String get trimzContinueWatching => 'Continue watching';

  @override
  String get trimzMyList => 'My list';

  @override
  String get trimzLoadFailed =>
      'Could not load trimz.tv. Check your connection.';

  @override
  String get trimzEmpty => 'Nothing here yet.';

  @override
  String trimzEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String trimzViews(String views) {
    return '$views views';
  }

  @override
  String trimzEpisode(int number) {
    return 'Episode $number';
  }

  @override
  String trimzEpisodeOf(int number, int count) {
    return 'Episode $number of $count';
  }

  @override
  String trimzEpisodeTitle(String series, int number, int count) {
    return '$series · Episode $number/$count';
  }

  @override
  String trimzRuntimeHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String trimzRuntimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String trimzBy(String name) {
    return 'by $name';
  }

  @override
  String get trimzPlay => 'Play';

  @override
  String trimzContinueEpisode(int number) {
    return 'Continue episode $number';
  }

  @override
  String get trimzStartOver => 'Start over';

  @override
  String get trimzAddToList => 'Add to my list';

  @override
  String get trimzOnList => 'On my list';

  @override
  String get trimzWatched => 'Watched';

  @override
  String get trimzMarkWatched => 'Mark as watched';

  @override
  String get trimzMarkUnwatched => 'Mark as unwatched';

  @override
  String get trimzNoEpisodes => 'This series has no playable episodes.';

  @override
  String get trimzOpenOnWeb => 'Open on trimz.tv';

  @override
  String get trimzOpenFailed => 'Could not open the link';

  @override
  String get trimzRemoveFromContinue => 'Remove from Continue watching?';

  @override
  String get trimzSettingsPlayback => 'Playback';

  @override
  String get trimzAdaptiveStream => 'Adaptive streaming';

  @override
  String get trimzAdaptiveStreamSubtitle =>
      'Adjusts the quality to your connection. Off plays the original file in full quality, about 60 MB per minute.';

  @override
  String get trimzAutoplayNext => 'Play next episode automatically';

  @override
  String get trimzAutoplayNextSubtitle =>
      'Episodes run one after another like one long show';

  @override
  String get trimzPlayerSettings => 'Player settings';

  @override
  String get trimzPlayerSettingsSubtitle => 'Gestures, speed, resume and more';

  @override
  String get trimzSettingsCatalog => 'Catalog';

  @override
  String get trimzTranslatedTitles => 'Translated titles';

  @override
  String get trimzTranslatedTitlesSubtitle =>
      'Rows and titles in the app language where trimz.tv offers them';

  @override
  String get trimzSettingsData => 'Stored data';

  @override
  String get trimzClearHistory => 'Clear watch history';

  @override
  String get trimzClearHistorySubtitle => 'Forget where you left each series';

  @override
  String get trimzClearHistoryBody =>
      'Continue watching will be empty and every series starts at episode 1 again.';

  @override
  String get trimzClearList => 'Clear my list';

  @override
  String get trimzClearListBody => 'Removes every series from your list.';

  @override
  String get trimzCleared => 'Cleared';

  @override
  String get trimzAbout =>
      'The series come from trimz.tv, where its users make them with AI.';

  @override
  String get toolNameCaseLog => 'Case Log';

  @override
  String get toolDescCaseLog =>
      'Track ongoing correspondence, deadlines and evidence chronologically';

  @override
  String get caseLogSearchHint => 'Search cases, contacts, notes...';

  @override
  String get caseLogFilterAll => 'All';

  @override
  String get caseLogFilterActive => 'Active';

  @override
  String get caseLogStatusActionNeeded => 'My turn';

  @override
  String get caseLogStatusWaiting => 'Waiting';

  @override
  String get caseLogStatusDeadline => 'Deadline';

  @override
  String get caseLogStatusClosed => 'Closed';

  @override
  String get caseLogDirOutgoing => 'Sent';

  @override
  String get caseLogDirIncoming => 'Received';

  @override
  String get caseLogDirCall => 'Call / Meeting';

  @override
  String get caseLogDirNote => 'Note';

  @override
  String get caseLogChannelEmail => 'Email';

  @override
  String get caseLogChannelLetter => 'Letter';

  @override
  String get caseLogChannelPhone => 'Phone';

  @override
  String get caseLogChannelChat => 'Chat';

  @override
  String get caseLogChannelInPerson => 'In person';

  @override
  String get caseLogChannelOther => 'Other';

  @override
  String get caseLogNewCase => 'New case';

  @override
  String get caseLogEditCase => 'Edit case';

  @override
  String get caseLogDeleteCase => 'Delete case';

  @override
  String caseLogDeleteCaseConfirm(String title) {
    return 'Delete \"$title\" and all its log entries and attachments?';
  }

  @override
  String get caseLogEmptyTitle => 'No cases yet';

  @override
  String get caseLogEmptySubtitle =>
      'Log long-running issues like landlord defects, warranties or claims with a clear timeline and proof export.';

  @override
  String get caseLogSelectHint =>
      'Select a case to view its status and timeline';

  @override
  String get caseLogFieldTitle => 'Title';

  @override
  String get caseLogFieldTitleHint => 'e.g. Heating defect in bedroom';

  @override
  String get caseLogFieldCounterparty => 'Counterparty / Contact';

  @override
  String get caseLogFieldCounterpartyHint => 'e.g. Property management';

  @override
  String get caseLogFieldReference => 'Reference / Ticket ID';

  @override
  String get caseLogFieldReferenceHint => 'e.g. Ref. 2026-441';

  @override
  String get caseLogFieldStatus => 'Status';

  @override
  String get caseLogFieldSummary => 'Current status / Summary';

  @override
  String get caseLogFieldSummaryHint => 'Where things stand right now...';

  @override
  String get caseLogFieldNextStep => 'Next step';

  @override
  String get caseLogFieldNextStepHint =>
      'What happens next or if deadline expires...';

  @override
  String get caseLogFieldDeadline => 'Deadline';

  @override
  String get caseLogNoDeadline => 'No deadline';

  @override
  String caseLogDeadlineOverdue(String date) {
    return 'Overdue: $date';
  }

  @override
  String caseLogDeadlineDue(String date) {
    return 'Deadline: $date';
  }

  @override
  String get caseLogTimelineTitle => 'Chronological Log';

  @override
  String get caseLogTimelineEmpty =>
      'No entries yet. Add the first email, call or note.';

  @override
  String get caseLogAddEntry => 'Add entry';

  @override
  String get caseLogEditEntry => 'Edit entry';

  @override
  String get caseLogDeleteEntry => 'Delete entry';

  @override
  String get caseLogDeleteEntryConfirm =>
      'Delete this log entry and its attachments?';

  @override
  String get caseLogEntryDirection => 'Type';

  @override
  String get caseLogEntryChannel => 'Channel';

  @override
  String get caseLogEntryDate => 'Date & time';

  @override
  String get caseLogEntrySubject => 'Summary / Subject';

  @override
  String get caseLogEntrySubjectHint =>
      'e.g. Sent defect notice with 14-day deadline';

  @override
  String get caseLogEntryBody => 'Details / Quote';

  @override
  String get caseLogEntryBodyHint =>
      'Key points, pasted email text or call notes...';

  @override
  String get caseLogAttachments => 'Evidence / Attachments';

  @override
  String get caseLogAddFile => 'Add file';

  @override
  String get caseLogTakePhoto => 'Take photo';

  @override
  String caseLogAttachmentTooLarge(String limit) {
    return 'File exceeds $limit limit';
  }

  @override
  String get caseLogSortNewest => 'Newest first';

  @override
  String get caseLogSortOldest => 'Oldest first';

  @override
  String caseLogEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
      zero: 'No entries',
    );
    return '$_temp0';
  }

  @override
  String get caseLogExportPdf => 'Export PDF protocol';

  @override
  String get caseLogExportMarkdown => 'Export Markdown';

  @override
  String caseLogExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get caseLogTodoSection => 'Todo follow-up';

  @override
  String get caseLogTodoCreate => 'Create follow-up in Todo';

  @override
  String get caseLogTodoOpen => 'Open in Todo';

  @override
  String get caseLogTodoSyncDeadline => 'Sync deadline to Todo';

  @override
  String get caseLogTodoLinkedDone => 'Follow-up completed';

  @override
  String caseLogTodoLinkedDue(String date) {
    return 'Follow-up due $date';
  }

  @override
  String get caseLogTodoLinkedOpen => 'Linked follow-up open';

  @override
  String get caseLogTodoCreatedSnack => 'Follow-up added to Todo';

  @override
  String get caseLogTodoSyncedSnack => 'Deadline synced to Todo';

  @override
  String caseLogTodoPrefix(String title) {
    return 'Follow-up: $title';
  }

  @override
  String caseLogPdfGenerated(String date) {
    return 'Generated on $date';
  }

  @override
  String get caseLogTitleRequired => 'Please enter a title';

  @override
  String get caseLogMissing => 'Case not found';

  @override
  String get todoCaseSectionTitle => 'Case Log';

  @override
  String get todoCaseConvert => 'Convert to Case Log';

  @override
  String get todoCaseConvertSubtitle =>
      'Track correspondence, status and evidence chronologically';

  @override
  String get todoCaseOpen => 'Open case';

  @override
  String get todoCaseUnlink => 'Unlink';

  @override
  String get todoCaseConvertedSnack => 'Case created and linked';

  @override
  String get todoCaseBadge => 'Case';

  @override
  String get caseLogContacts => 'Contacts / Involved parties';

  @override
  String get caseLogAddContactHint =>
      'Add contact (e.g. Landlord, CC: Lawyer)...';

  @override
  String get caseLogAddContact => 'Add';

  @override
  String get caseLogEntryParticipants => 'Recipients / Involved (To, CC, From)';

  @override
  String get caseLogEntryParticipantsHint => 'Add recipient or CC...';

  @override
  String get caseLogLogNextStep => 'Log as entry';

  @override
  String get caseLogTodoAdd => 'Add Todo';

  @override
  String get caseLogTodoEmpty => 'No follow-up todos linked yet';

  @override
  String get caseLogMarkdownPreview => 'Preview';

  @override
  String get caseLogMarkdownEdit => 'Edit';

  @override
  String get caseLogToolbarQuote => 'Quote';

  @override
  String get caseLogImportTitle => 'Import from Markdown';

  @override
  String get caseLogImportMenu => 'Import Markdown';

  @override
  String get caseLogImportLoadFile => 'Load .md file';

  @override
  String get caseLogImportPaste => 'Paste clipboard';

  @override
  String get caseLogImportButton => 'Import case';

  @override
  String get caseLogImportInputLabel => 'Markdown content';

  @override
  String get caseLogImportInputHint =>
      'Paste Markdown with YAML frontmatter here or load a .md file...';

  @override
  String get caseLogImportPreviewTitle => 'Import preview';

  @override
  String get caseLogImportEmptyError => 'Paste or load Markdown content first.';

  @override
  String get caseLogImportNoTitleError =>
      'Missing title (set `title:` in YAML frontmatter or a `# Title` heading).';

  @override
  String caseLogImportSuccessSnack(String title, int count) {
    return 'Imported \"$title\" ($count entries)';
  }

  @override
  String get caseLogImportGuideTitle => 'Format & AI Prompt';

  @override
  String get caseLogImportGuideSubtitle =>
      'How to structure Markdown so all fields & timeline entries import cleanly';

  @override
  String get caseLogImportCopyPrompt => 'Copy AI prompt';

  @override
  String get caseLogImportPromptCopied => 'AI prompt copied to clipboard';

  @override
  String get caseLogImportAiPromptTitle => 'Ready-to-use AI prompt';

  @override
  String get caseLogImportFormatSummary =>
      'Start the file with YAML frontmatter (`---`) for title, status, contacts, reference, deadline, next_step and tags. Put the current status under `## Summary` and each chronological event under `## Timeline` as a `### YYYY-MM-DD HH:MM | direction | channel | subject` heading (optional `Participants: ...` line right below, then Markdown body).';

  @override
  String get caseLogFieldTags => 'Tags';

  @override
  String get caseLogAddTagHint => 'Add tag (e.g. housing, warranty)...';

  @override
  String caseLogDeleteAttachmentConfirm(String name) {
    return 'Delete attachment \"$name\"?';
  }

  @override
  String get caseLogNoMatches => 'No matching cases';

  @override
  String caseLogFileReadError(String error) {
    return 'Could not read file: $error';
  }

  @override
  String get caseLogAiContextCopy => 'Copy AI context';

  @override
  String get caseLogAiContextCopied =>
      'Case context & AI prompt copied to clipboard';

  @override
  String get caseLogAiContextSaveFile => 'Save AI context (.md)';

  @override
  String get caseLogAppendMenu => 'Append from Markdown';

  @override
  String get caseLogAppendTitle => 'Update case from Markdown';

  @override
  String get caseLogAppendButton => 'Apply update';

  @override
  String get caseLogAppendNothingError =>
      'No new entries or changed fields detected.';

  @override
  String caseLogAppendSuccessSnack(String title, int count) {
    return 'Updated \"$title\" (+$count new entries)';
  }

  @override
  String caseLogAppendDuplicatesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count existing entries skipped',
      one: '1 existing entry skipped',
    );
    return '$_temp0';
  }

  @override
  String caseLogAppendNewEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new entries',
      one: '1 new entry',
      zero: 'No new entries',
    );
    return '$_temp0';
  }

  @override
  String get caseLogAppendUpdateSummary => 'Update summary';

  @override
  String get caseLogAppendUpdateMeta =>
      'Update case metadata (status, deadline, next step, contacts/tags)';

  @override
  String get caseLogAppendGuideSubtitle =>
      'Paste new timeline entries or status updates from your AI chat to append to this case';

  @override
  String get caseLogAppendFormatSummary =>
      'Paste new `### YYYY-MM-DD HH:MM | direction | channel | subject` entries (with or without `## Timeline`). Optionally include YAML frontmatter (`status`, `deadline`, `next_step`, `contacts`, `tags`) or `## Summary` to update the case. Already existing entries are skipped automatically.';

  @override
  String get caseLogPdfAttachmentIndex => 'Attachment Index';

  @override
  String get caseLogPdfAttachmentCaseLevel => 'General case file';

  @override
  String get markdownPasteAsMarkdown => 'Paste Markdown';

  @override
  String get markdownPasteEmpty => 'Clipboard is empty';

  @override
  String get markdownRawSyntax => 'Markdown syntax';

  @override
  String get unsavedChangesTitle => 'Unsaved changes';

  @override
  String get unsavedChangesMessage =>
      'You have unsaved changes. Save before leaving?';

  @override
  String get unsavedChangesDiscard => 'Discard';

  @override
  String get unsavedChangesKeepEditing => 'Keep editing';

  @override
  String get toolNameFileHub => 'File Hub';

  @override
  String get toolDescFileHub =>
      'Open any file: hands it to the right tool or shows it itself';

  @override
  String get fileHubTypeLabel => 'Any file';

  @override
  String get fileHubDropTitle => 'Open files';

  @override
  String get fileHubDropSubtitle =>
      'Drop, pick or share files here — mail, archives, calendars, contacts, certificates and more';

  @override
  String get fileHubClearAll => 'Clear all';

  @override
  String get fileHubSettings => 'File Hub settings';

  @override
  String get fileHubOpenWith => 'Open with';

  @override
  String get fileHubBuiltInViewer => 'Built-in viewer';

  @override
  String fileHubSetDefault(String mime) {
    return 'Always open $mime with this';
  }

  @override
  String get fileHubClearDefault => 'Remove default';

  @override
  String get fileHubShare => 'Share';

  @override
  String get fileHubOpenExternally => 'Other app';

  @override
  String get fileHubSaveCopy => 'Save copy';

  @override
  String get fileHubRemove => 'Remove';

  @override
  String get fileHubCopy => 'Copy';

  @override
  String fileHubCopyFailed(String name) {
    return 'Could not read \"$name\"';
  }

  @override
  String get fileHubSize => 'Size';

  @override
  String get fileHubDeclaredType => 'Type';

  @override
  String get fileHubDetectedType => 'Detected from content';

  @override
  String get fileHubFrom => 'Taken from';

  @override
  String get fileHubSource => 'Source';

  @override
  String get fileHubSourceStream => 'Streamed, not copied';

  @override
  String get fileHubSourceLocal => 'Local file';

  @override
  String fileHubMimeMismatch(String mime) {
    return 'Name and content disagree: this looks like $mime';
  }

  @override
  String get fileHubComputeHash => 'Compute SHA-256';

  @override
  String fileHubParseFailed(String error) {
    return 'Could not read this file: $error';
  }

  @override
  String fileHubTooLarge(String size) {
    return 'Too large for the built-in viewer ($size). Open it with another tool.';
  }

  @override
  String get fileHubViewerEmail => 'Email';

  @override
  String get fileHubViewerArchive => 'Archive';

  @override
  String get fileHubViewerCalendar => 'Calendar';

  @override
  String get fileHubViewerContacts => 'Contacts';

  @override
  String get fileHubViewerCertificate => 'Certificate';

  @override
  String get fileHubViewerTrack => 'GPS track';

  @override
  String get fileHubViewerTable => 'Table';

  @override
  String get fileHubViewerJson => 'JSON tree';

  @override
  String get fileHubNoSubject => '(no subject)';

  @override
  String get fileHubMailFrom => 'From';

  @override
  String get fileHubMailTo => 'To';

  @override
  String get fileHubMailCc => 'Cc';

  @override
  String get fileHubMailReplyTo => 'Reply to';

  @override
  String get fileHubMailDate => 'Date';

  @override
  String get fileHubMailHtml => 'Formatted';

  @override
  String get fileHubMailText => 'Plain text';

  @override
  String get fileHubMailNoBody => 'This message has no text';

  @override
  String get fileHubMailHeaders => 'All headers';

  @override
  String fileHubAttachments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments',
      one: '1 attachment',
    );
    return '$_temp0';
  }

  @override
  String get fileHubRemoteImagesBlocked => 'Remote images are blocked';

  @override
  String get fileHubLoadImages => 'Load';

  @override
  String fileHubArchiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get fileHubArchivePassword => 'This archive needs a password';

  @override
  String get fileHubDecompressed => 'Decompressed file';

  @override
  String fileHubExtractFailed(String name) {
    return 'Could not extract \"$name\"';
  }

  @override
  String get fileHubFilter => 'Filter';

  @override
  String get fileHubCalendarEmpty => 'No events in this calendar';

  @override
  String get fileHubCalendarInvitation => 'Invitation';

  @override
  String get fileHubCalendarCancellation => 'Cancellation';

  @override
  String fileHubCalendarEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String get fileHubCalendarWhen => 'When';

  @override
  String get fileHubCalendarWhere => 'Where';

  @override
  String get fileHubCalendarOrganizer => 'Organizer';

  @override
  String fileHubCalendarAttendees(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attendees',
      one: '1 attendee',
    );
    return '$_temp0';
  }

  @override
  String get fileHubCalendarRepeats => 'Repeats';

  @override
  String get fileHubCalendarStatus => 'Status';

  @override
  String get fileHubCalendarDescription => 'Description';

  @override
  String get fileHubContactsEmpty => 'No contacts in this file';

  @override
  String get fileHubContactsUnnamed => 'Unnamed';

  @override
  String get fileHubContactsPhone => 'Phone';

  @override
  String get fileHubContactsEmail => 'Email';

  @override
  String get fileHubContactsAddress => 'Address';

  @override
  String get fileHubContactsBirthday => 'Birthday';

  @override
  String get fileHubContactsNote => 'Note';

  @override
  String get fileHubCertValid => 'Valid';

  @override
  String get fileHubCertExpired => 'Expired';

  @override
  String get fileHubCertNotYetValid => 'Not yet valid';

  @override
  String get fileHubCertSelfSigned => 'Self-signed';

  @override
  String get fileHubCertSubject => 'Subject';

  @override
  String get fileHubCertIssuer => 'Issuer';

  @override
  String get fileHubCertValidity => 'Valid';

  @override
  String get fileHubCertAltNames => 'Alternative names';

  @override
  String get fileHubCertKey => 'Public key';

  @override
  String get fileHubCertSignature => 'Signature';

  @override
  String get fileHubCertSerial => 'Serial number';

  @override
  String fileHubCertBlockHidden(String size) {
    return '$size, not displayed';
  }

  @override
  String get fileHubTrackEmpty => 'No track or waypoint in this file';

  @override
  String get fileHubTrackDistance => 'Distance';

  @override
  String get fileHubTrackDuration => 'Duration';

  @override
  String get fileHubTrackSpeed => 'Avg. speed';

  @override
  String get fileHubTrackElevation => 'Climb / descent';

  @override
  String get fileHubTrackPoints => 'Points';

  @override
  String get fileHubTableEmpty => 'This table is empty';

  @override
  String get fileHubTableHeaderRow => 'First row is header';

  @override
  String fileHubTableSummary(int rows, int columns, String delimiter) {
    return '$rows rows · $columns columns · separator $delimiter';
  }

  @override
  String get fileHubJsonExpandAll => 'Expand all';

  @override
  String get fileHubJsonCollapseAll => 'Collapse all';

  @override
  String get fileHubSettingsOpening => 'Opening';

  @override
  String get fileHubSettingsAutoOpen => 'Open with the default right away';

  @override
  String get fileHubSettingsAutoOpenHint =>
      'A single file with a starred default skips the hub page';

  @override
  String get fileHubSettingsRemoteImages => 'Load remote images in emails';

  @override
  String get fileHubSettingsRemoteImagesHint =>
      'Off keeps senders from seeing when you open a mail';

  @override
  String get fileHubSettingsDefaults => 'Defaults by type';

  @override
  String get fileHubSettingsDefaultsHint =>
      'Set with the star next to a handler';

  @override
  String get fileHubSettingsNoDefaults => 'No defaults yet';

  @override
  String get wifiHeatmapScan => 'Scan';

  @override
  String get wifiHeatmapToggleHeatmap => 'Toggle heatmap';

  @override
  String get wifiHeatmapClearSamples => 'Clear samples';

  @override
  String get wifiHeatmapAndroidOnly =>
      'WiFi scanning is only supported on Android.';

  @override
  String get wifiHeatmapSelectNetwork => 'Select network';

  @override
  String get wifiHeatmapTapCellToSample => 'Tap a cell to sample';

  @override
  String wifiHeatmapSamples(int count) {
    return 'Samples: $count';
  }

  @override
  String get wifiHeatmapSignalPoor => 'Poor';

  @override
  String get wifiHeatmapSignalFair => 'Fair';

  @override
  String get wifiHeatmapSignalGood => 'Good';

  @override
  String get compassSimulation => 'SIMULATION';

  @override
  String get compassSimulatedDemo => 'SIMULATED (DEMO)';

  @override
  String get compassActivateSensors => 'Activate Sensors';

  @override
  String get compassActivateSimulation => 'Activate Simulation';

  @override
  String get compassSwipeHint => 'Swipe horizontally on dial to turn';
}
