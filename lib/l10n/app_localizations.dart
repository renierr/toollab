import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// Title of the appearance settings page
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get settingsLanguageGerman;

  /// No description provided for @settingsCompactView.
  ///
  /// In en, this message translates to:
  /// **'Compact View'**
  String get settingsCompactView;

  /// No description provided for @settingsCompactViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smaller cards, more tools per row'**
  String get settingsCompactViewSubtitle;

  /// Setting that enables remote-control navigation for Android TV
  ///
  /// In en, this message translates to:
  /// **'TV Mode'**
  String get settingsTvMode;

  /// No description provided for @settingsTvModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Arrow keys leave input fields, focused items are outlined'**
  String get settingsTvModeSubtitle;

  /// No description provided for @settingsTvModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get settingsTvModeAuto;

  /// No description provided for @settingsTvModeOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsTvModeOn;

  /// No description provided for @settingsTvModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsTvModeOff;

  /// No description provided for @settingsSystemNotifications.
  ///
  /// In en, this message translates to:
  /// **'System Notifications'**
  String get settingsSystemNotifications;

  /// No description provided for @settingsSystemNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable or disable system notifications'**
  String get settingsSystemNotificationsSubtitle;

  /// No description provided for @settingsLowLatencyAudio.
  ///
  /// In en, this message translates to:
  /// **'Low Latency Audio'**
  String get settingsLowLatencyAudio;

  /// No description provided for @settingsLowLatencyAudioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allows faster audio response. Disable if screen recording has silent audio'**
  String get settingsLowLatencyAudioSubtitle;

  /// No description provided for @settingsSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get settingsSortBy;

  /// No description provided for @settingsSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get settingsSortRecent;

  /// No description provided for @settingsSortDefaultOrder.
  ///
  /// In en, this message translates to:
  /// **'Default order'**
  String get settingsSortDefaultOrder;

  /// No description provided for @settingsSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get settingsSortName;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @commonExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get commonExport;

  /// No description provided for @commonImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get commonImport;

  /// No description provided for @commonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonError;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get commonRename;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get commonReset;

  /// No description provided for @commonDecreaseTextSize.
  ///
  /// In en, this message translates to:
  /// **'Decrease text size'**
  String get commonDecreaseTextSize;

  /// No description provided for @commonIncreaseTextSize.
  ///
  /// In en, this message translates to:
  /// **'Increase text size'**
  String get commonIncreaseTextSize;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// No description provided for @commonOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// No description provided for @commonSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get commonHome;

  /// No description provided for @commonBrowseFiles.
  ///
  /// In en, this message translates to:
  /// **'Browse Files'**
  String get commonBrowseFiles;

  /// No description provided for @backgroundTaskOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get backgroundTaskOff;

  /// No description provided for @backgroundTaskEveryMinutes.
  ///
  /// In en, this message translates to:
  /// **'Every {minutes} minutes'**
  String backgroundTaskEveryMinutes(int minutes);

  /// No description provided for @backgroundTaskEveryHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Every hour} other{Every {hours} hours}}'**
  String backgroundTaskEveryHours(int hours);

  /// No description provided for @backgroundTaskEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get backgroundTaskEveryDay;

  /// No description provided for @backgroundTaskRunNow.
  ///
  /// In en, this message translates to:
  /// **'Run now'**
  String get backgroundTaskRunNow;

  /// No description provided for @backgroundTaskNeverRun.
  ///
  /// In en, this message translates to:
  /// **'Has not run yet'**
  String get backgroundTaskNeverRun;

  /// Result of the last background run. {detail} is a short technical summary reported by the task itself and stays untranslated.
  ///
  /// In en, this message translates to:
  /// **'Last run {when}: {detail}'**
  String backgroundTaskLastRun(String when, String detail);

  /// No description provided for @backgroundTaskDozeHint.
  ///
  /// In en, this message translates to:
  /// **'Android decides when a background run actually happens, so the interval is a limit, not a promise. In deep sleep a run can be hours late.'**
  String get backgroundTaskDozeHint;

  /// No description provided for @chipFailedToParseModule.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse module: {error}'**
  String chipFailedToParseModule(Object error);

  /// No description provided for @chipFailedToOpenSharedFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to open shared file: {error}'**
  String chipFailedToOpenSharedFile(Object error);

  /// No description provided for @chipUnsupportedAudioOpenedInternally.
  ///
  /// In en, this message translates to:
  /// **'Opened with the internal audio player'**
  String get chipUnsupportedAudioOpenedInternally;

  /// No description provided for @chipUnsupportedAudioFormat.
  ///
  /// In en, this message translates to:
  /// **'This audio format cannot be played on this device'**
  String get chipUnsupportedAudioFormat;

  /// No description provided for @chipAudioPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Audio playback failed: {error}'**
  String chipAudioPlaybackFailed(Object error);

  /// No description provided for @chipHideVisualizer.
  ///
  /// In en, this message translates to:
  /// **'Hide visualizer'**
  String get chipHideVisualizer;

  /// No description provided for @chipShowVisualizer.
  ///
  /// In en, this message translates to:
  /// **'Show visualizer'**
  String get chipShowVisualizer;

  /// No description provided for @chipLoadFiles.
  ///
  /// In en, this message translates to:
  /// **'Load files'**
  String get chipLoadFiles;

  /// No description provided for @chipModuleArchived.
  ///
  /// In en, this message translates to:
  /// **'Module archived'**
  String get chipModuleArchived;

  /// No description provided for @chipAlreadyInArchive.
  ///
  /// In en, this message translates to:
  /// **'Already in archive'**
  String get chipAlreadyInArchive;

  /// No description provided for @chipArchivedModuleNotFound.
  ///
  /// In en, this message translates to:
  /// **'Archived module not found'**
  String get chipArchivedModuleNotFound;

  /// No description provided for @chipModuleDataNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Module data not available'**
  String get chipModuleDataNotAvailable;

  /// No description provided for @chipDeleteModuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Module'**
  String get chipDeleteModuleTitle;

  /// No description provided for @chipDeleteModuleMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove this module from the archive?'**
  String get chipDeleteModuleMessage;

  /// No description provided for @chipSyncedResult.
  ///
  /// In en, this message translates to:
  /// **'Synced: {pulled} pulled, {pushed} pushed'**
  String chipSyncedResult(Object pulled, Object pushed);

  /// No description provided for @chipSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String chipSyncFailed(Object error);

  /// No description provided for @chipArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive ({count})'**
  String chipArchiveTitle(Object count);

  /// No description provided for @chipSyncTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get chipSyncTooltip;

  /// No description provided for @chipNoArchivedModules.
  ///
  /// In en, this message translates to:
  /// **'No archived modules'**
  String get chipNoArchivedModules;

  /// No description provided for @chipDownloadTooltip.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get chipDownloadTooltip;

  /// No description provided for @chipUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get chipUntitled;

  /// No description provided for @chipMetricChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get chipMetricChannels;

  /// No description provided for @chipMetricPatterns.
  ///
  /// In en, this message translates to:
  /// **'Patterns'**
  String get chipMetricPatterns;

  /// No description provided for @chipMetricOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get chipMetricOrders;

  /// No description provided for @chipMetricInstruments.
  ///
  /// In en, this message translates to:
  /// **'Instruments'**
  String get chipMetricInstruments;

  /// No description provided for @chipMetricBpm.
  ///
  /// In en, this message translates to:
  /// **'BPM'**
  String get chipMetricBpm;

  /// No description provided for @chipMetricSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get chipMetricSpeed;

  /// No description provided for @chipEmptyDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop a tracker module'**
  String get chipEmptyDropTitle;

  /// No description provided for @chipEmptyDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'MOD · XM · IT files'**
  String get chipEmptyDropSubtitle;

  /// No description provided for @chipEmptyTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Tracker module'**
  String get chipEmptyTypeLabel;

  /// No description provided for @chipNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Chiptune playback active'**
  String get chipNotificationTitle;

  /// No description provided for @chipNotificationText.
  ///
  /// In en, this message translates to:
  /// **'ToolLab keeps audio running in background'**
  String get chipNotificationText;

  /// No description provided for @treadmillNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Treadmill workout active'**
  String get treadmillNotificationTitle;

  /// No description provided for @treadmillNotificationText.
  ///
  /// In en, this message translates to:
  /// **'ToolLab keeps recording your session'**
  String get treadmillNotificationText;

  /// No description provided for @chipPauseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get chipPauseTooltip;

  /// No description provided for @chipPlayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get chipPlayTooltip;

  /// No description provided for @chipStopTooltip.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get chipStopTooltip;

  /// No description provided for @chipLoopingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Looping'**
  String get chipLoopingTooltip;

  /// No description provided for @chipLoopOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Loop off'**
  String get chipLoopOffTooltip;

  /// No description provided for @chipRandomTooltip.
  ///
  /// In en, this message translates to:
  /// **'Random tune from The Mod Archive'**
  String get chipRandomTooltip;

  /// No description provided for @chipNextRandomTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next random tune'**
  String get chipNextRandomTooltip;

  /// No description provided for @chipNextTrackTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next track'**
  String get chipNextTrackTooltip;

  /// No description provided for @chipMiniPlayerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get chipMiniPlayerTooltip;

  /// No description provided for @chipMiniOpenPlayer.
  ///
  /// In en, this message translates to:
  /// **'Open player'**
  String get chipMiniOpenPlayer;

  /// No description provided for @chipRandomMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Random tune'**
  String get chipRandomMenuTooltip;

  /// No description provided for @chipRandomSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get chipRandomSourceLabel;

  /// No description provided for @chipRandomSourceModArchive.
  ///
  /// In en, this message translates to:
  /// **'The Mod Archive'**
  String get chipRandomSourceModArchive;

  /// No description provided for @chipRandomSourceServer.
  ///
  /// In en, this message translates to:
  /// **'My collection (server)'**
  String get chipRandomSourceServer;

  /// No description provided for @chipServerRandomFailed.
  ///
  /// In en, this message translates to:
  /// **'Collection fetch failed: {error}'**
  String chipServerRandomFailed(Object error);

  /// No description provided for @chipPlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Playlist ({count})'**
  String chipPlaylistTitle(Object count);

  /// No description provided for @chipFolderTooltip.
  ///
  /// In en, this message translates to:
  /// **'Play folder'**
  String get chipFolderTooltip;

  /// No description provided for @chipFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No playable module files in this folder'**
  String get chipFolderEmpty;

  /// No description provided for @chipPlaylistNoSupported.
  ///
  /// In en, this message translates to:
  /// **'No supported module files selected'**
  String get chipPlaylistNoSupported;

  /// No description provided for @chipSelectOutputDevice.
  ///
  /// In en, this message translates to:
  /// **'Select Output Device'**
  String get chipSelectOutputDevice;

  /// No description provided for @chipTweaks.
  ///
  /// In en, this message translates to:
  /// **'Tweaks'**
  String get chipTweaks;

  /// No description provided for @chipInterpolation.
  ///
  /// In en, this message translates to:
  /// **'Interpolation'**
  String get chipInterpolation;

  /// No description provided for @chipInterpolationSinc.
  ///
  /// In en, this message translates to:
  /// **'Sinc (clearest)'**
  String get chipInterpolationSinc;

  /// No description provided for @chipInterpolationCubic.
  ///
  /// In en, this message translates to:
  /// **'Cubic (smooth)'**
  String get chipInterpolationCubic;

  /// No description provided for @chipInterpolationLinear.
  ///
  /// In en, this message translates to:
  /// **'Linear (bright)'**
  String get chipInterpolationLinear;

  /// No description provided for @chipInterpolationNone.
  ///
  /// In en, this message translates to:
  /// **'None (raw)'**
  String get chipInterpolationNone;

  /// No description provided for @chipPreAmp.
  ///
  /// In en, this message translates to:
  /// **'Pre-amp'**
  String get chipPreAmp;

  /// No description provided for @chipAmigaFilter.
  ///
  /// In en, this message translates to:
  /// **'Amiga filter'**
  String get chipAmigaFilter;

  /// No description provided for @chipAmigaFilterAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get chipAmigaFilterAuto;

  /// No description provided for @chipAmigaFilterOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get chipAmigaFilterOn;

  /// No description provided for @chipAmigaFilterOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get chipAmigaFilterOff;

  /// No description provided for @chipVolumeRamping.
  ///
  /// In en, this message translates to:
  /// **'Volume ramping'**
  String get chipVolumeRamping;

  /// No description provided for @chipRampOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get chipRampOff;

  /// No description provided for @chipRampFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get chipRampFast;

  /// No description provided for @chipRampSmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get chipRampSmooth;

  /// No description provided for @chipStereoSeparation.
  ///
  /// In en, this message translates to:
  /// **'Stereo separation'**
  String get chipStereoSeparation;

  /// No description provided for @chipDefaultDevice.
  ///
  /// In en, this message translates to:
  /// **'Default Device'**
  String get chipDefaultDevice;

  /// No description provided for @chipOutputDeviceChanged.
  ///
  /// In en, this message translates to:
  /// **'Output device changed to {name}'**
  String chipOutputDeviceChanged(Object name);

  /// No description provided for @chipRandomTitle.
  ///
  /// In en, this message translates to:
  /// **'Random Tune'**
  String get chipRandomTitle;

  /// No description provided for @chipRandomFetching.
  ///
  /// In en, this message translates to:
  /// **'Fetching a random tune from The Mod Archive…'**
  String get chipRandomFetching;

  /// No description provided for @chipRandomFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not fetch a random tune: {error}'**
  String chipRandomFetchFailed(Object error);

  /// No description provided for @chipRandomRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get chipRandomRetry;

  /// No description provided for @chipRandomShuffleAgain.
  ///
  /// In en, this message translates to:
  /// **'Shuffle again'**
  String get chipRandomShuffleAgain;

  /// No description provided for @chipRandomCredits.
  ///
  /// In en, this message translates to:
  /// **'Source: The Mod Archive — a free repository of tracker music. All rights belong to the original artists.'**
  String get chipRandomCredits;

  /// No description provided for @chipRandomSourceLink.
  ///
  /// In en, this message translates to:
  /// **'View module #{moduleId} on modarchive.org'**
  String chipRandomSourceLink(Object moduleId);

  /// No description provided for @chipMetricFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get chipMetricFormat;

  /// No description provided for @chipMetricGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get chipMetricGenre;

  /// No description provided for @chipMetricSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get chipMetricSize;

  /// No description provided for @chipMetricDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get chipMetricDuration;

  /// No description provided for @chipAudioFile.
  ///
  /// In en, this message translates to:
  /// **'Audio file'**
  String get chipAudioFile;

  /// No description provided for @chipStereoWidth.
  ///
  /// In en, this message translates to:
  /// **'Stereo Width'**
  String get chipStereoWidth;

  /// No description provided for @chipExportToWav.
  ///
  /// In en, this message translates to:
  /// **'Export to WAV'**
  String get chipExportToWav;

  /// No description provided for @chipExportingToWav.
  ///
  /// In en, this message translates to:
  /// **'Exporting to WAV…'**
  String get chipExportingToWav;

  /// No description provided for @chipExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'WAV file exported successfully'**
  String get chipExportSuccess;

  /// No description provided for @chipExportFailed.
  ///
  /// In en, this message translates to:
  /// **'WAV export failed: {error}'**
  String chipExportFailed(String error);

  /// No description provided for @coreNoToolsFoundToOpen.
  ///
  /// In en, this message translates to:
  /// **'No tools found to open \"{name}\"'**
  String coreNoToolsFoundToOpen(String name);

  /// No description provided for @coreAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get coreAboutTitle;

  /// No description provided for @coreAboutVersion.
  ///
  /// In en, this message translates to:
  /// **'v{version}'**
  String coreAboutVersion(String version);

  /// No description provided for @coreAboutDescription.
  ///
  /// In en, this message translates to:
  /// **'ToolLab is a collection of utility tools for your device. It includes sensors, calculator, device information, NFC tag reading/writing, PDF viewing, note taking, and more — all in one app.'**
  String get coreAboutDescription;

  /// No description provided for @coreAboutDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get coreAboutDisclaimer;

  /// No description provided for @coreAboutDisclaimerText.
  ///
  /// In en, this message translates to:
  /// **'This app is provided \"as is\" without warranty of any kind. The developer shall not be held liable for any damages, data loss, or issues arising from the use of this software.'**
  String get coreAboutDisclaimerText;

  /// No description provided for @coreAboutThirdPartyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-Party Licenses'**
  String get coreAboutThirdPartyLicenses;

  /// No description provided for @coreMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Settings'**
  String get coreMaintenanceTitle;

  /// No description provided for @coreDatabaseExportedAndroid.
  ///
  /// In en, this message translates to:
  /// **'Database exported to Downloads folder successfully.'**
  String get coreDatabaseExportedAndroid;

  /// No description provided for @coreDatabaseExportedGeneral.
  ///
  /// In en, this message translates to:
  /// **'Database exported to {path} successfully.'**
  String coreDatabaseExportedGeneral(String path);

  /// No description provided for @coreDatabaseExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Database export failed: {error}'**
  String coreDatabaseExportFailed(String error);

  /// No description provided for @coreSettingsExportedAndroid.
  ///
  /// In en, this message translates to:
  /// **'Settings exported to Downloads folder successfully.'**
  String get coreSettingsExportedAndroid;

  /// No description provided for @coreSettingsExportedGeneral.
  ///
  /// In en, this message translates to:
  /// **'Settings exported to {path} successfully.'**
  String coreSettingsExportedGeneral(String path);

  /// No description provided for @coreSettingsExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Settings export failed: {error}'**
  String coreSettingsExportFailed(String error);

  /// No description provided for @coreDangerZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get coreDangerZoneTitle;

  /// No description provided for @coreDatabaseImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import Database (.db)'**
  String get coreDatabaseImportButton;

  /// No description provided for @coreDatabaseImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore a previously exported database. This permanently overwrites all current tool data and settings. This cannot be undone.'**
  String get coreDatabaseImportDescription;

  /// No description provided for @coreDatabaseImportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Database?'**
  String get coreDatabaseImportConfirmTitle;

  /// No description provided for @coreDatabaseImportConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently overwrite all current data and settings with the contents of the selected backup, and the app will reload. This action cannot be undone.'**
  String get coreDatabaseImportConfirmMessage;

  /// No description provided for @coreDatabaseImportInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid or incompatible database file: {error}'**
  String coreDatabaseImportInvalid(String error);

  /// No description provided for @coreDatabaseImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Database imported successfully. Your data and settings have been restored.'**
  String get coreDatabaseImportSuccess;

  /// No description provided for @coreDatabaseImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Database import failed: {error}'**
  String coreDatabaseImportFailed(String error);

  /// No description provided for @coreDatabaseSize.
  ///
  /// In en, this message translates to:
  /// **'Current database size: {size}'**
  String coreDatabaseSize(String size);

  /// No description provided for @coreDatabaseSizeLoading.
  ///
  /// In en, this message translates to:
  /// **'Current database size: Loading...'**
  String get coreDatabaseSizeLoading;

  /// No description provided for @coreTempFilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Temp Files'**
  String get coreTempFilesTitle;

  /// No description provided for @coreTempFilesUsage.
  ///
  /// In en, this message translates to:
  /// **'{count} file(s) using {size}'**
  String coreTempFilesUsage(int count, String size);

  /// No description provided for @coreTempFilesCleanUp.
  ///
  /// In en, this message translates to:
  /// **'Clean Up Temp Files'**
  String get coreTempFilesCleanUp;

  /// No description provided for @coreTempFilesCleanedUp.
  ///
  /// In en, this message translates to:
  /// **'Temp files cleaned up'**
  String get coreTempFilesCleanedUp;

  /// No description provided for @coreStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Storage Usage'**
  String get coreStorageTitle;

  /// No description provided for @coreStorageDescription.
  ///
  /// In en, this message translates to:
  /// **'What the app stores on this device, largest first. Tap a folder to see what is inside.'**
  String get coreStorageDescription;

  /// No description provided for @coreStorageLoading.
  ///
  /// In en, this message translates to:
  /// **'Measuring storage...'**
  String get coreStorageLoading;

  /// No description provided for @coreStorageTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {size}'**
  String coreStorageTotal(String size);

  /// No description provided for @coreStorageFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String coreStorageFiles(int count);

  /// No description provided for @coreStorageEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty.'**
  String get coreStorageEmpty;

  /// No description provided for @coreStorageRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get coreStorageRefresh;

  /// No description provided for @coreStorageRootAppData.
  ///
  /// In en, this message translates to:
  /// **'App data'**
  String get coreStorageRootAppData;

  /// No description provided for @coreStorageRootExternal.
  ///
  /// In en, this message translates to:
  /// **'External app data'**
  String get coreStorageRootExternal;

  /// No description provided for @coreStorageRootSupport.
  ///
  /// In en, this message translates to:
  /// **'App support'**
  String get coreStorageRootSupport;

  /// No description provided for @coreStorageRootCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get coreStorageRootCache;

  /// No description provided for @coreStorageRootTemp.
  ///
  /// In en, this message translates to:
  /// **'Temp files'**
  String get coreStorageRootTemp;

  /// No description provided for @coreStorageHintDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents: recordings and files saved by tools'**
  String get coreStorageHintDocuments;

  /// No description provided for @coreStorageHintAppFiles.
  ///
  /// In en, this message translates to:
  /// **'App files: database and tool data'**
  String get coreStorageHintAppFiles;

  /// No description provided for @coreStorageHintCache.
  ///
  /// In en, this message translates to:
  /// **'Cache: safe to clear'**
  String get coreStorageHintCache;

  /// No description provided for @coreStorageHintCodeCache.
  ///
  /// In en, this message translates to:
  /// **'Compiled code cache'**
  String get coreStorageHintCodeCache;

  /// No description provided for @coreStorageHintDatabases.
  ///
  /// In en, this message translates to:
  /// **'System databases'**
  String get coreStorageHintDatabases;

  /// No description provided for @coreStorageHintPrefs.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get coreStorageHintPrefs;

  /// No description provided for @coreStorageHintWebView.
  ///
  /// In en, this message translates to:
  /// **'Web view data: logins, cookies, site cache'**
  String get coreStorageHintWebView;

  /// No description provided for @coreShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tool Shortcuts'**
  String get coreShortcutsTitle;

  /// No description provided for @coreShortcutsDirectAccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pin a home screen shortcut or show a separate app drawer icon. A shortcut opens the app straight inside that tool.'**
  String get coreShortcutsDirectAccessSubtitle;

  /// No description provided for @coreShortcutsAndroidRequired.
  ///
  /// In en, this message translates to:
  /// **'Android is required to pin native shortcuts or toggle app drawer icons. Toggles persist locally, but no native icons are changed.'**
  String get coreShortcutsAndroidRequired;

  /// No description provided for @coreShortcutsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Filter tools'**
  String get coreShortcutsSearchHint;

  /// No description provided for @coreShortcutsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get coreShortcutsFilterAll;

  /// No description provided for @coreShortcutsFilterHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Home screen'**
  String get coreShortcutsFilterHomeScreen;

  /// No description provided for @coreShortcutsFilterDrawer.
  ///
  /// In en, this message translates to:
  /// **'App drawer'**
  String get coreShortcutsFilterDrawer;

  /// No description provided for @coreShortcutsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No tools match this filter'**
  String get coreShortcutsNoMatches;

  /// No description provided for @coreShortcutsPinTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add home screen shortcut'**
  String get coreShortcutsPinTooltip;

  /// No description provided for @coreShortcutsPinnedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shortcut requested'**
  String get coreShortcutsPinnedTooltip;

  /// No description provided for @coreShortcutsDrawerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show app drawer icon'**
  String get coreShortcutsDrawerTooltip;

  /// No description provided for @coreShortcutsPinFailed.
  ///
  /// In en, this message translates to:
  /// **'This launcher does not support pinned shortcuts'**
  String get coreShortcutsPinFailed;

  /// No description provided for @coreShortcutsPinRequested.
  ///
  /// In en, this message translates to:
  /// **'Shortcut requested for {name}! Accept system dialog.'**
  String coreShortcutsPinRequested(String name);

  /// No description provided for @coreShortcutsDrawerDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled App Drawer icon for {name}'**
  String coreShortcutsDrawerDisabled(String name);

  /// No description provided for @coreShortcutsDrawerEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled App Drawer icon for {name} (Updates in a few seconds).'**
  String coreShortcutsDrawerEnabled(String name);

  /// No description provided for @coreSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud Synchronization'**
  String get coreSyncTitle;

  /// No description provided for @coreSyncAcrossDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync data across devices'**
  String get coreSyncAcrossDevicesTitle;

  /// No description provided for @coreSyncAcrossDevicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enabling cloud sync lets you back up your tools data and sync seamlessly to a centralized server.'**
  String get coreSyncAcrossDevicesSubtitle;

  /// No description provided for @coreSyncEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Synchronization'**
  String get coreSyncEnableTitle;

  /// No description provided for @coreSyncActive.
  ///
  /// In en, this message translates to:
  /// **'Syncing active'**
  String get coreSyncActive;

  /// No description provided for @coreSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Syncing disabled'**
  String get coreSyncDisabled;

  /// No description provided for @coreSyncStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Statistics'**
  String get coreSyncStatsTitle;

  /// No description provided for @coreSyncStatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What the backend is storing, per tool'**
  String get coreSyncStatsSubtitle;

  /// No description provided for @coreSyncStatsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get coreSyncStatsRefresh;

  /// No description provided for @coreSyncStatsItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get coreSyncStatsItems;

  /// No description provided for @coreSyncStatsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Tombstones'**
  String get coreSyncStatsDeleted;

  /// No description provided for @coreSyncStatsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get coreSyncStatsData;

  /// No description provided for @coreSyncStatsTotalSize.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get coreSyncStatsTotalSize;

  /// No description provided for @coreSyncStatsEmpty.
  ///
  /// In en, this message translates to:
  /// **'The server is not storing anything yet.'**
  String get coreSyncStatsEmpty;

  /// No description provided for @coreSyncStatsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not report statistics. Update the backend to a version that provides /api/sync/stats.'**
  String get coreSyncStatsUnsupported;

  /// No description provided for @coreSyncStatsBinary.
  ///
  /// In en, this message translates to:
  /// **'Binary ({count})'**
  String coreSyncStatsBinary(int count);

  /// No description provided for @coreSyncStatsTotals.
  ///
  /// In en, this message translates to:
  /// **'{count} tools on the server'**
  String coreSyncStatsTotals(int count);

  /// No description provided for @coreSyncToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools to Synchronize'**
  String get coreSyncToolsTitle;

  /// No description provided for @coreSyncToolsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which tools take part. New tools start switched on.'**
  String get coreSyncToolsSubtitle;

  /// No description provided for @coreSyncToolsDisabledHint.
  ///
  /// In en, this message translates to:
  /// **'A switched-off tool stops syncing but keeps its data on the server.'**
  String get coreSyncToolsDisabledHint;

  /// No description provided for @coreSyncToolDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sync is switched off for this tool in the sync settings.'**
  String get coreSyncToolDisabled;

  /// No description provided for @coreSyncBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background Sync'**
  String get coreSyncBackgroundTitle;

  /// No description provided for @coreSyncBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How often a full sync of all enabled tools runs in the background while the app is closed.'**
  String get coreSyncBackgroundSubtitle;

  /// No description provided for @coreSyncServerCredentials.
  ///
  /// In en, this message translates to:
  /// **'Server Credentials'**
  String get coreSyncServerCredentials;

  /// No description provided for @coreSyncServerBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'Server Base URL'**
  String get coreSyncServerBaseUrl;

  /// No description provided for @coreSyncServerUrlRequired.
  ///
  /// In en, this message translates to:
  /// **'Server URL is required when sync is enabled'**
  String get coreSyncServerUrlRequired;

  /// No description provided for @coreSyncUserId.
  ///
  /// In en, this message translates to:
  /// **'User ID (Optional)'**
  String get coreSyncUserId;

  /// No description provided for @coreSyncUserIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your username or user ID (optional)'**
  String get coreSyncUserIdHint;

  /// No description provided for @coreSyncStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Status'**
  String get coreSyncStatusTitle;

  /// No description provided for @coreSyncNeverSynced.
  ///
  /// In en, this message translates to:
  /// **'Never synced'**
  String get coreSyncNeverSynced;

  /// No description provided for @coreSyncLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced: {dateTime}'**
  String coreSyncLastSynced(String dateTime);

  /// No description provided for @coreSyncSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get coreSyncSyncing;

  /// No description provided for @coreSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get coreSyncNow;

  /// No description provided for @coreSyncCompleted.
  ///
  /// In en, this message translates to:
  /// **'Sync completed. Pulled: {pulled}, Pushed: {pushed}, Deleted: {deleted}.'**
  String coreSyncCompleted(String pulled, String pushed, String deleted);

  /// No description provided for @coreSyncFailedNoUrl.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. Server URL is empty.'**
  String get coreSyncFailedNoUrl;

  /// No description provided for @coreSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String coreSyncFailed(String error);

  /// No description provided for @coreSyncSaveConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Save Configuration'**
  String get coreSyncSaveConfiguration;

  /// No description provided for @coreSyncSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved successfully'**
  String get coreSyncSettingsSaved;

  /// No description provided for @coreSyncSettingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save settings: {error}'**
  String coreSyncSettingsSaveFailed(String error);

  /// No description provided for @coreOverviewSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tools...'**
  String get coreOverviewSearchHint;

  /// No description provided for @coreOverviewNoToolsFound.
  ///
  /// In en, this message translates to:
  /// **'No tools found'**
  String get coreOverviewNoToolsFound;

  /// No description provided for @coreSettingsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview Settings'**
  String get coreSettingsDialogTitle;

  /// No description provided for @coreSettingsDialogSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Backup and sync tool data to the cloud'**
  String get coreSettingsDialogSyncSubtitle;

  /// No description provided for @coreSettingsDialogMaintenanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download database backups and settings JSON'**
  String get coreSettingsDialogMaintenanceSubtitle;

  /// No description provided for @coreSettingsDialogShortcutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pin shortcuts or manage app drawer icons'**
  String get coreSettingsDialogShortcutsSubtitle;

  /// No description provided for @coreSettingsDialogOpenWithSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage default tool associations for shared files'**
  String get coreSettingsDialogOpenWithSubtitle;

  /// No description provided for @coreSettingsDialogAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme, compact view, notifications, sorting'**
  String get coreSettingsDialogAppearanceSubtitle;

  /// No description provided for @coreSettingsDialogAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Version, licenses, and app info'**
  String get coreSettingsDialogAboutSubtitle;

  /// No description provided for @coreOpenWithDefaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open with Defaults'**
  String get coreOpenWithDefaultsTitle;

  /// No description provided for @coreOpenWithResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset All Defaults?'**
  String get coreOpenWithResetTitle;

  /// No description provided for @coreOpenWithResetContent.
  ///
  /// In en, this message translates to:
  /// **'This will clear all \"always open with\" associations. The chooser dialog will appear next time you open a shared file.'**
  String get coreOpenWithResetContent;

  /// No description provided for @coreOpenWithNoDefaults.
  ///
  /// In en, this message translates to:
  /// **'No default associations set.'**
  String get coreOpenWithNoDefaults;

  /// No description provided for @coreOpenWithAssociationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Default tool associations for shared files:'**
  String get coreOpenWithAssociationsLabel;

  /// No description provided for @coreOpenWithResetButton.
  ///
  /// In en, this message translates to:
  /// **'Reset All Defaults'**
  String get coreOpenWithResetButton;

  /// No description provided for @coreOpenWithResetting.
  ///
  /// In en, this message translates to:
  /// **'Resetting...'**
  String get coreOpenWithResetting;

  /// No description provided for @coreOpenWithCleared.
  ///
  /// In en, this message translates to:
  /// **'Default associations cleared'**
  String get coreOpenWithCleared;

  /// No description provided for @emfStartScanning.
  ///
  /// In en, this message translates to:
  /// **'START SCANNING'**
  String get emfStartScanning;

  /// No description provided for @emfStopScanning.
  ///
  /// In en, this message translates to:
  /// **'STOP SCANNING'**
  String get emfStopScanning;

  /// No description provided for @emfAudioTick.
  ///
  /// In en, this message translates to:
  /// **'AUDIO TICK'**
  String get emfAudioTick;

  /// No description provided for @emfScreenOn.
  ///
  /// In en, this message translates to:
  /// **'SCREEN ON'**
  String get emfScreenOn;

  /// No description provided for @emfCableTriggerThreshold.
  ///
  /// In en, this message translates to:
  /// **'CABLE TRIGGER THRESHOLD'**
  String get emfCableTriggerThreshold;

  /// No description provided for @emfScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'EMF SCANNER'**
  String get emfScannerTitle;

  /// No description provided for @emfPro.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get emfPro;

  /// No description provided for @emfWallCurrentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'WALL CURRENT & CURRENT LOCATOR'**
  String get emfWallCurrentSubtitle;

  /// No description provided for @emfSimulator.
  ///
  /// In en, this message translates to:
  /// **'SIMULATOR'**
  String get emfSimulator;

  /// No description provided for @emfHardwareSensor.
  ///
  /// In en, this message translates to:
  /// **'HARDWARE SENSOR'**
  String get emfHardwareSensor;

  /// No description provided for @emfOpenVirtualSensorToolbox.
  ///
  /// In en, this message translates to:
  /// **'OPEN VIRTUAL SENSOR TOOLBOX (DEVELOPER)'**
  String get emfOpenVirtualSensorToolbox;

  /// No description provided for @emfDeveloperSimulationLab.
  ///
  /// In en, this message translates to:
  /// **'🛠️ DEVELOPER SIMULATION LAB'**
  String get emfDeveloperSimulationLab;

  /// No description provided for @emfExitSim.
  ///
  /// In en, this message translates to:
  /// **'EXIT SIM'**
  String get emfExitSim;

  /// No description provided for @emfSelectFieldScenarioPreset.
  ///
  /// In en, this message translates to:
  /// **'SELECT FIELD SCENARIO PRESET'**
  String get emfSelectFieldScenarioPreset;

  /// No description provided for @emfPresetEarthNormal.
  ///
  /// In en, this message translates to:
  /// **'Earth Normal'**
  String get emfPresetEarthNormal;

  /// No description provided for @emfPresetMainsWire.
  ///
  /// In en, this message translates to:
  /// **'Mains Wire (AC)'**
  String get emfPresetMainsWire;

  /// No description provided for @emfPresetMagnetProximity.
  ///
  /// In en, this message translates to:
  /// **'Magnet Proximity'**
  String get emfPresetMagnetProximity;

  /// No description provided for @emfPresetWalkDrift.
  ///
  /// In en, this message translates to:
  /// **'Walk Drift (Drift)'**
  String get emfPresetWalkDrift;

  /// No description provided for @emfManualVectorAdjustments.
  ///
  /// In en, this message translates to:
  /// **'MANUAL X, Y, Z VECTOR ADJUSTMENTS'**
  String get emfManualVectorAdjustments;

  /// No description provided for @emfManualActive.
  ///
  /// In en, this message translates to:
  /// **'MANUAL ACTIVE'**
  String get emfManualActive;

  /// No description provided for @emfXOffset.
  ///
  /// In en, this message translates to:
  /// **'X Offset'**
  String get emfXOffset;

  /// No description provided for @emfYOffset.
  ///
  /// In en, this message translates to:
  /// **'Y Offset'**
  String get emfYOffset;

  /// No description provided for @emfZOffset.
  ///
  /// In en, this message translates to:
  /// **'Z Offset'**
  String get emfZOffset;

  /// No description provided for @emfThreeAxisVectorReadout.
  ///
  /// In en, this message translates to:
  /// **'3-AXIS VECTOR READOUT'**
  String get emfThreeAxisVectorReadout;

  /// No description provided for @emfLiveSensors.
  ///
  /// In en, this message translates to:
  /// **'LIVE SENSORS'**
  String get emfLiveSensors;

  /// No description provided for @emfPaused.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get emfPaused;

  /// No description provided for @fastDropPastingText.
  ///
  /// In en, this message translates to:
  /// **'Pasting text from clipboard...'**
  String get fastDropPastingText;

  /// No description provided for @fastDropPastingImage.
  ///
  /// In en, this message translates to:
  /// **'Pasting image from clipboard...'**
  String get fastDropPastingImage;

  /// No description provided for @fastDropClipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'No text or image content found in clipboard'**
  String get fastDropClipboardEmpty;

  /// No description provided for @fastDropUploadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Uploaded successfully!'**
  String get fastDropUploadedSuccessfully;

  /// No description provided for @fastDropUploadingFiles.
  ///
  /// In en, this message translates to:
  /// **'Uploading {count} files...'**
  String fastDropUploadingFiles(int count);

  /// No description provided for @fastDropUploadingFileProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading {current} of {total}: {name}...'**
  String fastDropUploadingFileProgress(int current, int total, String name);

  /// No description provided for @fastDropSharedFilesUploaded.
  ///
  /// In en, this message translates to:
  /// **'Shared files uploaded successfully!'**
  String get fastDropSharedFilesUploaded;

  /// No description provided for @fastDropDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Drop'**
  String get fastDropDeleteTitle;

  /// No description provided for @fastDropDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{filename}\"?'**
  String fastDropDeleteMessage(String filename);

  /// No description provided for @fastDropDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Deleted successfully'**
  String get fastDropDeletedSuccessfully;

  /// No description provided for @fastDropDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete drop: {error}'**
  String fastDropDeleteFailed(String error);

  /// No description provided for @fastDropDownloadingFile.
  ///
  /// In en, this message translates to:
  /// **'Downloading {filename}...'**
  String fastDropDownloadingFile(String filename);

  /// No description provided for @fastDropDownloadingFileToOpen.
  ///
  /// In en, this message translates to:
  /// **'Downloading {filename} to open...'**
  String fastDropDownloadingFileToOpen(String filename);

  /// No description provided for @fastDropDescriptionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Description updated'**
  String get fastDropDescriptionUpdated;

  /// No description provided for @fastDropRetentionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Retention updated'**
  String get fastDropRetentionUpdated;

  /// No description provided for @fastDropRetentionPeriod.
  ///
  /// In en, this message translates to:
  /// **'Retention Period'**
  String get fastDropRetentionPeriod;

  /// No description provided for @fastDropRetention1Hour.
  ///
  /// In en, this message translates to:
  /// **'1 hr'**
  String get fastDropRetention1Hour;

  /// No description provided for @fastDropRetention8Hours.
  ///
  /// In en, this message translates to:
  /// **'8 hrs'**
  String get fastDropRetention8Hours;

  /// No description provided for @fastDropRetention24Hours.
  ///
  /// In en, this message translates to:
  /// **'24 hrs'**
  String get fastDropRetention24Hours;

  /// No description provided for @fastDropRetention7Days.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get fastDropRetention7Days;

  /// No description provided for @fastDropRetentionIndefinite.
  ///
  /// In en, this message translates to:
  /// **'Indefinite'**
  String get fastDropRetentionIndefinite;

  /// No description provided for @fastDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast Drop'**
  String get fastDropTitle;

  /// No description provided for @fastDropStatusOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get fastDropStatusOnline;

  /// No description provided for @fastDropStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get fastDropStatusOffline;

  /// No description provided for @fastDropStatusSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sync Disabled'**
  String get fastDropStatusSyncDisabled;

  /// No description provided for @fastDropStatusNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not Configured'**
  String get fastDropStatusNotConfigured;

  /// No description provided for @fastDropRefreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh List'**
  String get fastDropRefreshList;

  /// No description provided for @fastDropProgressUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get fastDropProgressUploading;

  /// No description provided for @fastDropProgressDetails.
  ///
  /// In en, this message translates to:
  /// **'{transferred} / {total} ({speed} MB/s, {seconds}s)'**
  String fastDropProgressDetails(
    String transferred,
    String total,
    String speed,
    String seconds,
  );

  /// No description provided for @fastDropProgressDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get fastDropProgressDownloading;

  /// No description provided for @fastDropSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'DROPPED FILES'**
  String get fastDropSectionTitle;

  /// No description provided for @fastDropEditRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Retention Period'**
  String get fastDropEditRetentionTitle;

  /// No description provided for @fastDropEditDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Description'**
  String get fastDropEditDescriptionTitle;

  /// No description provided for @fastDropDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add a description...'**
  String get fastDropDescriptionHint;

  /// No description provided for @fastDropExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires: {date}'**
  String fastDropExpires(String date);

  /// No description provided for @fastDropIndefiniteRetention.
  ///
  /// In en, this message translates to:
  /// **'Indefinite retention'**
  String get fastDropIndefiniteRetention;

  /// No description provided for @fastDropClipboardBadge.
  ///
  /// In en, this message translates to:
  /// **'CLIPBOARD'**
  String get fastDropClipboardBadge;

  /// No description provided for @fastDropUploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded: {date}'**
  String fastDropUploaded(String date);

  /// No description provided for @fastDropAddDescriptionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Add description...'**
  String get fastDropAddDescriptionPlaceholder;

  /// No description provided for @fastDropPreviewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get fastDropPreviewTooltip;

  /// No description provided for @fastDropOpenShare.
  ///
  /// In en, this message translates to:
  /// **'Open / Share'**
  String get fastDropOpenShare;

  /// No description provided for @fastDropDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get fastDropDownload;

  /// No description provided for @fastDropCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get fastDropCopied;

  /// No description provided for @fastDropCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy to clipboard'**
  String get fastDropCopyFailed;

  /// No description provided for @fastDropConnectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Connection Status'**
  String get fastDropConnectionStatus;

  /// No description provided for @fastDropRetryConnection.
  ///
  /// In en, this message translates to:
  /// **'Retry Connection'**
  String get fastDropRetryConnection;

  /// No description provided for @fastDropNoDropsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Drops Yet'**
  String get fastDropNoDropsTitle;

  /// No description provided for @fastDropNoDropsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag and drop files or paste content from clipboard to save temporarily.'**
  String get fastDropNoDropsSubtitle;

  /// No description provided for @fastDropDownloadingForPreview.
  ///
  /// In en, this message translates to:
  /// **'Downloading file for preview...'**
  String get fastDropDownloadingForPreview;

  /// No description provided for @fastDropPreviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load preview:\n{error}'**
  String fastDropPreviewFailed(String error);

  /// No description provided for @fastDropReadFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Error reading file: {error}'**
  String fastDropReadFileFailed(String error);

  /// No description provided for @fastDropPreviewNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Preview not available for this file type.'**
  String get fastDropPreviewNotAvailable;

  /// No description provided for @fastDropOpenWithApp.
  ///
  /// In en, this message translates to:
  /// **'Open with Tool / App'**
  String get fastDropOpenWithApp;

  /// No description provided for @fastDropNotConfiguredTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Server Not Configured'**
  String get fastDropNotConfiguredTitle;

  /// No description provided for @fastDropNotConfiguredBody.
  ///
  /// In en, this message translates to:
  /// **'Fast Drop requires a connection to the backend server. Please configure your Sync Server URL in settings to start dropping files.'**
  String get fastDropNotConfiguredBody;

  /// No description provided for @fastDropConfigureServer.
  ///
  /// In en, this message translates to:
  /// **'Configure Server'**
  String get fastDropConfigureServer;

  /// No description provided for @fastDropSyncDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync is Disabled'**
  String get fastDropSyncDisabledTitle;

  /// No description provided for @fastDropSyncDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'Fast Drop requires cloud sync to be enabled in settings.'**
  String get fastDropSyncDisabledBody;

  /// No description provided for @fastDropEnableButton.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get fastDropEnableButton;

  /// No description provided for @fastDropConfigureServerBody.
  ///
  /// In en, this message translates to:
  /// **'Configure server URL in Cloud settings first.'**
  String get fastDropConfigureServerBody;

  /// No description provided for @fastDropServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Sync Server Unreachable'**
  String get fastDropServerUnreachable;

  /// No description provided for @fastDropAllFiles.
  ///
  /// In en, this message translates to:
  /// **'All Files'**
  String get fastDropAllFiles;

  /// No description provided for @fastDropSelectFilesAndroid.
  ///
  /// In en, this message translates to:
  /// **'Select files to upload'**
  String get fastDropSelectFilesAndroid;

  /// No description provided for @fastDropDropFilesHere.
  ///
  /// In en, this message translates to:
  /// **'Drop files here'**
  String get fastDropDropFilesHere;

  /// No description provided for @fastDropOrClickToBrowse.
  ///
  /// In en, this message translates to:
  /// **'or click to browse'**
  String get fastDropOrClickToBrowse;

  /// No description provided for @fastDropPasteClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste Clipboard'**
  String get fastDropPasteClipboard;

  /// No description provided for @fastDropOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get fastDropOpenFile;

  /// No description provided for @fastDropDownloadFile.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get fastDropDownloadFile;

  /// No description provided for @fastDropModeCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get fastDropModeCloud;

  /// No description provided for @fastDropModeNearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get fastDropModeNearby;

  /// No description provided for @fastDropP2pStartReceiving.
  ///
  /// In en, this message translates to:
  /// **'Start Receiving'**
  String get fastDropP2pStartReceiving;

  /// No description provided for @fastDropP2pStopReceiving.
  ///
  /// In en, this message translates to:
  /// **'Stop Receiving'**
  String get fastDropP2pStopReceiving;

  /// No description provided for @fastDropP2pWaitingForSender.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a nearby device to send a file...'**
  String get fastDropP2pWaitingForSender;

  /// No description provided for @fastDropP2pAbortSend.
  ///
  /// In en, this message translates to:
  /// **'Cancel send'**
  String get fastDropP2pAbortSend;

  /// No description provided for @fastDropP2pWaitingForReceiver.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a nearby device to start receiving...'**
  String get fastDropP2pWaitingForReceiver;

  /// No description provided for @fastDropP2pPeersFoundPickOne.
  ///
  /// In en, this message translates to:
  /// **'Device found — pick it below to send'**
  String get fastDropP2pPeersFoundPickOne;

  /// No description provided for @fastDropP2pEstimateWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi: {duration}'**
  String fastDropP2pEstimateWifi(String duration);

  /// No description provided for @fastDropP2pEstimateBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth: {duration}'**
  String fastDropP2pEstimateBluetooth(String duration);

  /// No description provided for @fastDropP2pSendSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'SEND A FILE'**
  String get fastDropP2pSendSectionTitle;

  /// No description provided for @fastDropP2pReceivedSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'RECEIVED FILES'**
  String get fastDropP2pReceivedSectionTitle;

  /// No description provided for @fastDropP2pPickFileToSend.
  ///
  /// In en, this message translates to:
  /// **'Pick a file to send'**
  String get fastDropP2pPickFileToSend;

  /// No description provided for @fastDropP2pScanningForPeers.
  ///
  /// In en, this message translates to:
  /// **'Searching for nearby devices...'**
  String get fastDropP2pScanningForPeers;

  /// No description provided for @fastDropP2pNoPeersFound.
  ///
  /// In en, this message translates to:
  /// **'No nearby devices found yet. Make sure the other device tapped \"Start Receiving\".'**
  String get fastDropP2pNoPeersFound;

  /// No description provided for @fastDropP2pSignalStrength.
  ///
  /// In en, this message translates to:
  /// **'Signal: {rssi} dBm'**
  String fastDropP2pSignalStrength(int rssi);

  /// No description provided for @fastDropP2pLocalNetwork.
  ///
  /// In en, this message translates to:
  /// **'Local network'**
  String get fastDropP2pLocalNetwork;

  /// No description provided for @fastDropP2pSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get fastDropP2pSend;

  /// No description provided for @fastDropP2pTransferringLan.
  ///
  /// In en, this message translates to:
  /// **'Sending over Wi-Fi'**
  String get fastDropP2pTransferringLan;

  /// No description provided for @fastDropP2pTransferringBle.
  ///
  /// In en, this message translates to:
  /// **'Sending over Bluetooth'**
  String get fastDropP2pTransferringBle;

  /// No description provided for @fastDropP2pBleFallbackWarning.
  ///
  /// In en, this message translates to:
  /// **'No shared network found — transferring over Bluetooth, which is much slower. Connect both devices to the same Wi-Fi network for faster transfers.'**
  String get fastDropP2pBleFallbackWarning;

  /// No description provided for @fastDropP2pIncomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming File'**
  String get fastDropP2pIncomingTitle;

  /// No description provided for @fastDropP2pIncomingMessage.
  ///
  /// In en, this message translates to:
  /// **'{sender} wants to send you \"{filename}\" ({size}). Accept the transfer?'**
  String fastDropP2pIncomingMessage(
    String sender,
    String filename,
    String size,
  );

  /// No description provided for @fastDropP2pAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get fastDropP2pAccept;

  /// No description provided for @fastDropP2pDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get fastDropP2pDecline;

  /// No description provided for @fastDropP2pErrorBleConnect.
  ///
  /// In en, this message translates to:
  /// **'Could not establish a Bluetooth connection to the device. Move the devices closer together, make sure the other device still shows \"Waiting for a sender\", then try again.'**
  String get fastDropP2pErrorBleConnect;

  /// No description provided for @fastDropP2pErrorDeclined.
  ///
  /// In en, this message translates to:
  /// **'The other device declined the transfer.'**
  String get fastDropP2pErrorDeclined;

  /// No description provided for @fastDropP2pErrorStalled.
  ///
  /// In en, this message translates to:
  /// **'The Bluetooth transfer stopped making progress and was aborted. Keep both devices close and awake, then start the transfer again.'**
  String get fastDropP2pErrorStalled;

  /// No description provided for @fastDropP2pDismissFile.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get fastDropP2pDismissFile;

  /// No description provided for @focusAutoStopTimer.
  ///
  /// In en, this message translates to:
  /// **'Auto-stop Timer'**
  String get focusAutoStopTimer;

  /// No description provided for @focusStartPlaybackToEnableTimer.
  ///
  /// In en, this message translates to:
  /// **'Start playback to enable timer'**
  String get focusStartPlaybackToEnableTimer;

  /// No description provided for @focusCustomMinutes.
  ///
  /// In en, this message translates to:
  /// **'Custom: {minutes} min'**
  String focusCustomMinutes(int minutes);

  /// No description provided for @focusSetTimer.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get focusSetTimer;

  /// No description provided for @focusCancelTimer.
  ///
  /// In en, this message translates to:
  /// **'Cancel Timer'**
  String get focusCancelTimer;

  /// No description provided for @focusBreathingGuide.
  ///
  /// In en, this message translates to:
  /// **'Breathing Guide'**
  String get focusBreathingGuide;

  /// No description provided for @focusStartBreathing.
  ///
  /// In en, this message translates to:
  /// **'Start Breathing'**
  String get focusStartBreathing;

  /// No description provided for @focusStopBreathing.
  ///
  /// In en, this message translates to:
  /// **'Stop Breathing'**
  String get focusStopBreathing;

  /// No description provided for @focusSoundLibrary.
  ///
  /// In en, this message translates to:
  /// **'Sound Library'**
  String get focusSoundLibrary;

  /// No description provided for @focusPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get focusPlayback;

  /// No description provided for @focusStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get focusStart;

  /// No description provided for @focusStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get focusStop;

  /// No description provided for @focusNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus noise active'**
  String get focusNotificationTitle;

  /// No description provided for @focusNotificationText.
  ///
  /// In en, this message translates to:
  /// **'ToolLab keeps ambient audio running'**
  String get focusNotificationText;

  /// No description provided for @focusNoTimerSet.
  ///
  /// In en, this message translates to:
  /// **'No timer set'**
  String get focusNoTimerSet;

  /// No description provided for @focusStopping.
  ///
  /// In en, this message translates to:
  /// **'Stopping...'**
  String get focusStopping;

  /// No description provided for @focusWillStopIn.
  ///
  /// In en, this message translates to:
  /// **'Will stop in {time}'**
  String focusWillStopIn(String time);

  /// No description provided for @focusPlayingSound.
  ///
  /// In en, this message translates to:
  /// **'Playing {name}'**
  String focusPlayingSound(String name);

  /// No description provided for @focusPausedSound.
  ///
  /// In en, this message translates to:
  /// **'Paused {name}'**
  String focusPausedSound(String name);

  /// No description provided for @focusSelectedSound.
  ///
  /// In en, this message translates to:
  /// **'Selected {name}'**
  String focusSelectedSound(String name);

  /// No description provided for @img2pdfNoImageInClipboard.
  ///
  /// In en, this message translates to:
  /// **'No image found in clipboard'**
  String get img2pdfNoImageInClipboard;

  /// No description provided for @img2pdfFailedReadClipboard.
  ///
  /// In en, this message translates to:
  /// **'Failed to read clipboard: {error}'**
  String img2pdfFailedReadClipboard(String error);

  /// No description provided for @img2pdfSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'PDF Settings'**
  String get img2pdfSettingsTooltip;

  /// No description provided for @img2pdfImagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get img2pdfImagesLabel;

  /// No description provided for @img2pdfDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop images here'**
  String get img2pdfDropTitle;

  /// No description provided for @img2pdfDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Supports PNG, JPEG, WebP, BMP, GIF'**
  String get img2pdfDropSubtitle;

  /// No description provided for @img2pdfBrowseFiles.
  ///
  /// In en, this message translates to:
  /// **'Browse Files'**
  String get img2pdfBrowseFiles;

  /// No description provided for @img2pdfPasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from Clipboard'**
  String get img2pdfPasteFromClipboard;

  /// No description provided for @img2pdfPickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from Gallery'**
  String get img2pdfPickFromGallery;

  /// No description provided for @img2pdfNoImagesYet.
  ///
  /// In en, this message translates to:
  /// **'No images added yet'**
  String get img2pdfNoImagesYet;

  /// No description provided for @img2pdfNoImagesHint.
  ///
  /// In en, this message translates to:
  /// **'Drop images here or use \"Add More\" to begin'**
  String get img2pdfNoImagesHint;

  /// No description provided for @img2pdfPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String img2pdfPageNumber(int page);

  /// No description provided for @img2pdfPdfSettings.
  ///
  /// In en, this message translates to:
  /// **'PDF Settings'**
  String get img2pdfPdfSettings;

  /// No description provided for @img2pdfPageSize.
  ///
  /// In en, this message translates to:
  /// **'Page Size'**
  String get img2pdfPageSize;

  /// No description provided for @img2pdfFitToImage.
  ///
  /// In en, this message translates to:
  /// **'Fit to Image'**
  String get img2pdfFitToImage;

  /// No description provided for @img2pdfOrientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get img2pdfOrientation;

  /// No description provided for @img2pdfLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get img2pdfLandscape;

  /// No description provided for @img2pdfJpegQuality.
  ///
  /// In en, this message translates to:
  /// **'JPEG Quality'**
  String get img2pdfJpegQuality;

  /// No description provided for @img2pdfImageCountSingle.
  ///
  /// In en, this message translates to:
  /// **'1 image'**
  String get img2pdfImageCountSingle;

  /// No description provided for @img2pdfImageCountPlural.
  ///
  /// In en, this message translates to:
  /// **'{count} images'**
  String img2pdfImageCountPlural(int count);

  /// No description provided for @img2pdfAddMore.
  ///
  /// In en, this message translates to:
  /// **'Add More'**
  String get img2pdfAddMore;

  /// No description provided for @img2pdfCreatePdf.
  ///
  /// In en, this message translates to:
  /// **'Create PDF'**
  String get img2pdfCreatePdf;

  /// No description provided for @img2pdfPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get img2pdfPreparing;

  /// No description provided for @img2pdfProcessingImage.
  ///
  /// In en, this message translates to:
  /// **'Processing image {done} of {total}…'**
  String img2pdfProcessingImage(int done, int total);

  /// No description provided for @img2pdfSavingPdf.
  ///
  /// In en, this message translates to:
  /// **'Saving PDF…'**
  String get img2pdfSavingPdf;

  /// No description provided for @img2pdfSavedTo.
  ///
  /// In en, this message translates to:
  /// **'PDF saved to {path}'**
  String img2pdfSavedTo(String path);

  /// No description provided for @img2pdfSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save PDF: {error}'**
  String img2pdfSaveFailed(String error);

  /// No description provided for @img2pdfCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create PDF: {error}'**
  String img2pdfCreateFailed(String error);

  /// No description provided for @imgViewDiscardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get imgViewDiscardChangesTitle;

  /// No description provided for @imgViewDiscardChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved edits to this image. Leaving will discard them.'**
  String get imgViewDiscardChangesMessage;

  /// No description provided for @imgViewDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get imgViewDiscard;

  /// No description provided for @imgViewKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get imgViewKeepEditing;

  /// No description provided for @imgViewImageCopied.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get imgViewImageCopied;

  /// No description provided for @imgViewHideSettings.
  ///
  /// In en, this message translates to:
  /// **'Hide settings'**
  String get imgViewHideSettings;

  /// No description provided for @imgViewShowSettings.
  ///
  /// In en, this message translates to:
  /// **'Show settings'**
  String get imgViewShowSettings;

  /// No description provided for @imgViewEditImageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit image'**
  String get imgViewEditImageTooltip;

  /// No description provided for @imgViewCloseImage.
  ///
  /// In en, this message translates to:
  /// **'Close image'**
  String get imgViewCloseImage;

  /// No description provided for @imgViewEditImageDrawerTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Image'**
  String get imgViewEditImageDrawerTitle;

  /// No description provided for @imgViewUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get imgViewUndo;

  /// No description provided for @imgViewRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get imgViewRedo;

  /// No description provided for @imgViewCopyToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get imgViewCopyToClipboard;

  /// No description provided for @imgViewDropZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop an image here'**
  String get imgViewDropZoneTitle;

  /// No description provided for @imgViewDropZoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Supports PNG, JPEG, WebP, BMP, GIF, TIFF, ICO'**
  String get imgViewDropZoneSubtitle;

  /// No description provided for @imgViewTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get imgViewTypeLabel;

  /// No description provided for @imgViewBrowseFiles.
  ///
  /// In en, this message translates to:
  /// **'Browse Files'**
  String get imgViewBrowseFiles;

  /// No description provided for @imgViewPasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from Clipboard'**
  String get imgViewPasteFromClipboard;

  /// No description provided for @imgViewUnsupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Format cannot be displayed'**
  String get imgViewUnsupportedTitle;

  /// No description provided for @imgViewUnsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" uses an image format the viewer cannot decode. Open it with a system app instead.'**
  String imgViewUnsupportedMessage(String name);

  /// No description provided for @imgViewOpenExternally.
  ///
  /// In en, this message translates to:
  /// **'Open with system app'**
  String get imgViewOpenExternally;

  /// No description provided for @imgViewChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another image'**
  String get imgViewChooseAnother;

  /// No description provided for @imgViewOriginalFileDetails.
  ///
  /// In en, this message translates to:
  /// **'Original File Details'**
  String get imgViewOriginalFileDetails;

  /// No description provided for @imgViewMoreInformation.
  ///
  /// In en, this message translates to:
  /// **'More Information'**
  String get imgViewMoreInformation;

  /// No description provided for @imgViewTransform.
  ///
  /// In en, this message translates to:
  /// **'Transform'**
  String get imgViewTransform;

  /// No description provided for @imgViewCroppingActive.
  ///
  /// In en, this message translates to:
  /// **'Cropping Active. Adjust controls on the image display.'**
  String get imgViewCroppingActive;

  /// No description provided for @imgViewRedactingActive.
  ///
  /// In en, this message translates to:
  /// **'Redacting Active. Adjust controls on the image display.'**
  String get imgViewRedactingActive;

  /// No description provided for @imgViewRotateLeft.
  ///
  /// In en, this message translates to:
  /// **'Rotate 90° Left'**
  String get imgViewRotateLeft;

  /// No description provided for @imgViewRotateRight.
  ///
  /// In en, this message translates to:
  /// **'Rotate 90° Right'**
  String get imgViewRotateRight;

  /// No description provided for @imgViewFlipHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Flip Horizontally'**
  String get imgViewFlipHorizontal;

  /// No description provided for @imgViewFlipVertical.
  ///
  /// In en, this message translates to:
  /// **'Flip Vertically'**
  String get imgViewFlipVertical;

  /// No description provided for @imgViewCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get imgViewCrop;

  /// No description provided for @imgViewRedact.
  ///
  /// In en, this message translates to:
  /// **'Redact'**
  String get imgViewRedact;

  /// No description provided for @imgViewResizeImage.
  ///
  /// In en, this message translates to:
  /// **'Resize Image'**
  String get imgViewResizeImage;

  /// No description provided for @imgViewWidthLabel.
  ///
  /// In en, this message translates to:
  /// **'Width (px)'**
  String get imgViewWidthLabel;

  /// No description provided for @imgViewAspectRatioLocked.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio locked'**
  String get imgViewAspectRatioLocked;

  /// No description provided for @imgViewAspectRatioUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio unlocked'**
  String get imgViewAspectRatioUnlocked;

  /// No description provided for @imgViewHeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height (px)'**
  String get imgViewHeightLabel;

  /// No description provided for @imgViewPreviewResize.
  ///
  /// In en, this message translates to:
  /// **'Preview Resize'**
  String get imgViewPreviewResize;

  /// No description provided for @imgViewOutputFormat.
  ///
  /// In en, this message translates to:
  /// **'Output Format'**
  String get imgViewOutputFormat;

  /// No description provided for @imgViewPreserveExif.
  ///
  /// In en, this message translates to:
  /// **'Preserve EXIF Metadata'**
  String get imgViewPreserveExif;

  /// No description provided for @imgViewPreserveExifSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep GPS, camera tags, and date (JPEG only)'**
  String get imgViewPreserveExifSubtitle;

  /// No description provided for @imgViewCompressionQuality.
  ///
  /// In en, this message translates to:
  /// **'Compression Quality: {quality}%'**
  String imgViewCompressionQuality(int quality);

  /// No description provided for @imgViewSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get imgViewSaveImage;

  /// No description provided for @imgViewShareImage.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get imgViewShareImage;

  /// No description provided for @imgViewDimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get imgViewDimensions;

  /// No description provided for @imgViewFileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get imgViewFileSize;

  /// No description provided for @imgViewRedactStyleHeader.
  ///
  /// In en, this message translates to:
  /// **'Redaction Style & Shape'**
  String get imgViewRedactStyleHeader;

  /// No description provided for @imgViewShapeLabel.
  ///
  /// In en, this message translates to:
  /// **'Shape: '**
  String get imgViewShapeLabel;

  /// No description provided for @imgViewShapeRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get imgViewShapeRectangle;

  /// No description provided for @imgViewShapeFreehand.
  ///
  /// In en, this message translates to:
  /// **'Freehand'**
  String get imgViewShapeFreehand;

  /// No description provided for @imgViewRedraw.
  ///
  /// In en, this message translates to:
  /// **'Redraw'**
  String get imgViewRedraw;

  /// No description provided for @imgViewStyleSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get imgViewStyleSolid;

  /// No description provided for @imgViewStylePixelate.
  ///
  /// In en, this message translates to:
  /// **'Pixelate'**
  String get imgViewStylePixelate;

  /// No description provided for @imgViewStyleBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get imgViewStyleBlur;

  /// No description provided for @imgViewColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color: '**
  String get imgViewColorLabel;

  /// No description provided for @imgViewBlockSize.
  ///
  /// In en, this message translates to:
  /// **'Block Size: {size} px'**
  String imgViewBlockSize(int size);

  /// No description provided for @imgViewBlurRadius.
  ///
  /// In en, this message translates to:
  /// **'Blur Radius: {radius} px'**
  String imgViewBlurRadius(int radius);

  /// No description provided for @imgViewRedactHint.
  ///
  /// In en, this message translates to:
  /// **'Draw a path over the area to redact'**
  String get imgViewRedactHint;

  /// No description provided for @imgViewApplyRedaction.
  ///
  /// In en, this message translates to:
  /// **'Apply Redaction'**
  String get imgViewApplyRedaction;

  /// No description provided for @imgViewCropPresetsHeader.
  ///
  /// In en, this message translates to:
  /// **'Crop Presets'**
  String get imgViewCropPresetsHeader;

  /// No description provided for @imgViewCropPresetFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get imgViewCropPresetFree;

  /// No description provided for @imgViewCropPreset1x1.
  ///
  /// In en, this message translates to:
  /// **'1:1 Square'**
  String get imgViewCropPreset1x1;

  /// No description provided for @imgViewCropPreset16x9.
  ///
  /// In en, this message translates to:
  /// **'16:9 Widescreen'**
  String get imgViewCropPreset16x9;

  /// No description provided for @imgViewCropPreset4x3.
  ///
  /// In en, this message translates to:
  /// **'4:3 Standard'**
  String get imgViewCropPreset4x3;

  /// No description provided for @imgViewCropPreset3x2.
  ///
  /// In en, this message translates to:
  /// **'3:2 Photo'**
  String get imgViewCropPreset3x2;

  /// No description provided for @imgViewApplyCrop.
  ///
  /// In en, this message translates to:
  /// **'Apply Crop'**
  String get imgViewApplyCrop;

  /// No description provided for @imgViewZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get imgViewZoomOut;

  /// No description provided for @imgViewZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get imgViewZoomIn;

  /// No description provided for @imgViewPreviousImage.
  ///
  /// In en, this message translates to:
  /// **'Previous image'**
  String get imgViewPreviousImage;

  /// No description provided for @imgViewNextImage.
  ///
  /// In en, this message translates to:
  /// **'Next image'**
  String get imgViewNextImage;

  /// No description provided for @imgViewGpsTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS Location Information'**
  String get imgViewGpsTitle;

  /// No description provided for @imgViewGpsLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get imgViewGpsLatitude;

  /// No description provided for @imgViewGpsLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get imgViewGpsLongitude;

  /// No description provided for @imgViewGpsCoordinatesDms.
  ///
  /// In en, this message translates to:
  /// **'Coordinates (DMS)'**
  String get imgViewGpsCoordinatesDms;

  /// No description provided for @imgViewOpenInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get imgViewOpenInMaps;

  /// No description provided for @imgViewBrowseGallery.
  ///
  /// In en, this message translates to:
  /// **'Browse Gallery'**
  String get imgViewBrowseGallery;

  /// No description provided for @imgViewTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get imgViewTakePhoto;

  /// No description provided for @imgViewExifThumbnailTitle.
  ///
  /// In en, this message translates to:
  /// **'EXIF Embedded Thumbnail'**
  String get imgViewExifThumbnailTitle;

  /// No description provided for @imgViewMetadataDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Metadata & EXIF Info'**
  String get imgViewMetadataDialogTitle;

  /// No description provided for @imgViewNoExifData.
  ///
  /// In en, this message translates to:
  /// **'No EXIF metadata found in this image.'**
  String get imgViewNoExifData;

  /// No description provided for @imgViewSegmentSubject.
  ///
  /// In en, this message translates to:
  /// **'Segment Subject'**
  String get imgViewSegmentSubject;

  /// No description provided for @imgViewSegmentSubjectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Isolate the subject from the background using ML'**
  String get imgViewSegmentSubjectTooltip;

  /// No description provided for @imgViewSegmentSubjectUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Subject segmentation is only supported on Android'**
  String get imgViewSegmentSubjectUnsupported;

  /// No description provided for @imgViewSegmentSubjectFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to segment subject: {error}'**
  String imgViewSegmentSubjectFailed(String error);

  /// No description provided for @imgViewSegmentSubjectDownloading.
  ///
  /// In en, this message translates to:
  /// **'Google Play Services is downloading the required machine learning model. Please wait a minute and try again.'**
  String get imgViewSegmentSubjectDownloading;

  /// No description provided for @imgViewExtractText.
  ///
  /// In en, this message translates to:
  /// **'Extract Text'**
  String get imgViewExtractText;

  /// No description provided for @imgViewExtractTextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Extract text from the image using ML'**
  String get imgViewExtractTextTooltip;

  /// No description provided for @imgViewExtractTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Extracted Text'**
  String get imgViewExtractTextTitle;

  /// No description provided for @imgViewExtractTextNoText.
  ///
  /// In en, this message translates to:
  /// **'No text detected in the image.'**
  String get imgViewExtractTextNoText;

  /// No description provided for @imgViewExtractTextFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to extract text: {error}'**
  String imgViewExtractTextFailed(String error);

  /// No description provided for @imgViewTextCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied to clipboard'**
  String get imgViewTextCopied;

  /// No description provided for @levelSensorsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sensors not available on this device.'**
  String get levelSensorsUnavailable;

  /// No description provided for @levelCalibratedToZero.
  ///
  /// In en, this message translates to:
  /// **'Surface calibrated to zero.'**
  String get levelCalibratedToZero;

  /// No description provided for @levelCalibrationReset.
  ///
  /// In en, this message translates to:
  /// **'Calibration reset.'**
  String get levelCalibrationReset;

  /// No description provided for @levelMode2Axis.
  ///
  /// In en, this message translates to:
  /// **'2-Axis'**
  String get levelMode2Axis;

  /// No description provided for @levelModeBeam.
  ///
  /// In en, this message translates to:
  /// **'Beam'**
  String get levelModeBeam;

  /// No description provided for @levelRuler.
  ///
  /// In en, this message translates to:
  /// **'Ruler'**
  String get levelRuler;

  /// No description provided for @levelCalibrateRuler.
  ///
  /// In en, this message translates to:
  /// **'Calibrate Ruler'**
  String get levelCalibrateRuler;

  /// No description provided for @levelRotationLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get levelRotationLocked;

  /// No description provided for @levelLockRotation.
  ///
  /// In en, this message translates to:
  /// **'Lock Rot.'**
  String get levelLockRotation;

  /// No description provided for @levelWakeLock.
  ///
  /// In en, this message translates to:
  /// **'Wake Lock'**
  String get levelWakeLock;

  /// No description provided for @levelTolerance.
  ///
  /// In en, this message translates to:
  /// **'TOLERANCE'**
  String get levelTolerance;

  /// No description provided for @levelSetZero.
  ///
  /// In en, this message translates to:
  /// **'Set Zero'**
  String get levelSetZero;

  /// No description provided for @levelRulerCalibration.
  ///
  /// In en, this message translates to:
  /// **'Ruler Calibration'**
  String get levelRulerCalibration;

  /// No description provided for @levelRulerCalibrationHint.
  ///
  /// In en, this message translates to:
  /// **'Hold a physical ruler against the screen edge. Adjust the scale until the markings match exactly.'**
  String get levelRulerCalibrationHint;

  /// No description provided for @levelPitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch'**
  String get levelPitch;

  /// No description provided for @levelRoll.
  ///
  /// In en, this message translates to:
  /// **'Roll'**
  String get levelRoll;

  /// No description provided for @miscCalculatorCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get miscCalculatorCopied;

  /// No description provided for @miscCalculatorSciLabel.
  ///
  /// In en, this message translates to:
  /// **'SCI'**
  String get miscCalculatorSciLabel;

  /// No description provided for @miscCalculatorHistLabel.
  ///
  /// In en, this message translates to:
  /// **'HIST'**
  String get miscCalculatorHistLabel;

  /// No description provided for @miscCalculatorCopyResultTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get miscCalculatorCopyResultTooltip;

  /// No description provided for @miscCalculatorPasteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get miscCalculatorPasteTooltip;

  /// No description provided for @miscCalculatorPasteInvalid.
  ///
  /// In en, this message translates to:
  /// **'Clipboard has no usable number'**
  String get miscCalculatorPasteInvalid;

  /// No description provided for @miscCalculatorBackspaceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Backspace'**
  String get miscCalculatorBackspaceTooltip;

  /// No description provided for @miscCalculatorHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get miscCalculatorHistoryTitle;

  /// No description provided for @miscCalculatorNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No calculations yet'**
  String get miscCalculatorNoHistory;

  /// No description provided for @miscBatteryPowerStatus.
  ///
  /// In en, this message translates to:
  /// **'Power Status'**
  String get miscBatteryPowerStatus;

  /// No description provided for @miscBatteryFullyCharged.
  ///
  /// In en, this message translates to:
  /// **'Fully Charged'**
  String get miscBatteryFullyCharged;

  /// No description provided for @miscBatteryCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get miscBatteryCharging;

  /// No description provided for @miscBatteryDischarging.
  ///
  /// In en, this message translates to:
  /// **'Discharging'**
  String get miscBatteryDischarging;

  /// No description provided for @miscBatterySaverActive.
  ///
  /// In en, this message translates to:
  /// **'Saver Active'**
  String get miscBatterySaverActive;

  /// No description provided for @miscBatteryChargingSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow Charging'**
  String get miscBatteryChargingSlow;

  /// No description provided for @miscBatteryChargingNormal.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get miscBatteryChargingNormal;

  /// No description provided for @miscBatteryChargingFast.
  ///
  /// In en, this message translates to:
  /// **'Fast Charging'**
  String get miscBatteryChargingFast;

  /// No description provided for @miscBatteryVoltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get miscBatteryVoltage;

  /// No description provided for @miscBatteryCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get miscBatteryCurrent;

  /// No description provided for @miscBatteryPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get miscBatteryPower;

  /// No description provided for @miscDeviceInfoSystemOs.
  ///
  /// In en, this message translates to:
  /// **'System & OS'**
  String get miscDeviceInfoSystemOs;

  /// No description provided for @miscDeviceInfoHardwareSpecs.
  ///
  /// In en, this message translates to:
  /// **'Hardware Specs'**
  String get miscDeviceInfoHardwareSpecs;

  /// No description provided for @miscDeviceInfoDisplayDetails.
  ///
  /// In en, this message translates to:
  /// **'Display Details'**
  String get miscDeviceInfoDisplayDetails;

  /// No description provided for @miscDeviceInfoWindowsDisplayResolution.
  ///
  /// In en, this message translates to:
  /// **'Current Display Resolution'**
  String get miscDeviceInfoWindowsDisplayResolution;

  /// No description provided for @miscDeviceInfoAppViewSize.
  ///
  /// In en, this message translates to:
  /// **'App View Size'**
  String get miscDeviceInfoAppViewSize;

  /// No description provided for @miscDeviceInfoAppViewPixels.
  ///
  /// In en, this message translates to:
  /// **'App View Pixels'**
  String get miscDeviceInfoAppViewPixels;

  /// No description provided for @miscDeviceInfoDisplayScale.
  ///
  /// In en, this message translates to:
  /// **'Display Scale'**
  String get miscDeviceInfoDisplayScale;

  /// No description provided for @miscDeviceInfoOrientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get miscDeviceInfoOrientation;

  /// No description provided for @miscDeviceInfoRefreshRate.
  ///
  /// In en, this message translates to:
  /// **'Refresh Rate'**
  String get miscDeviceInfoRefreshRate;

  /// No description provided for @miscDeviceInfoCpuModel.
  ///
  /// In en, this message translates to:
  /// **'CPU Model'**
  String get miscDeviceInfoCpuModel;

  /// No description provided for @miscDeviceInfoCpuArchitecture.
  ///
  /// In en, this message translates to:
  /// **'CPU Architecture'**
  String get miscDeviceInfoCpuArchitecture;

  /// No description provided for @miscDeviceInfoGpuModel.
  ///
  /// In en, this message translates to:
  /// **'GPU Model'**
  String get miscDeviceInfoGpuModel;

  /// No description provided for @miscDeviceInfoGpuVram.
  ///
  /// In en, this message translates to:
  /// **'GPU VRAM'**
  String get miscDeviceInfoGpuVram;

  /// No description provided for @miscDeviceInfoSystemUptime.
  ///
  /// In en, this message translates to:
  /// **'System Uptime'**
  String get miscDeviceInfoSystemUptime;

  /// No description provided for @miscDeviceInfoWindowsUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime Since Last Full Restart'**
  String get miscDeviceInfoWindowsUptime;

  /// No description provided for @miscDeviceInfoUptimeDays.
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h'**
  String miscDeviceInfoUptimeDays(int days, int hours);

  /// No description provided for @miscDeviceInfoUptimeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String miscDeviceInfoUptimeHours(int hours, int minutes);

  /// No description provided for @miscDeviceInfoStorageVolume.
  ///
  /// In en, this message translates to:
  /// **'Storage: {name}'**
  String miscDeviceInfoStorageVolume(Object name);

  /// No description provided for @miscDeviceInfoFree.
  ///
  /// In en, this message translates to:
  /// **'free'**
  String get miscDeviceInfoFree;

  /// No description provided for @miscDeviceInfoWifiSsid.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi SSID'**
  String get miscDeviceInfoWifiSsid;

  /// No description provided for @miscDeviceInfoWifiSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get miscDeviceInfoWifiSignal;

  /// No description provided for @miscDeviceInfoWifiLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'Link Speed'**
  String get miscDeviceInfoWifiLinkSpeed;

  /// No description provided for @miscDeviceInfoWifiFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get miscDeviceInfoWifiFrequency;

  /// No description provided for @miscDeviceInfoGeneralSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get miscDeviceInfoGeneralSettings;

  /// No description provided for @miscDeviceInfoStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage & Memory'**
  String get miscDeviceInfoStorage;

  /// No description provided for @miscDeviceInfoNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network Connection'**
  String get miscDeviceInfoNetwork;

  /// No description provided for @miscDeviceInfoSensors.
  ///
  /// In en, this message translates to:
  /// **'Available Sensors'**
  String get miscDeviceInfoSensors;

  /// No description provided for @miscDeviceInfoAppInfo.
  ///
  /// In en, this message translates to:
  /// **'Application Info'**
  String get miscDeviceInfoAppInfo;

  /// No description provided for @miscMarkdownFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load file: {error}'**
  String miscMarkdownFailedToLoad(String error);

  /// No description provided for @miscMarkdownFailedToRead.
  ///
  /// In en, this message translates to:
  /// **'Failed to read file: {error}'**
  String miscMarkdownFailedToRead(String error);

  /// No description provided for @miscMarkdownOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a Markdown File'**
  String get miscMarkdownOpenTitle;

  /// No description provided for @miscMarkdownDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag & drop a .md or .txt file here'**
  String get miscMarkdownDropSubtitle;

  /// No description provided for @miscMarkdownTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Markdown'**
  String get miscMarkdownTypeLabel;

  /// No description provided for @miscMarkdownReloaded.
  ///
  /// In en, this message translates to:
  /// **'Reloaded from disk'**
  String get miscMarkdownReloaded;

  /// No description provided for @miscMarkdownReloadNoChange.
  ///
  /// In en, this message translates to:
  /// **'File unchanged'**
  String get miscMarkdownReloadNoChange;

  /// No description provided for @miscMarkdownReloadMissing.
  ///
  /// In en, this message translates to:
  /// **'File no longer exists on disk'**
  String get miscMarkdownReloadMissing;

  /// No description provided for @widgetMermaidOpen.
  ///
  /// In en, this message translates to:
  /// **'Open diagram'**
  String get widgetMermaidOpen;

  /// No description provided for @widgetMermaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagram'**
  String get widgetMermaidTitle;

  /// No description provided for @widgetMermaidOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open diagram: {error}'**
  String widgetMermaidOpenFailed(String error);

  /// No description provided for @miscMarkdownLinkUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Linked file not reachable: {link}'**
  String miscMarkdownLinkUnreachable(String link);

  /// No description provided for @nfcEditorFormTitle.
  ///
  /// In en, this message translates to:
  /// **'NDEF Record Creator'**
  String get nfcEditorFormTitle;

  /// No description provided for @nfcTemplatePreset.
  ///
  /// In en, this message translates to:
  /// **'Template Preset'**
  String get nfcTemplatePreset;

  /// No description provided for @nfcTemplateCustomRecord.
  ///
  /// In en, this message translates to:
  /// **'Custom Record'**
  String get nfcTemplateCustomRecord;

  /// No description provided for @nfcTemplateUrlHomepage.
  ///
  /// In en, this message translates to:
  /// **'URL: Homepage Link'**
  String get nfcTemplateUrlHomepage;

  /// No description provided for @nfcTemplateTextNote.
  ///
  /// In en, this message translates to:
  /// **'Text: Plain Note'**
  String get nfcTemplateTextNote;

  /// No description provided for @nfcTemplateMimeJson.
  ///
  /// In en, this message translates to:
  /// **'MIME: JSON Config'**
  String get nfcTemplateMimeJson;

  /// No description provided for @nfcTemplateMimeVcard.
  ///
  /// In en, this message translates to:
  /// **'MIME: vCard Contact'**
  String get nfcTemplateMimeVcard;

  /// No description provided for @nfcRecordType.
  ///
  /// In en, this message translates to:
  /// **'Record Type (NDEF Format)'**
  String get nfcRecordType;

  /// No description provided for @nfcRecordTypeUri.
  ///
  /// In en, this message translates to:
  /// **'Well-known URI (URL)'**
  String get nfcRecordTypeUri;

  /// No description provided for @nfcRecordTypeText.
  ///
  /// In en, this message translates to:
  /// **'Well-known Text'**
  String get nfcRecordTypeText;

  /// No description provided for @nfcRecordTypeMime.
  ///
  /// In en, this message translates to:
  /// **'MIME Media Payload'**
  String get nfcRecordTypeMime;

  /// No description provided for @nfcUriTargetLink.
  ///
  /// In en, this message translates to:
  /// **'URI Target Link'**
  String get nfcUriTargetLink;

  /// No description provided for @nfcUriHelperText.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects common prefixes (https://, http://, mailto:, file://) to save tag space.'**
  String get nfcUriHelperText;

  /// No description provided for @nfcUriRequired.
  ///
  /// In en, this message translates to:
  /// **'URI target link is required'**
  String get nfcUriRequired;

  /// No description provided for @nfcTextContent.
  ///
  /// In en, this message translates to:
  /// **'Text Content'**
  String get nfcTextContent;

  /// No description provided for @nfcTextContentHint.
  ///
  /// In en, this message translates to:
  /// **'Enter note content...'**
  String get nfcTextContentHint;

  /// No description provided for @nfcTextContentRequired.
  ///
  /// In en, this message translates to:
  /// **'Text content is required'**
  String get nfcTextContentRequired;

  /// No description provided for @nfcLanguageCode.
  ///
  /// In en, this message translates to:
  /// **'Language Code'**
  String get nfcLanguageCode;

  /// No description provided for @nfcLanguageCodeHelper.
  ///
  /// In en, this message translates to:
  /// **'Standard BCP 47 language identifier (e.g. en, fr, de, es).'**
  String get nfcLanguageCodeHelper;

  /// No description provided for @nfcLanguageCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Language code is required'**
  String get nfcLanguageCodeRequired;

  /// No description provided for @nfcMimeType.
  ///
  /// In en, this message translates to:
  /// **'MIME Type'**
  String get nfcMimeType;

  /// No description provided for @nfcMimeTypeHelper.
  ///
  /// In en, this message translates to:
  /// **'Official media type (e.g. application/json, text/vcard, image/png).'**
  String get nfcMimeTypeHelper;

  /// No description provided for @nfcMimeTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'A valid MIME type (e.g., type/subtype) is required'**
  String get nfcMimeTypeRequired;

  /// No description provided for @nfcMimePayloadData.
  ///
  /// In en, this message translates to:
  /// **'MIME Payload Data'**
  String get nfcMimePayloadData;

  /// No description provided for @nfcMimePayloadHint.
  ///
  /// In en, this message translates to:
  /// **'Enter JSON, vCard, or custom raw contents...'**
  String get nfcMimePayloadHint;

  /// No description provided for @nfcPayloadRequired.
  ///
  /// In en, this message translates to:
  /// **'Payload data is required'**
  String get nfcPayloadRequired;

  /// No description provided for @nfcGetHex.
  ///
  /// In en, this message translates to:
  /// **'Get Hex'**
  String get nfcGetHex;

  /// No description provided for @nfcWriteTag.
  ///
  /// In en, this message translates to:
  /// **'Write Tag'**
  String get nfcWriteTag;

  /// No description provided for @nfcWriteTagHint.
  ///
  /// In en, this message translates to:
  /// **'Write Tag active only when scanning a writable tag.'**
  String get nfcWriteTagHint;

  /// No description provided for @nfcHexInspectorTitle.
  ///
  /// In en, this message translates to:
  /// **'NDEF Hex Inspector'**
  String get nfcHexInspectorTitle;

  /// No description provided for @nfcHexInspectorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Validate, parse, or generate raw NDEF hex codes.'**
  String get nfcHexInspectorSubtitle;

  /// No description provided for @nfcPasteHexData.
  ///
  /// In en, this message translates to:
  /// **'Paste NDEF Hex Data'**
  String get nfcPasteHexData;

  /// No description provided for @nfcClearInput.
  ///
  /// In en, this message translates to:
  /// **'Clear Input'**
  String get nfcClearInput;

  /// No description provided for @nfcPasteHexToParsePrompt.
  ///
  /// In en, this message translates to:
  /// **'Please paste some NDEF hex data to parse.'**
  String get nfcPasteHexToParsePrompt;

  /// No description provided for @nfcParseHex.
  ///
  /// In en, this message translates to:
  /// **'Parse Hex'**
  String get nfcParseHex;

  /// No description provided for @nfcGeneratedHex.
  ///
  /// In en, this message translates to:
  /// **'Generated NDEF Hex'**
  String get nfcGeneratedHex;

  /// No description provided for @nfcCopyGeneratedHex.
  ///
  /// In en, this message translates to:
  /// **'Copy Generated Hex'**
  String get nfcCopyGeneratedHex;

  /// No description provided for @nfcHexCopied.
  ///
  /// In en, this message translates to:
  /// **'Generated NDEF Hex copied to clipboard.'**
  String get nfcHexCopied;

  /// No description provided for @nfcNoRecordsFound.
  ///
  /// In en, this message translates to:
  /// **'No Records Found'**
  String get nfcNoRecordsFound;

  /// No description provided for @nfcNoRecordsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'NDEF payload is empty or not scanned yet.'**
  String get nfcNoRecordsSubtitle;

  /// No description provided for @nfcNdefRecords.
  ///
  /// In en, this message translates to:
  /// **'NDEF Records ({count})'**
  String nfcNdefRecords(int count);

  /// No description provided for @nfcRecordIndex.
  ///
  /// In en, this message translates to:
  /// **'Record Index:'**
  String get nfcRecordIndex;

  /// No description provided for @nfcLoadIntoEditor.
  ///
  /// In en, this message translates to:
  /// **'Load into Editor'**
  String get nfcLoadIntoEditor;

  /// No description provided for @nfcRecordLoaded.
  ///
  /// In en, this message translates to:
  /// **'Record loaded into Editor Form.'**
  String get nfcRecordLoaded;

  /// No description provided for @nfcCopyPayloadHex.
  ///
  /// In en, this message translates to:
  /// **'Copy Payload Hex'**
  String get nfcCopyPayloadHex;

  /// No description provided for @nfcPayloadHexCopied.
  ///
  /// In en, this message translates to:
  /// **'Payload Hex copied to clipboard.'**
  String get nfcPayloadHexCopied;

  /// No description provided for @nfcRawPayloadHex.
  ///
  /// In en, this message translates to:
  /// **'Raw Payload (Hex):'**
  String get nfcRawPayloadHex;

  /// No description provided for @nfcSubtitleText.
  ///
  /// In en, this message translates to:
  /// **'Well-known Text [{lang} | {encoding}]'**
  String nfcSubtitleText(String lang, String encoding);

  /// No description provided for @nfcSubtitleUri.
  ///
  /// In en, this message translates to:
  /// **'Well-known URI'**
  String get nfcSubtitleUri;

  /// No description provided for @nfcSubtitleCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom / Non-NDEF'**
  String get nfcSubtitleCustom;

  /// No description provided for @nfcStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get nfcStop;

  /// No description provided for @nfcScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get nfcScan;

  /// No description provided for @nfcNoHardware.
  ///
  /// In en, this message translates to:
  /// **'No Hardware'**
  String get nfcNoHardware;

  /// No description provided for @nfcScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC Scanner'**
  String get nfcScannerTitle;

  /// No description provided for @nfcScanningPrompt.
  ///
  /// In en, this message translates to:
  /// **'Approach an NFC tag to scan'**
  String get nfcScanningPrompt;

  /// No description provided for @nfcScannerInactive.
  ///
  /// In en, this message translates to:
  /// **'Scanner is inactive'**
  String get nfcScannerInactive;

  /// No description provided for @nfcCardBrand.
  ///
  /// In en, this message translates to:
  /// **'Card Brand'**
  String get nfcCardBrand;

  /// No description provided for @nfcCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get nfcCardNumber;

  /// No description provided for @nfcCardholderName.
  ///
  /// In en, this message translates to:
  /// **'Cardholder Name'**
  String get nfcCardholderName;

  /// No description provided for @nfcExpirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration Date'**
  String get nfcExpirationDate;

  /// No description provided for @nfcApplicationAid.
  ///
  /// In en, this message translates to:
  /// **'Application AID'**
  String get nfcApplicationAid;

  /// No description provided for @nfcUidSerial.
  ///
  /// In en, this message translates to:
  /// **'UID / Serial'**
  String get nfcUidSerial;

  /// No description provided for @nfcTechnologies.
  ///
  /// In en, this message translates to:
  /// **'Technologies'**
  String get nfcTechnologies;

  /// No description provided for @nfcCapacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get nfcCapacity;

  /// No description provided for @nfcWritable.
  ///
  /// In en, this message translates to:
  /// **'Writable'**
  String get nfcWritable;

  /// No description provided for @nfcCardholderLabel.
  ///
  /// In en, this message translates to:
  /// **'CARDHOLDER'**
  String get nfcCardholderLabel;

  /// No description provided for @nfcExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'EXPIRES'**
  String get nfcExpiresLabel;

  /// No description provided for @nfcPaymentCard.
  ///
  /// In en, this message translates to:
  /// **'Payment Card'**
  String get nfcPaymentCard;

  /// No description provided for @nfcSessionError.
  ///
  /// In en, this message translates to:
  /// **'NFC scan session error: {message}'**
  String nfcSessionError(String message);

  /// No description provided for @nfcTagDetected.
  ///
  /// In en, this message translates to:
  /// **'Tag detected — {label}'**
  String nfcTagDetected(String label);

  /// No description provided for @nfcScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {error}'**
  String nfcScanFailed(String error);

  /// No description provided for @nfcNoActiveTag.
  ///
  /// In en, this message translates to:
  /// **'No active tag. Scan a tag first.'**
  String get nfcNoActiveTag;

  /// No description provided for @nfcTagNotWritable.
  ///
  /// In en, this message translates to:
  /// **'Tag is not writable or NDEF is unsupported.'**
  String get nfcTagNotWritable;

  /// No description provided for @nfcWritingToTag.
  ///
  /// In en, this message translates to:
  /// **'Writing to NFC tag...'**
  String get nfcWritingToTag;

  /// No description provided for @nfcWriteSuccess.
  ///
  /// In en, this message translates to:
  /// **'NDEF record written successfully!'**
  String get nfcWriteSuccess;

  /// No description provided for @nfcWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to write: {error}'**
  String nfcWriteFailed(String error);

  /// No description provided for @nfcHexGenerated.
  ///
  /// In en, this message translates to:
  /// **'NDEF hex generated! Copy it below.'**
  String get nfcHexGenerated;

  /// No description provided for @nfcHexGenerateError.
  ///
  /// In en, this message translates to:
  /// **'Error generating hex: {error}'**
  String nfcHexGenerateError(String error);

  /// No description provided for @nfcHexParsed.
  ///
  /// In en, this message translates to:
  /// **'NDEF Hex parsed successfully!'**
  String get nfcHexParsed;

  /// No description provided for @nfcHexParseFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse hex: {error}'**
  String nfcHexParseFailed(String error);

  /// No description provided for @nfcNoHardwareInfo.
  ///
  /// In en, this message translates to:
  /// **'NFC hardware scanning is only supported on mobile devices. You can still paste, parse, edit, and generate NDEF hexadecimal configurations locally.'**
  String get nfcNoHardwareInfo;

  /// No description provided for @nfcHexEmulator.
  ///
  /// In en, this message translates to:
  /// **'Hex Emulator'**
  String get nfcHexEmulator;

  /// No description provided for @nfcRecordsParsed.
  ///
  /// In en, this message translates to:
  /// **'{count} records parsed'**
  String nfcRecordsParsed(int count);

  /// No description provided for @notesFailedToLoadSharedFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to load shared file: {error}'**
  String notesFailedToLoadSharedFile(String error);

  /// No description provided for @notesSaveKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Save and keep editing'**
  String get notesSaveKeepEditing;

  /// No description provided for @notesNoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get notesNoteSaved;

  /// No description provided for @notesFailedToSaveNote.
  ///
  /// In en, this message translates to:
  /// **'Failed to save note: {error}'**
  String notesFailedToSaveNote(String error);

  /// No description provided for @notesDeleteNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Note'**
  String get notesDeleteNoteTitle;

  /// No description provided for @notesDeleteNoteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this note?'**
  String get notesDeleteNoteMessage;

  /// No description provided for @notesNoteDeleted.
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get notesNoteDeleted;

  /// No description provided for @notesFailedToDeleteNote.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete note: {error}'**
  String notesFailedToDeleteNote(String error);

  /// No description provided for @notesImportedNoteFrom.
  ///
  /// In en, this message translates to:
  /// **'Imported note from \"{name}\"'**
  String notesImportedNoteFrom(String name);

  /// No description provided for @notesFailedToImportDroppedFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to import dropped file: {error}'**
  String notesFailedToImportDroppedFile(String error);

  /// No description provided for @notesViewNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'View Note'**
  String get notesViewNoteTitle;

  /// No description provided for @notesFailedToReadFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to read file: {error}'**
  String notesFailedToReadFile(String error);

  /// No description provided for @notesBackupImportedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Backup imported successfully'**
  String get notesBackupImportedSuccessfully;

  /// No description provided for @notesImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String notesImportFailed(String error);

  /// No description provided for @notesFailedToExportNotes.
  ///
  /// In en, this message translates to:
  /// **'Failed to export notes: {error}'**
  String notesFailedToExportNotes(String error);

  /// No description provided for @notesSyncConfigureServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Configure server URL in Cloud settings first'**
  String get notesSyncConfigureServerUrl;

  /// No description provided for @notesSyncFinished.
  ///
  /// In en, this message translates to:
  /// **'Sync finished. Pulled: {pulled}, Pushed: {pushed}, Deleted: {deleted}.'**
  String notesSyncFinished(int pulled, int pushed, int deleted);

  /// No description provided for @notesSyncFailedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: URL or User ID empty'**
  String get notesSyncFailedEmpty;

  /// No description provided for @notesSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String notesSyncFailed(String error);

  /// No description provided for @notesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes...'**
  String get notesSearchHint;

  /// No description provided for @notesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Notes Found'**
  String get notesEmptyTitle;

  /// No description provided for @notesEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a new note or drag and drop a Markdown (.md) file to import.'**
  String get notesEmptyDescription;

  /// No description provided for @notesArchiveEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note} other{{count} notes}}'**
  String notesArchiveEntryCount(int count);

  /// No description provided for @notesThreadTitle.
  ///
  /// In en, this message translates to:
  /// **'Thread'**
  String get notesThreadTitle;

  /// No description provided for @notesThreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note} other{{count} notes}}'**
  String notesThreadCount(int count);

  /// No description provided for @notesFollowUpsTitle.
  ///
  /// In en, this message translates to:
  /// **'Follow-ups'**
  String get notesFollowUpsTitle;

  /// No description provided for @notesFollowUpCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 follow-up} other{{count} follow-ups}}'**
  String notesFollowUpCount(int count);

  /// No description provided for @notesNoFollowUps.
  ///
  /// In en, this message translates to:
  /// **'No follow-ups yet'**
  String get notesNoFollowUps;

  /// No description provided for @notesAddFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Add follow-up'**
  String get notesAddFollowUp;

  /// No description provided for @notesFollowUpOf.
  ///
  /// In en, this message translates to:
  /// **'Follow-up to \"{title}\"'**
  String notesFollowUpOf(String title);

  /// No description provided for @notesAttachToNote.
  ///
  /// In en, this message translates to:
  /// **'Attach to note...'**
  String get notesAttachToNote;

  /// No description provided for @notesAttachPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose parent note'**
  String get notesAttachPickerTitle;

  /// No description provided for @notesAttachSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes...'**
  String get notesAttachSearchHint;

  /// No description provided for @notesAttachFailed.
  ///
  /// In en, this message translates to:
  /// **'Cannot attach: that note is part of this thread'**
  String get notesAttachFailed;

  /// No description provided for @notesDetachFromParent.
  ///
  /// In en, this message translates to:
  /// **'Detach from parent'**
  String get notesDetachFromParent;

  /// No description provided for @notesDetached.
  ///
  /// In en, this message translates to:
  /// **'Note detached'**
  String get notesDetached;

  /// No description provided for @notesAttached.
  ///
  /// In en, this message translates to:
  /// **'Note attached'**
  String get notesAttached;

  /// No description provided for @notesOrphanHint.
  ///
  /// In en, this message translates to:
  /// **'Parent note not available'**
  String get notesOrphanHint;

  /// No description provided for @notesDeleteWithFollowUpsMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This note has 1 follow-up. Delete it too?} other{This note has {count} follow-ups. Delete them too?}}'**
  String notesDeleteWithFollowUpsMessage(int count);

  /// No description provided for @notesDeleteWithFollowUps.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get notesDeleteWithFollowUps;

  /// No description provided for @notesDeleteKeepFollowUps.
  ///
  /// In en, this message translates to:
  /// **'Keep follow-ups'**
  String get notesDeleteKeepFollowUps;

  /// No description provided for @notesThreadSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Follow-up order'**
  String get notesThreadSortTooltip;

  /// No description provided for @notesThreadSortCreated.
  ///
  /// In en, this message translates to:
  /// **'Oldest first (created)'**
  String get notesThreadSortCreated;

  /// No description provided for @notesThreadSortUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently changed first'**
  String get notesThreadSortUpdated;

  /// No description provided for @notesExportThreadPdf.
  ///
  /// In en, this message translates to:
  /// **'Export thread as PDF'**
  String get notesExportThreadPdf;

  /// No description provided for @notesSyncWithCloud.
  ///
  /// In en, this message translates to:
  /// **'Sync with Cloud'**
  String get notesSyncWithCloud;

  /// No description provided for @notesImportMarkdownFile.
  ///
  /// In en, this message translates to:
  /// **'Import Markdown file'**
  String get notesImportMarkdownFile;

  /// No description provided for @notesImportJsonBackup.
  ///
  /// In en, this message translates to:
  /// **'Import JSON Backup'**
  String get notesImportJsonBackup;

  /// No description provided for @notesExportJsonBackup.
  ///
  /// In en, this message translates to:
  /// **'Export JSON Backup'**
  String get notesExportJsonBackup;

  /// No description provided for @notesEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Write notes here... (Markdown supported)'**
  String get notesEditorHint;

  /// No description provided for @notesEditorNoPreview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to preview yet'**
  String get notesEditorNoPreview;

  /// No description provided for @notesUnsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get notesUnsavedChangesTitle;

  /// No description provided for @notesUnsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Do you want to discard them?'**
  String get notesUnsavedChangesMessage;

  /// No description provided for @notesKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get notesKeepEditing;

  /// No description provided for @notesDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get notesDiscard;

  /// No description provided for @notesExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get notesExportPdf;

  /// No description provided for @notesCreateNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Note'**
  String get notesCreateNoteTitle;

  /// No description provided for @notesEditNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get notesEditNoteTitle;

  /// No description provided for @notesEditorToolbarTitle.
  ///
  /// In en, this message translates to:
  /// **'Formatting Tools'**
  String get notesEditorToolbarTitle;

  /// No description provided for @notesEditorTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get notesEditorTagsTitle;

  /// No description provided for @notesTabWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get notesTabWrite;

  /// No description provided for @notesTabPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get notesTabPreview;

  /// No description provided for @notesToggleSourceMode.
  ///
  /// In en, this message translates to:
  /// **'Show Markdown Source'**
  String get notesToggleSourceMode;

  /// No description provided for @notesToggleLiveMode.
  ///
  /// In en, this message translates to:
  /// **'Show Styled Preview'**
  String get notesToggleLiveMode;

  /// No description provided for @notesModeLiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Live Editor (with markdown syntax)'**
  String get notesModeLiveTooltip;

  /// No description provided for @notesModeSourceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Markdown Source (raw text)'**
  String get notesModeSourceTooltip;

  /// No description provided for @notesModePreviewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Preview (without markdown syntax)'**
  String get notesModePreviewTooltip;

  /// No description provided for @notesToolbarImage.
  ///
  /// In en, this message translates to:
  /// **'Insert Image'**
  String get notesToolbarImage;

  /// No description provided for @notesImageSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Insert Image'**
  String get notesImageSourceTitle;

  /// No description provided for @notesImageSourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get notesImageSourceGallery;

  /// No description provided for @notesImageSourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get notesImageSourceCamera;

  /// No description provided for @notesImageSourceClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from Clipboard'**
  String get notesImageSourceClipboard;

  /// No description provided for @notesImageSourceClipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'No image in clipboard'**
  String get notesImageSourceClipboardEmpty;

  /// No description provided for @notesImageProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing image...'**
  String get notesImageProcessing;

  /// No description provided for @notesToolbarBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get notesToolbarBold;

  /// No description provided for @notesToolbarItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get notesToolbarItalic;

  /// No description provided for @notesToolbarStrikethrough.
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get notesToolbarStrikethrough;

  /// No description provided for @notesToolbarH1.
  ///
  /// In en, this message translates to:
  /// **'H1'**
  String get notesToolbarH1;

  /// No description provided for @notesToolbarH2.
  ///
  /// In en, this message translates to:
  /// **'H2'**
  String get notesToolbarH2;

  /// No description provided for @notesToolbarH3.
  ///
  /// In en, this message translates to:
  /// **'H3'**
  String get notesToolbarH3;

  /// No description provided for @notesToolbarList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get notesToolbarList;

  /// No description provided for @notesToolbarTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get notesToolbarTodo;

  /// No description provided for @notesToolbarLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get notesToolbarLink;

  /// No description provided for @notesToolbarCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get notesToolbarCode;

  /// No description provided for @notesToolbarCodeBlock.
  ///
  /// In en, this message translates to:
  /// **'Code Block'**
  String get notesToolbarCodeBlock;

  /// No description provided for @notesUntitledNote.
  ///
  /// In en, this message translates to:
  /// **'Untitled Note'**
  String get notesUntitledNote;

  /// No description provided for @notesExportMd.
  ///
  /// In en, this message translates to:
  /// **'Export MD'**
  String get notesExportMd;

  /// No description provided for @notesUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated: {date}'**
  String notesUpdatedAt(String date);

  /// No description provided for @notesDropZoneUnsupportedFile.
  ///
  /// In en, this message translates to:
  /// **'Only Markdown (.md) or Text (.txt) files are supported'**
  String get notesDropZoneUnsupportedFile;

  /// No description provided for @notesDropZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop Markdown file here'**
  String get notesDropZoneTitle;

  /// No description provided for @notesAddTagHint.
  ///
  /// In en, this message translates to:
  /// **'Add tag...'**
  String get notesAddTagHint;

  /// No description provided for @pdfEditDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get pdfEditDownload;

  /// No description provided for @pdfEditOpenInViewer.
  ///
  /// In en, this message translates to:
  /// **'Open in Viewer'**
  String get pdfEditOpenInViewer;

  /// No description provided for @pdfEditSignTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign: {fileName}'**
  String pdfEditSignTitle(String fileName);

  /// No description provided for @pdfEditSignOpenError.
  ///
  /// In en, this message translates to:
  /// **'Failed to open PDF: {error}'**
  String pdfEditSignOpenError(String error);

  /// No description provided for @pdfEditSignFailed.
  ///
  /// In en, this message translates to:
  /// **'Signing failed: {error}'**
  String pdfEditSignFailed(String error);

  /// No description provided for @pdfEditSignPrevPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get pdfEditSignPrevPage;

  /// No description provided for @pdfEditSignNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get pdfEditSignNextPage;

  /// No description provided for @pdfEditSignPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pdfEditSignPageOf(int current, int total);

  /// No description provided for @pdfEditSignDragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to position · resize/rotate at the handles'**
  String get pdfEditSignDragHint;

  /// No description provided for @pdfEditSignTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a signature above'**
  String get pdfEditSignTapHint;

  /// No description provided for @pdfEditSignStamping.
  ///
  /// In en, this message translates to:
  /// **'Stamping signature…'**
  String get pdfEditSignStamping;

  /// No description provided for @pdfEditSignDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Signature Placed'**
  String get pdfEditSignDoneTitle;

  /// No description provided for @pdfEditSignDoneSize.
  ///
  /// In en, this message translates to:
  /// **'Signed PDF size: {size}'**
  String pdfEditSignDoneSize(String size);

  /// No description provided for @pdfEditFlattenTitle.
  ///
  /// In en, this message translates to:
  /// **'Flatten: {fileName}'**
  String pdfEditFlattenTitle(String fileName);

  /// No description provided for @pdfEditFlattenHeadline.
  ///
  /// In en, this message translates to:
  /// **'Flatten PDF to Images'**
  String get pdfEditFlattenHeadline;

  /// No description provided for @pdfEditFlattenDescription.
  ///
  /// In en, this message translates to:
  /// **'Each page will be rendered as an image and embedded into a new PDF. This makes the content non-selectable and prevents text extraction.'**
  String get pdfEditFlattenDescription;

  /// No description provided for @pdfEditFlattenDpi.
  ///
  /// In en, this message translates to:
  /// **'Resolution (DPI): {dpi}'**
  String pdfEditFlattenDpi(int dpi);

  /// No description provided for @pdfEditFlattenDpiHint.
  ///
  /// In en, this message translates to:
  /// **'Higher DPI = larger file size but better quality'**
  String get pdfEditFlattenDpiHint;

  /// No description provided for @pdfEditFlattenJpegQuality.
  ///
  /// In en, this message translates to:
  /// **'JPEG Quality: {quality}%'**
  String pdfEditFlattenJpegQuality(int quality);

  /// No description provided for @pdfEditFlattenJpegQualityHint.
  ///
  /// In en, this message translates to:
  /// **'Higher quality = larger file size'**
  String get pdfEditFlattenJpegQualityHint;

  /// No description provided for @pdfEditFlattenStart.
  ///
  /// In en, this message translates to:
  /// **'Start Flattening'**
  String get pdfEditFlattenStart;

  /// No description provided for @pdfEditFlattenProgress.
  ///
  /// In en, this message translates to:
  /// **'Rendering page {done} of {total}…'**
  String pdfEditFlattenProgress(int done, int total);

  /// No description provided for @pdfEditFlattenPagesTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} pages total'**
  String pdfEditFlattenPagesTotal(int count);

  /// No description provided for @pdfEditFlattenFailed.
  ///
  /// In en, this message translates to:
  /// **'Flatten failed: {error}'**
  String pdfEditFlattenFailed(String error);

  /// No description provided for @pdfEditFlattenDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Flattening Complete'**
  String get pdfEditFlattenDoneTitle;

  /// No description provided for @pdfEditFlattenDoneSize.
  ///
  /// In en, this message translates to:
  /// **'New PDF size: {size}'**
  String pdfEditFlattenDoneSize(String size);

  /// No description provided for @pdfEditRedactTitle.
  ///
  /// In en, this message translates to:
  /// **'Redact: {fileName}'**
  String pdfEditRedactTitle(String fileName);

  /// No description provided for @pdfEditRedactFailed.
  ///
  /// In en, this message translates to:
  /// **'Redaction failed: {error}'**
  String pdfEditRedactFailed(String error);

  /// No description provided for @pdfEditRedactPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pdfEditRedactPageOf(int current, int total);

  /// No description provided for @pdfEditRedactDrawHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to draw a redaction rectangle'**
  String get pdfEditRedactDrawHint;

  /// No description provided for @pdfEditRedactModeDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get pdfEditRedactModeDraw;

  /// No description provided for @pdfEditRedactModeNavigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get pdfEditRedactModeNavigate;

  /// No description provided for @pdfEditRedactModeSelect.
  ///
  /// In en, this message translates to:
  /// **'Select Text'**
  String get pdfEditRedactModeSelect;

  /// No description provided for @pdfEditRedactProcessing.
  ///
  /// In en, this message translates to:
  /// **'Applying redactions…'**
  String get pdfEditRedactProcessing;

  /// No description provided for @pdfEditRedactDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Redaction Complete'**
  String get pdfEditRedactDoneTitle;

  /// No description provided for @pdfEditRedactDoneSize.
  ///
  /// In en, this message translates to:
  /// **'Redacted PDF size: {size}'**
  String pdfEditRedactDoneSize(String size);

  /// No description provided for @pdfEditRedactRedactSelected.
  ///
  /// In en, this message translates to:
  /// **'Redact Selected'**
  String get pdfEditRedactRedactSelected;

  /// No description provided for @pdfEditRedactSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Select text in the document, then tap \"Redact Selected\"'**
  String get pdfEditRedactSelectHint;

  /// No description provided for @pdfEditRedactFindTooltip.
  ///
  /// In en, this message translates to:
  /// **'Find text'**
  String get pdfEditRedactFindTooltip;

  /// No description provided for @pdfEditRedactFindTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Text to Redact'**
  String get pdfEditRedactFindTitle;

  /// No description provided for @pdfEditRedactFindFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Search text'**
  String get pdfEditRedactFindFieldLabel;

  /// No description provided for @pdfEditRedactFindMarkAll.
  ///
  /// In en, this message translates to:
  /// **'Mark All'**
  String get pdfEditRedactFindMarkAll;

  /// No description provided for @pdfEditRedactFoundCount.
  ///
  /// In en, this message translates to:
  /// **'{count} occurrence(s) marked'**
  String pdfEditRedactFoundCount(int count);

  /// No description provided for @pdfEditMetaTitle2.
  ///
  /// In en, this message translates to:
  /// **'Metadata: {fileName}'**
  String pdfEditMetaTitle2(String fileName);

  /// No description provided for @pdfEditMetaReload.
  ///
  /// In en, this message translates to:
  /// **'Reload metadata'**
  String get pdfEditMetaReload;

  /// No description provided for @pdfEditMetaLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load metadata'**
  String get pdfEditMetaLoadFailed;

  /// No description provided for @pdfEditMetaLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load metadata: {error}'**
  String pdfEditMetaLoadError(String error);

  /// No description provided for @pdfEditMetaRemoveSecurityError.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove security: {error}'**
  String pdfEditMetaRemoveSecurityError(String error);

  /// No description provided for @pdfEditMetaSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed: {error}'**
  String pdfEditMetaSaveFailed(String error);

  /// No description provided for @pdfEditMetaSpecsTitle.
  ///
  /// In en, this message translates to:
  /// **'Document Specifications'**
  String get pdfEditMetaSpecsTitle;

  /// No description provided for @pdfEditMetaFileName.
  ///
  /// In en, this message translates to:
  /// **'File Name'**
  String get pdfEditMetaFileName;

  /// No description provided for @pdfEditMetaFileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get pdfEditMetaFileSize;

  /// No description provided for @pdfEditMetaPageCount.
  ///
  /// In en, this message translates to:
  /// **'Page Count'**
  String get pdfEditMetaPageCount;

  /// No description provided for @pdfEditMetaPdfVersion.
  ///
  /// In en, this message translates to:
  /// **'PDF Version'**
  String get pdfEditMetaPdfVersion;

  /// No description provided for @pdfEditMetaPageDimensions.
  ///
  /// In en, this message translates to:
  /// **'Page Dimensions'**
  String get pdfEditMetaPageDimensions;

  /// No description provided for @pdfEditMetaMetadataTitle.
  ///
  /// In en, this message translates to:
  /// **'Document Metadata'**
  String get pdfEditMetaMetadataTitle;

  /// No description provided for @pdfEditMetaTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get pdfEditMetaTitle;

  /// No description provided for @pdfEditMetaAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get pdfEditMetaAuthor;

  /// No description provided for @pdfEditMetaSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get pdfEditMetaSubject;

  /// No description provided for @pdfEditMetaKeywords.
  ///
  /// In en, this message translates to:
  /// **'Keywords'**
  String get pdfEditMetaKeywords;

  /// No description provided for @pdfEditMetaCreator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get pdfEditMetaCreator;

  /// No description provided for @pdfEditMetaProducer.
  ///
  /// In en, this message translates to:
  /// **'Producer'**
  String get pdfEditMetaProducer;

  /// No description provided for @pdfEditMetaCreationDate.
  ///
  /// In en, this message translates to:
  /// **'Creation Date'**
  String get pdfEditMetaCreationDate;

  /// No description provided for @pdfEditMetaModDate.
  ///
  /// In en, this message translates to:
  /// **'Modification Date'**
  String get pdfEditMetaModDate;

  /// No description provided for @pdfEditMetaTrapped.
  ///
  /// In en, this message translates to:
  /// **'Trapped'**
  String get pdfEditMetaTrapped;

  /// No description provided for @pdfEditMetaSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security & Restrictions'**
  String get pdfEditMetaSecurityTitle;

  /// No description provided for @pdfEditMetaEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get pdfEditMetaEncrypted;

  /// No description provided for @pdfEditMetaEncryptedYes.
  ///
  /// In en, this message translates to:
  /// **'Yes (Revision {revision})'**
  String pdfEditMetaEncryptedYes(String revision);

  /// No description provided for @pdfEditMetaUnknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get pdfEditMetaUnknown;

  /// No description provided for @pdfEditMetaRestrictions.
  ///
  /// In en, this message translates to:
  /// **'Restrictions'**
  String get pdfEditMetaRestrictions;

  /// No description provided for @pdfEditMetaPermAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get pdfEditMetaPermAllowed;

  /// No description provided for @pdfEditMetaPermRestricted.
  ///
  /// In en, this message translates to:
  /// **'Restricted'**
  String get pdfEditMetaPermRestricted;

  /// No description provided for @pdfEditMetaPermPrintLow.
  ///
  /// In en, this message translates to:
  /// **'Printing (Low Resolution)'**
  String get pdfEditMetaPermPrintLow;

  /// No description provided for @pdfEditMetaPermPrintHigh.
  ///
  /// In en, this message translates to:
  /// **'High-Quality Printing'**
  String get pdfEditMetaPermPrintHigh;

  /// No description provided for @pdfEditMetaPermModifyContent.
  ///
  /// In en, this message translates to:
  /// **'Modifying Document Content'**
  String get pdfEditMetaPermModifyContent;

  /// No description provided for @pdfEditMetaPermCopyExtract.
  ///
  /// In en, this message translates to:
  /// **'Content Copying & Extraction'**
  String get pdfEditMetaPermCopyExtract;

  /// No description provided for @pdfEditMetaPermAnnotations.
  ///
  /// In en, this message translates to:
  /// **'Adding/Modifying Annotations'**
  String get pdfEditMetaPermAnnotations;

  /// No description provided for @pdfEditMetaPermForms.
  ///
  /// In en, this message translates to:
  /// **'Filling Interactive Forms'**
  String get pdfEditMetaPermForms;

  /// No description provided for @pdfEditMetaPermAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility Extraction'**
  String get pdfEditMetaPermAccessibility;

  /// No description provided for @pdfEditMetaPermAssembly.
  ///
  /// In en, this message translates to:
  /// **'Document Assembly'**
  String get pdfEditMetaPermAssembly;

  /// No description provided for @pdfEditMetaRemovePassword.
  ///
  /// In en, this message translates to:
  /// **'Remove Password & Save Copy'**
  String get pdfEditMetaRemovePassword;

  /// No description provided for @pdfEditMetaDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Removal Complete'**
  String get pdfEditMetaDoneTitle;

  /// No description provided for @pdfEditExtractTitle.
  ///
  /// In en, this message translates to:
  /// **'Extract Images: {fileName}'**
  String pdfEditExtractTitle(String fileName);

  /// No description provided for @pdfEditExtractSelectionCount.
  ///
  /// In en, this message translates to:
  /// **'{selected} selected / {total} total'**
  String pdfEditExtractSelectionCount(int selected, int total);

  /// No description provided for @pdfEditExtractHideControls.
  ///
  /// In en, this message translates to:
  /// **'Hide controls'**
  String get pdfEditExtractHideControls;

  /// No description provided for @pdfEditExtractShowControls.
  ///
  /// In en, this message translates to:
  /// **'Show controls'**
  String get pdfEditExtractShowControls;

  /// No description provided for @pdfEditExtractSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get pdfEditExtractSelectAll;

  /// No description provided for @pdfEditExtractClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear Selection'**
  String get pdfEditExtractClearSelection;

  /// No description provided for @pdfEditExtractDownloadSelected.
  ///
  /// In en, this message translates to:
  /// **'Download Selected'**
  String get pdfEditExtractDownloadSelected;

  /// No description provided for @pdfEditExtractDownloadAllZip.
  ///
  /// In en, this message translates to:
  /// **'Download All (ZIP)'**
  String get pdfEditExtractDownloadAllZip;

  /// No description provided for @pdfEditExtractEmpty.
  ///
  /// In en, this message translates to:
  /// **'No embedded images found in this PDF'**
  String get pdfEditExtractEmpty;

  /// No description provided for @pdfEditExtractScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning PDF…'**
  String get pdfEditExtractScanning;

  /// No description provided for @pdfEditExtractScanningObjects.
  ///
  /// In en, this message translates to:
  /// **'Scanning PDF objects {done} of {total}…'**
  String pdfEditExtractScanningObjects(int done, int total);

  /// No description provided for @pdfEditExtractPreparingImages.
  ///
  /// In en, this message translates to:
  /// **'Preparing images {done} of {total}…'**
  String pdfEditExtractPreparingImages(int done, int total);

  /// No description provided for @pdfEditExtractImagesFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image found} other{{count} images found}}'**
  String pdfEditExtractImagesFound(int count);

  /// No description provided for @pdfEditExtractFailed.
  ///
  /// In en, this message translates to:
  /// **'Image extraction failed: {error}'**
  String pdfEditExtractFailed(String error);

  /// No description provided for @pdfEditExtractCreatingZip.
  ///
  /// In en, this message translates to:
  /// **'Creating ZIP {done} of {total}…'**
  String pdfEditExtractCreatingZip(int done, int total);

  /// No description provided for @pdfEditExtractZipReady.
  ///
  /// In en, this message translates to:
  /// **'ZIP ready'**
  String get pdfEditExtractZipReady;

  /// No description provided for @pdfEditExtractZipFailed.
  ///
  /// In en, this message translates to:
  /// **'ZIP export failed: {error}'**
  String pdfEditExtractZipFailed(String error);

  /// No description provided for @pdfEditExtractImagePageDimensions.
  ///
  /// In en, this message translates to:
  /// **'Page {page} - {width}x{height}'**
  String pdfEditExtractImagePageDimensions(int page, int width, int height);

  /// No description provided for @pdfEditExtractImageBpp.
  ///
  /// In en, this message translates to:
  /// **'BPP: {value}'**
  String pdfEditExtractImageBpp(String value);

  /// No description provided for @pdfEditExtractImageFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter: {filter}'**
  String pdfEditExtractImageFilter(String filter);

  /// No description provided for @pdfEditExtractPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get pdfEditExtractPreview;

  /// No description provided for @pdfNavPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password Protected PDF'**
  String get pdfNavPasswordTitle;

  /// No description provided for @pdfNavPasswordMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter password for {fileName}.'**
  String pdfNavPasswordMessage(String fileName);

  /// No description provided for @pdfNavOpenCanceled.
  ///
  /// In en, this message translates to:
  /// **'PDF open canceled. Select another file or try again.'**
  String get pdfNavOpenCanceled;

  /// No description provided for @pdfNavTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'PDFs'**
  String get pdfNavTypeLabel;

  /// No description provided for @pdfNavDropZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a PDF File'**
  String get pdfNavDropZoneTitle;

  /// No description provided for @pdfNavDropZoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag & drop a .pdf file here'**
  String get pdfNavDropZoneSubtitle;

  /// No description provided for @pdfNavDocumentFallback.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get pdfNavDocumentFallback;

  /// No description provided for @pdfNavBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get pdfNavBookmarks;

  /// No description provided for @pdfNavNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks available'**
  String get pdfNavNoBookmarks;

  /// No description provided for @pdfNavSearchText.
  ///
  /// In en, this message translates to:
  /// **'Search Text'**
  String get pdfNavSearchText;

  /// No description provided for @pdfNavMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get pdfNavMore;

  /// No description provided for @pdfNavModeView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get pdfNavModeView;

  /// No description provided for @pdfNavModePlaceSignature.
  ///
  /// In en, this message translates to:
  /// **'Place Signature'**
  String get pdfNavModePlaceSignature;

  /// No description provided for @pdfNavModeOrganizePages.
  ///
  /// In en, this message translates to:
  /// **'Organize Pages'**
  String get pdfNavModeOrganizePages;

  /// No description provided for @pdfNavModeFlattenPdf.
  ///
  /// In en, this message translates to:
  /// **'Flatten PDF'**
  String get pdfNavModeFlattenPdf;

  /// No description provided for @pdfNavModeExtractImages.
  ///
  /// In en, this message translates to:
  /// **'Extract Images'**
  String get pdfNavModeExtractImages;

  /// No description provided for @pdfNavModeExtractText.
  ///
  /// In en, this message translates to:
  /// **'Extract Text'**
  String get pdfNavModeExtractText;

  /// No description provided for @pdfExtractTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Extract Text: {fileName}'**
  String pdfExtractTextTitle(String fileName);

  /// No description provided for @pdfExtractTextProgress.
  ///
  /// In en, this message translates to:
  /// **'Extracting text… {current}/{total}'**
  String pdfExtractTextProgress(int current, int total);

  /// No description provided for @pdfExtractTextEmpty.
  ///
  /// In en, this message translates to:
  /// **'No extractable text found in this PDF. It may be scanned or image-only.'**
  String get pdfExtractTextEmpty;

  /// No description provided for @pdfExtractTextFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to extract text: {error}'**
  String pdfExtractTextFailed(String error);

  /// No description provided for @pdfExtractTextCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get pdfExtractTextCopy;

  /// No description provided for @pdfExtractTextCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied to clipboard'**
  String get pdfExtractTextCopied;

  /// No description provided for @pdfExtractTextSave.
  ///
  /// In en, this message translates to:
  /// **'Save as .txt'**
  String get pdfExtractTextSave;

  /// No description provided for @pdfExtractTextAskHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a question about this text…'**
  String get pdfExtractTextAskHint;

  /// No description provided for @pdfExtractTextAskSend.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get pdfExtractTextAskSend;

  /// No description provided for @pdfExtractTextThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get pdfExtractTextThinking;

  /// No description provided for @pdfExtractTextTruncatedNote.
  ///
  /// In en, this message translates to:
  /// **'Note: only the first part of the text is sent to the on-device AI.'**
  String get pdfExtractTextTruncatedNote;

  /// No description provided for @textToolsSummarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize'**
  String get textToolsSummarize;

  /// No description provided for @textToolsKeywords.
  ///
  /// In en, this message translates to:
  /// **'Keywords'**
  String get textToolsKeywords;

  /// No description provided for @textToolsSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI answer'**
  String get textToolsSourceAi;

  /// No description provided for @textToolsSourceOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline result — best-matching passages'**
  String get textToolsSourceOffline;

  /// No description provided for @textToolsSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary (offline)'**
  String get textToolsSummaryTitle;

  /// No description provided for @textToolsKeywordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keywords (offline)'**
  String get textToolsKeywordsTitle;

  /// No description provided for @genaiOfflineAnalysisActive.
  ///
  /// In en, this message translates to:
  /// **'On-device AI unavailable — offline text analysis is active.'**
  String get genaiOfflineAnalysisActive;

  /// No description provided for @pdfNavModeMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get pdfNavModeMetadata;

  /// No description provided for @pdfNavModeRedact.
  ///
  /// In en, this message translates to:
  /// **'Redact PDF'**
  String get pdfNavModeRedact;

  /// No description provided for @pdfNavCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close Search'**
  String get pdfNavCloseSearch;

  /// No description provided for @pdfNavSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search text...'**
  String get pdfNavSearchHint;

  /// No description provided for @pdfNavPrevMatch.
  ///
  /// In en, this message translates to:
  /// **'Previous Match'**
  String get pdfNavPrevMatch;

  /// No description provided for @pdfNavNextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next Match'**
  String get pdfNavNextMatch;

  /// No description provided for @pdfNavShareFile.
  ///
  /// In en, this message translates to:
  /// **'Share File'**
  String get pdfNavShareFile;

  /// No description provided for @pdfNavSaveToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Save to Downloads'**
  String get pdfNavSaveToDownloads;

  /// No description provided for @pdfNavPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pdfNavPageOf(int current, int total);

  /// No description provided for @pdfNavPageLoading.
  ///
  /// In en, this message translates to:
  /// **'Page {current}...'**
  String pdfNavPageLoading(int current);

  /// No description provided for @pdfNavPrevPage.
  ///
  /// In en, this message translates to:
  /// **'Previous Page'**
  String get pdfNavPrevPage;

  /// No description provided for @pdfNavNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next Page'**
  String get pdfNavNextPage;

  /// No description provided for @pdfNavZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom Out'**
  String get pdfNavZoomOut;

  /// No description provided for @pdfNavZoomReset.
  ///
  /// In en, this message translates to:
  /// **'Reset Zoom'**
  String get pdfNavZoomReset;

  /// No description provided for @pdfNavZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom In'**
  String get pdfNavZoomIn;

  /// No description provided for @pdfNavPageLayout.
  ///
  /// In en, this message translates to:
  /// **'Page Layout'**
  String get pdfNavPageLayout;

  /// No description provided for @pdfNavLayoutVertical.
  ///
  /// In en, this message translates to:
  /// **'Continuous'**
  String get pdfNavLayoutVertical;

  /// No description provided for @pdfNavLayoutHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Side by Side'**
  String get pdfNavLayoutHorizontal;

  /// No description provided for @pdfNavLayoutDoublePage.
  ///
  /// In en, this message translates to:
  /// **'Two Pages'**
  String get pdfNavLayoutDoublePage;

  /// No description provided for @pdfNavOrganizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Organize: {fileName}'**
  String pdfNavOrganizeTitle(String fileName);

  /// No description provided for @pdfNavOrganizeInsertTooltip.
  ///
  /// In en, this message translates to:
  /// **'Insert pages from another PDF'**
  String get pdfNavOrganizeInsertTooltip;

  /// No description provided for @pdfNavOrganizeApplyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Apply changes'**
  String get pdfNavOrganizeApplyTooltip;

  /// No description provided for @pdfNavOrganizePageCountHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}} - drag to reorder, tap to preview'**
  String pdfNavOrganizePageCountHint(int count);

  /// No description provided for @pdfNavOrganizeNoPages.
  ///
  /// In en, this message translates to:
  /// **'No pages'**
  String get pdfNavOrganizeNoPages;

  /// No description provided for @pdfViewerShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to share file: {error}'**
  String pdfViewerShareFailed(String error);

  /// No description provided for @pdfNavOrganizeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load PDF: {error}'**
  String pdfNavOrganizeLoadFailed(String error);

  /// No description provided for @pdfNavOrganizeOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to open PDF: {error}'**
  String pdfNavOrganizeOpenFailed(String error);

  /// No description provided for @pdfNavOrganizeReorganizeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to reorganize: {error}'**
  String pdfNavOrganizeReorganizeFailed(String error);

  /// No description provided for @pdfNavOrganizeCannotDeleteLastPage.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete the last page'**
  String get pdfNavOrganizeCannotDeleteLastPage;

  /// No description provided for @pdfNavOrganizeRemovePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Page'**
  String get pdfNavOrganizeRemovePageTitle;

  /// No description provided for @pdfNavOrganizeRemovePageMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove page {pageNumber}?'**
  String pdfNavOrganizeRemovePageMessage(int pageNumber);

  /// No description provided for @pdfNavOrganizeInsertDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Insert Pages from \"{srcName}\"'**
  String pdfNavOrganizeInsertDialogTitle(String srcName);

  /// No description provided for @pdfNavOrganizeNoPagesFound.
  ///
  /// In en, this message translates to:
  /// **'No pages found'**
  String get pdfNavOrganizeNoPagesFound;

  /// No description provided for @pdfNavOrganizePageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {pageNumber}'**
  String pdfNavOrganizePageNumber(int pageNumber);

  /// No description provided for @pdfNavOrientationPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get pdfNavOrientationPortrait;

  /// No description provided for @pdfNavOrientationLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get pdfNavOrientationLandscape;

  /// No description provided for @pdfNavDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get pdfNavDeselectAll;

  /// No description provided for @pdfNavSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get pdfNavSelectAll;

  /// No description provided for @pdfNavOrganizeInsertCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Insert 1 page} other{Insert {count} pages}}'**
  String pdfNavOrganizeInsertCount(int count);

  /// No description provided for @pdfNavOrganizeComplete.
  ///
  /// In en, this message translates to:
  /// **'Organizing Complete'**
  String get pdfNavOrganizeComplete;

  /// No description provided for @pdfNavOrganizeNewSize.
  ///
  /// In en, this message translates to:
  /// **'New PDF size: {size}'**
  String pdfNavOrganizeNewSize(String size);

  /// No description provided for @pdfNavDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get pdfNavDownload;

  /// No description provided for @pdfNavOpenInViewer.
  ///
  /// In en, this message translates to:
  /// **'Open in Viewer'**
  String get pdfNavOpenInViewer;

  /// No description provided for @sigAdvancedSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced settings'**
  String get sigAdvancedSettings;

  /// No description provided for @sigTabDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get sigTabDraw;

  /// No description provided for @sigTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get sigTabSaved;

  /// No description provided for @sigSavedToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Signature saved to Downloads'**
  String get sigSavedToDownloads;

  /// No description provided for @sigCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Signature copied to clipboard'**
  String get sigCopiedToClipboard;

  /// No description provided for @sigSaved.
  ///
  /// In en, this message translates to:
  /// **'Signature saved'**
  String get sigSaved;

  /// No description provided for @sigDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete signature?'**
  String get sigDeleteTitle;

  /// No description provided for @sigDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'This signature will be removed.'**
  String get sigDeleteContent;

  /// No description provided for @sigUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get sigUndo;

  /// No description provided for @sigRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get sigRedo;

  /// No description provided for @sigPng.
  ///
  /// In en, this message translates to:
  /// **'PNG'**
  String get sigPng;

  /// No description provided for @sigSvg.
  ///
  /// In en, this message translates to:
  /// **'SVG'**
  String get sigSvg;

  /// No description provided for @sigAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get sigAdvanced;

  /// No description provided for @sigReduceLines.
  ///
  /// In en, this message translates to:
  /// **'Reduce lines (RDP)'**
  String get sigReduceLines;

  /// No description provided for @sigMoveTolerance.
  ///
  /// In en, this message translates to:
  /// **'Move tolerance'**
  String get sigMoveTolerance;

  /// No description provided for @sigMinWidthFactor.
  ///
  /// In en, this message translates to:
  /// **'Min width factor'**
  String get sigMinWidthFactor;

  /// No description provided for @sigMaxWidthFactor.
  ///
  /// In en, this message translates to:
  /// **'Max width factor'**
  String get sigMaxWidthFactor;

  /// No description provided for @sigVelocitySensitivity.
  ///
  /// In en, this message translates to:
  /// **'Velocity sensitivity'**
  String get sigVelocitySensitivity;

  /// No description provided for @sigVelocityInfluence.
  ///
  /// In en, this message translates to:
  /// **'Velocity influence'**
  String get sigVelocityInfluence;

  /// No description provided for @sigPressureInfluence.
  ///
  /// In en, this message translates to:
  /// **'Pressure influence'**
  String get sigPressureInfluence;

  /// No description provided for @sigWidthSmoothing.
  ///
  /// In en, this message translates to:
  /// **'Width smoothing'**
  String get sigWidthSmoothing;

  /// No description provided for @sigExportDpi.
  ///
  /// In en, this message translates to:
  /// **'Export DPI'**
  String get sigExportDpi;

  /// No description provided for @sigLoad.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get sigLoad;

  /// No description provided for @widgetPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get widgetPasswordLabel;

  /// No description provided for @widgetPasswordShow.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get widgetPasswordShow;

  /// No description provided for @widgetPasswordHide.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get widgetPasswordHide;

  /// No description provided for @widgetFileDropFailedToSelect.
  ///
  /// In en, this message translates to:
  /// **'Failed to select file: {error}'**
  String widgetFileDropFailedToSelect(String error);

  /// No description provided for @widgetFileDropOnlyFilesSupported.
  ///
  /// In en, this message translates to:
  /// **'Only {extensions} files are supported'**
  String widgetFileDropOnlyFilesSupported(String extensions);

  /// No description provided for @widgetFileDropReleaseToLoad.
  ///
  /// In en, this message translates to:
  /// **'Release to load file'**
  String get widgetFileDropReleaseToLoad;

  /// No description provided for @widgetMarkdownReload.
  ///
  /// In en, this message translates to:
  /// **'Reload from disk'**
  String get widgetMarkdownReload;

  /// No description provided for @widgetMarkdownExportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export Markdown'**
  String get widgetMarkdownExportMarkdown;

  /// No description provided for @widgetMarkdownExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get widgetMarkdownExportPdf;

  /// No description provided for @widgetMarkdownUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated: {date}'**
  String widgetMarkdownUpdated(String date);

  /// No description provided for @widgetMarkdownNoContent.
  ///
  /// In en, this message translates to:
  /// **'No additional content'**
  String get widgetMarkdownNoContent;

  /// No description provided for @widgetMarkdownImageEnlarge.
  ///
  /// In en, this message translates to:
  /// **'Tap to enlarge'**
  String get widgetMarkdownImageEnlarge;

  /// No description provided for @widgetImageCopied.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get widgetImageCopied;

  /// No description provided for @widgetImageCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the image.'**
  String get widgetImageCopyFailed;

  /// No description provided for @widgetMarkdownFrontmatter.
  ///
  /// In en, this message translates to:
  /// **'Frontmatter'**
  String get widgetMarkdownFrontmatter;

  /// No description provided for @widgetMarkdownFrontmatterInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid frontmatter YAML: {error}'**
  String widgetMarkdownFrontmatterInvalid(String error);

  /// No description provided for @widgetMarkdownCodeCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get widgetMarkdownCodeCopy;

  /// No description provided for @widgetMarkdownCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get widgetMarkdownCodeCopied;

  /// No description provided for @widgetMarkdownCodeLanguageAuto.
  ///
  /// In en, this message translates to:
  /// **'{language} · auto'**
  String widgetMarkdownCodeLanguageAuto(String language);

  /// No description provided for @widgetMarkdownCodeCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse code'**
  String get widgetMarkdownCodeCollapse;

  /// No description provided for @widgetMarkdownCodeExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand code'**
  String get widgetMarkdownCodeExpand;

  /// No description provided for @widgetMarkdownCodeLines.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line} other{{count} lines}}'**
  String widgetMarkdownCodeLines(int count);

  /// No description provided for @widgetToolChooserOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get widgetToolChooserOpenFile;

  /// No description provided for @widgetToolChooserChooseTool.
  ///
  /// In en, this message translates to:
  /// **'Choose a tool to open:'**
  String get widgetToolChooserChooseTool;

  /// No description provided for @widgetToolChooserAlwaysUseTool.
  ///
  /// In en, this message translates to:
  /// **'Always use this tool for this file type'**
  String get widgetToolChooserAlwaysUseTool;

  /// No description provided for @sectionTitleDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get sectionTitleDevices;

  /// No description provided for @sectionTitleUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get sectionTitleUtilities;

  /// No description provided for @toolNameCalculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get toolNameCalculator;

  /// No description provided for @toolDescCalculator.
  ///
  /// In en, this message translates to:
  /// **'Basic and scientific calculations'**
  String get toolDescCalculator;

  /// No description provided for @toolNameBubbleLevel.
  ///
  /// In en, this message translates to:
  /// **'Bubble Level'**
  String get toolNameBubbleLevel;

  /// No description provided for @toolDescBubbleLevel.
  ///
  /// In en, this message translates to:
  /// **'Precision spirit level using sensors'**
  String get toolDescBubbleLevel;

  /// No description provided for @toolNameEmfDetector.
  ///
  /// In en, this message translates to:
  /// **'EMF Detector'**
  String get toolNameEmfDetector;

  /// No description provided for @toolDescEmfDetector.
  ///
  /// In en, this message translates to:
  /// **'Detect electromagnetic fields'**
  String get toolDescEmfDetector;

  /// No description provided for @toolNameDeviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Device Info'**
  String get toolNameDeviceInfo;

  /// No description provided for @toolDescDeviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Battery, sensors, and system information'**
  String get toolDescDeviceInfo;

  /// No description provided for @toolNameNfcTagLab.
  ///
  /// In en, this message translates to:
  /// **'NFC Tag Lab'**
  String get toolNameNfcTagLab;

  /// No description provided for @toolDescNfcTagLab.
  ///
  /// In en, this message translates to:
  /// **'Scan NFC targets, decode NDEF, classify signatures, and write tags.'**
  String get toolDescNfcTagLab;

  /// No description provided for @toolNamePdfViewer.
  ///
  /// In en, this message translates to:
  /// **'PDF Viewer'**
  String get toolNamePdfViewer;

  /// No description provided for @toolDescPdfViewer.
  ///
  /// In en, this message translates to:
  /// **'View PDF files fullscreen with ease'**
  String get toolDescPdfViewer;

  /// No description provided for @toolNameNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get toolNameNotes;

  /// No description provided for @toolDescNotes.
  ///
  /// In en, this message translates to:
  /// **'Simple note taking tool with Markdown support and backend sync'**
  String get toolDescNotes;

  /// No description provided for @toolNameGroceryList.
  ///
  /// In en, this message translates to:
  /// **'Grocery List'**
  String get toolNameGroceryList;

  /// No description provided for @toolDescGroceryList.
  ///
  /// In en, this message translates to:
  /// **'Create grocery lists with quantities, reusable items, and check-off tracking'**
  String get toolDescGroceryList;

  /// No description provided for @groceryNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items in your grocery list'**
  String get groceryNoItems;

  /// No description provided for @groceryAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get groceryAddItem;

  /// No description provided for @groceryEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get groceryEditItem;

  /// No description provided for @groceryItemName.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get groceryItemName;

  /// No description provided for @groceryAmount.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get groceryAmount;

  /// No description provided for @groceryUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get groceryUnit;

  /// No description provided for @groceryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get groceryAdd;

  /// No description provided for @groceryUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get groceryUpdate;

  /// No description provided for @groceryClearBought.
  ///
  /// In en, this message translates to:
  /// **'Clear bought'**
  String get groceryClearBought;

  /// No description provided for @groceryReAddBought.
  ///
  /// In en, this message translates to:
  /// **'Re-add bought'**
  String get groceryReAddBought;

  /// No description provided for @groceryExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get groceryExport;

  /// No description provided for @groceryImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get groceryImport;

  /// No description provided for @groceryConfirmClearBought.
  ///
  /// In en, this message translates to:
  /// **'Remove {count} bought item(s)?'**
  String groceryConfirmClearBought(int count);

  /// No description provided for @groceryConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String groceryConfirmDelete(String name);

  /// No description provided for @groceryImportComplete.
  ///
  /// In en, this message translates to:
  /// **'Import complete! Imported: {imported}, Skipped: {skipped} (duplicates).'**
  String groceryImportComplete(int imported, int skipped);

  /// No description provided for @groceryImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String groceryImportFailed(String error);

  /// No description provided for @groceryItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{unchecked} to buy, {checked} bought'**
  String groceryItemsCount(int unchecked, int checked);

  /// No description provided for @groceryAllBoughtMovedBack.
  ///
  /// In en, this message translates to:
  /// **'All bought items moved back to list.'**
  String get groceryAllBoughtMovedBack;

  /// No description provided for @grocerySync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get grocerySync;

  /// No description provided for @toolNameMarkdownViewer.
  ///
  /// In en, this message translates to:
  /// **'Markdown Viewer'**
  String get toolNameMarkdownViewer;

  /// No description provided for @toolDescMarkdownViewer.
  ///
  /// In en, this message translates to:
  /// **'View Markdown files fullscreen with ease'**
  String get toolDescMarkdownViewer;

  /// No description provided for @toolNameImageViewer.
  ///
  /// In en, this message translates to:
  /// **'Image Viewer'**
  String get toolNameImageViewer;

  /// No description provided for @toolDescImageViewer.
  ///
  /// In en, this message translates to:
  /// **'View, zoom, resize, and convert image formats'**
  String get toolDescImageViewer;

  /// No description provided for @toolNameFastDrop.
  ///
  /// In en, this message translates to:
  /// **'Fast Drop'**
  String get toolNameFastDrop;

  /// No description provided for @toolDescFastDrop.
  ///
  /// In en, this message translates to:
  /// **'Quickly drop files or paste clipboard data to the server for temporary storage and sharing'**
  String get toolDescFastDrop;

  /// No description provided for @toolNameImagesToPdf.
  ///
  /// In en, this message translates to:
  /// **'Images to PDF'**
  String get toolNameImagesToPdf;

  /// No description provided for @toolDescImagesToPdf.
  ///
  /// In en, this message translates to:
  /// **'Convert multiple images into a single PDF document'**
  String get toolDescImagesToPdf;

  /// No description provided for @toolNameChiptune.
  ///
  /// In en, this message translates to:
  /// **'Chiptune Player'**
  String get toolNameChiptune;

  /// No description provided for @toolDescChiptune.
  ///
  /// In en, this message translates to:
  /// **'Play tracker modules and audio files'**
  String get toolDescChiptune;

  /// No description provided for @toolNameFocusNoise.
  ///
  /// In en, this message translates to:
  /// **'Focus Noise & Breathing'**
  String get toolNameFocusNoise;

  /// No description provided for @toolDescFocusNoise.
  ///
  /// In en, this message translates to:
  /// **'Ambient noise player with guided breathing patterns'**
  String get toolDescFocusNoise;

  /// No description provided for @toolNameSignatures.
  ///
  /// In en, this message translates to:
  /// **'Signature Creator'**
  String get toolNameSignatures;

  /// No description provided for @toolDescSignatures.
  ///
  /// In en, this message translates to:
  /// **'Draw signatures and export them as transparent PNG or SVG'**
  String get toolDescSignatures;

  /// No description provided for @toolNameQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get toolNameQrCode;

  /// No description provided for @toolDescQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR codes with the camera or an image, and create your own'**
  String get toolDescQrCode;

  /// No description provided for @qrTabScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get qrTabScan;

  /// No description provided for @qrTabCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get qrTabCreate;

  /// No description provided for @qrModeCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get qrModeCamera;

  /// No description provided for @qrModeImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get qrModeImage;

  /// No description provided for @qrScannerEngineZxing.
  ///
  /// In en, this message translates to:
  /// **'ZXing'**
  String get qrScannerEngineZxing;

  /// No description provided for @qrScannerEngineMlKit.
  ///
  /// In en, this message translates to:
  /// **'ML Kit'**
  String get qrScannerEngineMlKit;

  /// No description provided for @qrCameraZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get qrCameraZoom;

  /// No description provided for @qrCameraTorch.
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get qrCameraTorch;

  /// No description provided for @qrImagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get qrImagesLabel;

  /// No description provided for @qrScanDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a QR code from an image'**
  String get qrScanDropTitle;

  /// No description provided for @qrScanDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop an image here, or browse to pick one'**
  String get qrScanDropSubtitle;

  /// No description provided for @qrBrowseImage.
  ///
  /// In en, this message translates to:
  /// **'Browse image'**
  String get qrBrowseImage;

  /// No description provided for @qrPasteImage.
  ///
  /// In en, this message translates to:
  /// **'Paste image'**
  String get qrPasteImage;

  /// No description provided for @qrPickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get qrPickFromGallery;

  /// No description provided for @qrNoCodeFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code found in the image'**
  String get qrNoCodeFound;

  /// No description provided for @qrNoImageInClipboard.
  ///
  /// In en, this message translates to:
  /// **'No image in the clipboard'**
  String get qrNoImageInClipboard;

  /// No description provided for @qrScanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get qrScanAgain;

  /// No description provided for @qrResultOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get qrResultOpen;

  /// No description provided for @qrActionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get qrActionCopy;

  /// No description provided for @qrActionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get qrActionShare;

  /// No description provided for @qrCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get qrCopied;

  /// No description provided for @qrOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this content'**
  String get qrOpenFailed;

  /// No description provided for @qrKindLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get qrKindLink;

  /// No description provided for @qrKindWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi network'**
  String get qrKindWifi;

  /// No description provided for @qrKindEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get qrKindEmail;

  /// No description provided for @qrKindPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get qrKindPhone;

  /// No description provided for @qrKindSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get qrKindSms;

  /// No description provided for @qrKindLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get qrKindLocation;

  /// No description provided for @qrKindContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get qrKindContact;

  /// No description provided for @qrKindText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get qrKindText;

  /// No description provided for @qrKindFido.
  ///
  /// In en, this message translates to:
  /// **'Passkey Request'**
  String get qrKindFido;

  /// No description provided for @qrKindOtp.
  ///
  /// In en, this message translates to:
  /// **'2FA / Authenticator'**
  String get qrKindOtp;

  /// No description provided for @qrKindMath.
  ///
  /// In en, this message translates to:
  /// **'Mathematical Expression'**
  String get qrKindMath;

  /// No description provided for @qrKindCoordinate.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get qrKindCoordinate;

  /// No description provided for @qrKindNumber.
  ///
  /// In en, this message translates to:
  /// **'Numeric Value'**
  String get qrKindNumber;

  /// No description provided for @qrResultFulfillPasskey.
  ///
  /// In en, this message translates to:
  /// **'Fulfill Passkey'**
  String get qrResultFulfillPasskey;

  /// No description provided for @qrResultOpenAuthenticator.
  ///
  /// In en, this message translates to:
  /// **'Add to Authenticator'**
  String get qrResultOpenAuthenticator;

  /// No description provided for @qrResultCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get qrResultCalculate;

  /// No description provided for @qrResultShowOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on Map'**
  String get qrResultShowOnMap;

  /// No description provided for @qrResultConvertUnit.
  ///
  /// In en, this message translates to:
  /// **'Convert Unit'**
  String get qrResultConvertUnit;

  /// No description provided for @qrResultUseInCalc.
  ///
  /// In en, this message translates to:
  /// **'Use in Calculator'**
  String get qrResultUseInCalc;

  /// No description provided for @qrResultSimulatePasskey.
  ///
  /// In en, this message translates to:
  /// **'Simulate Passkey'**
  String get qrResultSimulatePasskey;

  /// No description provided for @qrPasskeySimTitle.
  ///
  /// In en, this message translates to:
  /// **'Passkey Simulator'**
  String get qrPasskeySimTitle;

  /// No description provided for @qrPasskeySimSuccess.
  ///
  /// In en, this message translates to:
  /// **'Mock Passkey successfully signed the request!'**
  String get qrPasskeySimSuccess;

  /// No description provided for @qrPasskeySimPrompt.
  ///
  /// In en, this message translates to:
  /// **'Confirm biometric fingerprint or PIN to authorize authentication.'**
  String get qrPasskeySimPrompt;

  /// No description provided for @qrPasskeySimUser.
  ///
  /// In en, this message translates to:
  /// **'User: alice@example.com'**
  String get qrPasskeySimUser;

  /// No description provided for @qrPasskeySimDomain.
  ///
  /// In en, this message translates to:
  /// **'Domain: secure.login'**
  String get qrPasskeySimDomain;

  /// No description provided for @qrTypeText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get qrTypeText;

  /// No description provided for @qrTypeUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get qrTypeUrl;

  /// No description provided for @qrTypeWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get qrTypeWifi;

  /// No description provided for @qrTypeEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get qrTypeEmail;

  /// No description provided for @qrTypePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get qrTypePhone;

  /// No description provided for @qrTypeSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get qrTypeSms;

  /// No description provided for @qrTypeGeo.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get qrTypeGeo;

  /// No description provided for @qrTypeVcard.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get qrTypeVcard;

  /// No description provided for @qrFieldText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get qrFieldText;

  /// No description provided for @qrFieldUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get qrFieldUrl;

  /// No description provided for @qrFieldSsid.
  ///
  /// In en, this message translates to:
  /// **'Network name (SSID)'**
  String get qrFieldSsid;

  /// No description provided for @qrFieldPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get qrFieldPassword;

  /// No description provided for @qrFieldEncryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get qrFieldEncryption;

  /// No description provided for @qrFieldHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden network'**
  String get qrFieldHidden;

  /// No description provided for @qrEncWpa.
  ///
  /// In en, this message translates to:
  /// **'WPA/WPA2'**
  String get qrEncWpa;

  /// No description provided for @qrEncWep.
  ///
  /// In en, this message translates to:
  /// **'WEP'**
  String get qrEncWep;

  /// No description provided for @qrEncNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get qrEncNone;

  /// No description provided for @qrFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get qrFieldEmail;

  /// No description provided for @qrFieldSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get qrFieldSubject;

  /// No description provided for @qrFieldBody.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get qrFieldBody;

  /// No description provided for @qrFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get qrFieldPhone;

  /// No description provided for @qrFieldMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get qrFieldMessage;

  /// No description provided for @qrFieldLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get qrFieldLatitude;

  /// No description provided for @qrFieldLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get qrFieldLongitude;

  /// No description provided for @qrFieldName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get qrFieldName;

  /// No description provided for @qrFieldOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get qrFieldOrganization;

  /// No description provided for @qrCreatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Fill in the fields to generate a QR code'**
  String get qrCreatePlaceholder;

  /// No description provided for @qrEncodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Content is too long to encode as a QR code'**
  String get qrEncodeFailed;

  /// No description provided for @qrActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get qrActionSave;

  /// No description provided for @qrActionCopyImage.
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get qrActionCopyImage;

  /// No description provided for @qrImageCopied.
  ///
  /// In en, this message translates to:
  /// **'QR image copied to clipboard'**
  String get qrImageCopied;

  /// No description provided for @qrCopyImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the QR image'**
  String get qrCopyImageFailed;

  /// No description provided for @qrSavedToDownloads.
  ///
  /// In en, this message translates to:
  /// **'QR code saved to Downloads folder'**
  String get qrSavedToDownloads;

  /// No description provided for @qrSavedTo.
  ///
  /// In en, this message translates to:
  /// **'QR code saved to {path}'**
  String qrSavedTo(String path);

  /// No description provided for @qrSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save QR code: {error}'**
  String qrSaveFailed(String error);

  /// Name of the Document Scanner tool
  ///
  /// In en, this message translates to:
  /// **'Document Scanner'**
  String get toolNameDocumentScanner;

  /// Description of the Document Scanner tool
  ///
  /// In en, this message translates to:
  /// **'Scan documents via camera, adjust crop/skew, apply filters, and compile to PDF'**
  String get toolDescDocumentScanner;

  /// No description provided for @docScanNoPages.
  ///
  /// In en, this message translates to:
  /// **'No scanned pages yet'**
  String get docScanNoPages;

  /// No description provided for @docScanAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add pages using the camera or gallery'**
  String get docScanAddHint;

  /// No description provided for @docScanPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Page {number}'**
  String docScanPageTitle(int number);

  /// No description provided for @docScanFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter: {filter}'**
  String docScanFilterLabel(String filter);

  /// No description provided for @docScanRotationLabel.
  ///
  /// In en, this message translates to:
  /// **'Rot: {rotation}°'**
  String docScanRotationLabel(int rotation);

  /// No description provided for @docScanSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size: {width}x{height}'**
  String docScanSizeLabel(int width, int height);

  /// No description provided for @docScanEditPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Page {number}'**
  String docScanEditPageTitle(int number);

  /// No description provided for @docScanRotateL.
  ///
  /// In en, this message translates to:
  /// **'Rotate L'**
  String get docScanRotateL;

  /// No description provided for @docScanRotateR.
  ///
  /// In en, this message translates to:
  /// **'Rotate R'**
  String get docScanRotateR;

  /// No description provided for @docScanCropWarp.
  ///
  /// In en, this message translates to:
  /// **'Crop & Warp'**
  String get docScanCropWarp;

  /// No description provided for @docScanFiltersHeading.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get docScanFiltersHeading;

  /// No description provided for @docScanFilterOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get docScanFilterOriginal;

  /// No description provided for @docScanFilterGrayscale.
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get docScanFilterGrayscale;

  /// No description provided for @docScanFilterBw.
  ///
  /// In en, this message translates to:
  /// **'B&W'**
  String get docScanFilterBw;

  /// No description provided for @docScanFilterClean.
  ///
  /// In en, this message translates to:
  /// **'Clean Doc'**
  String get docScanFilterClean;

  /// No description provided for @docScanClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear All Pages'**
  String get docScanClearTitle;

  /// No description provided for @docScanClearMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all scanned pages? This cannot be undone.'**
  String get docScanClearMessage;

  /// No description provided for @docScanClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get docScanClearConfirm;

  /// No description provided for @docScanActionScan.
  ///
  /// In en, this message translates to:
  /// **'Scan Page'**
  String get docScanActionScan;

  /// No description provided for @docScanActionGallery.
  ///
  /// In en, this message translates to:
  /// **'Import from Gallery'**
  String get docScanActionGallery;

  /// No description provided for @docScanActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save PDF Document'**
  String get docScanActionSave;

  /// No description provided for @docScanActionPaperless.
  ///
  /// In en, this message translates to:
  /// **'Send to Paperless'**
  String get docScanActionPaperless;

  /// No description provided for @docScanGeneratingPdf.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF Document...'**
  String get docScanGeneratingPdf;

  /// No description provided for @docScanSavedPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF saved to {path}'**
  String docScanSavedPdf(String path);

  /// No description provided for @docScanFailedPdf.
  ///
  /// In en, this message translates to:
  /// **'Failed to save PDF: {error}'**
  String docScanFailedPdf(String error);

  /// No description provided for @docScanFailedCreate.
  ///
  /// In en, this message translates to:
  /// **'PDF creation failed: {error}'**
  String docScanFailedCreate(String error);

  /// No description provided for @docScanFailedCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera capture failed: {error}'**
  String docScanFailedCamera(String error);

  /// No description provided for @docScanFailedGallery.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String docScanFailedGallery(String error);

  /// No description provided for @docScanCropReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to Full'**
  String get docScanCropReset;

  /// No description provided for @docScanCropUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get docScanCropUndo;

  /// No description provided for @docScanCropApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get docScanCropApply;

  /// No description provided for @docScanCropCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get docScanCropCancel;

  /// No description provided for @docScanActionScanMlKit.
  ///
  /// In en, this message translates to:
  /// **'Scan Page (ML Kit)'**
  String get docScanActionScanMlKit;

  /// No description provided for @docScanActionScanStandard.
  ///
  /// In en, this message translates to:
  /// **'Scan Page (Standard)'**
  String get docScanActionScanStandard;

  /// No description provided for @docScanMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Scan Method'**
  String get docScanMethodTitle;

  /// No description provided for @docScanFailedMlKit.
  ///
  /// In en, this message translates to:
  /// **'ML Kit scan failed: {error}'**
  String docScanFailedMlKit(String error);

  /// No description provided for @docScanMlKitUnavailableFallback.
  ///
  /// In en, this message translates to:
  /// **'Document scanner unavailable, using the camera instead.'**
  String get docScanMlKitUnavailableFallback;

  /// No description provided for @toolNameGpsLocationStore.
  ///
  /// In en, this message translates to:
  /// **'GPS Location Store'**
  String get toolNameGpsLocationStore;

  /// No description provided for @toolDescGpsLocationStore.
  ///
  /// In en, this message translates to:
  /// **'Capture and store your current location with notes and map links'**
  String get toolDescGpsLocationStore;

  /// No description provided for @gpsStoreLocateButton.
  ///
  /// In en, this message translates to:
  /// **'Show current location'**
  String get gpsStoreLocateButton;

  /// No description provided for @gpsStoreCurrentTitle.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get gpsStoreCurrentTitle;

  /// No description provided for @gpsStoreSaveThis.
  ///
  /// In en, this message translates to:
  /// **'Save this location'**
  String get gpsStoreSaveThis;

  /// No description provided for @gpsStoreLastSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Last saved location'**
  String get gpsStoreLastSavedTitle;

  /// No description provided for @gpsStoreHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get gpsStoreHistoryTitle;

  /// No description provided for @gpsStoreOpenGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get gpsStoreOpenGoogleMaps;

  /// No description provided for @gpsStoreOpenOsm.
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap'**
  String get gpsStoreOpenOsm;

  /// No description provided for @gpsStoreSourceGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get gpsStoreSourceGps;

  /// No description provided for @gpsStoreSourceApproxIp.
  ///
  /// In en, this message translates to:
  /// **'Approx (IP)'**
  String get gpsStoreSourceApproxIp;

  /// No description provided for @gpsStoreAccuracyMeters.
  ///
  /// In en, this message translates to:
  /// **'±{meters} m'**
  String gpsStoreAccuracyMeters(int meters);

  /// No description provided for @gpsStoreSaveLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get gpsStoreSaveLocationTitle;

  /// No description provided for @gpsStoreEditDescription.
  ///
  /// In en, this message translates to:
  /// **'Edit description'**
  String get gpsStoreEditDescription;

  /// No description provided for @gpsStoreDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get gpsStoreDescriptionLabel;

  /// No description provided for @gpsStoreDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short note (optional)'**
  String get gpsStoreDescriptionHint;

  /// No description provided for @gpsStoreIpFallbackNote.
  ///
  /// In en, this message translates to:
  /// **'Precise GPS was unavailable — this is an approximate position based on your IP address.'**
  String get gpsStoreIpFallbackNote;

  /// No description provided for @gpsStoreLocationSaved.
  ///
  /// In en, this message translates to:
  /// **'Location saved'**
  String get gpsStoreLocationSaved;

  /// No description provided for @gpsStoreCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not determine a location. Check location permissions and connectivity.'**
  String get gpsStoreCaptureFailed;

  /// No description provided for @gpsStoreDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete location'**
  String get gpsStoreDeleteTitle;

  /// No description provided for @gpsStoreDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This location will be permanently removed.'**
  String get gpsStoreDeleteMessage;

  /// No description provided for @gpsStoreEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No locations yet'**
  String get gpsStoreEmptyTitle;

  /// No description provided for @gpsStoreEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Show current location\" to find where you are, then save it.'**
  String get gpsStoreEmptyMessage;

  /// No description provided for @gpsStoreDistanceFromHere.
  ///
  /// In en, this message translates to:
  /// **'Distance and direction from your current position'**
  String get gpsStoreDistanceFromHere;

  /// No description provided for @gpsStoreCompassN.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get gpsStoreCompassN;

  /// No description provided for @gpsStoreCompassNE.
  ///
  /// In en, this message translates to:
  /// **'NE'**
  String get gpsStoreCompassNE;

  /// No description provided for @gpsStoreCompassE.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get gpsStoreCompassE;

  /// No description provided for @gpsStoreCompassSE.
  ///
  /// In en, this message translates to:
  /// **'SE'**
  String get gpsStoreCompassSE;

  /// No description provided for @gpsStoreCompassS.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get gpsStoreCompassS;

  /// No description provided for @gpsStoreCompassSW.
  ///
  /// In en, this message translates to:
  /// **'SW'**
  String get gpsStoreCompassSW;

  /// No description provided for @gpsStoreCompassW.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get gpsStoreCompassW;

  /// No description provided for @gpsStoreCompassNW.
  ///
  /// In en, this message translates to:
  /// **'NW'**
  String get gpsStoreCompassNW;

  /// No description provided for @gpsInfoButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'GPS Hardware Details'**
  String get gpsInfoButtonTooltip;

  /// No description provided for @gpsInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS & Satellite Info'**
  String get gpsInfoTitle;

  /// No description provided for @gpsInfoLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get gpsInfoLatitude;

  /// No description provided for @gpsInfoLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get gpsInfoLongitude;

  /// No description provided for @gpsInfoAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get gpsInfoAltitude;

  /// No description provided for @gpsInfoSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get gpsInfoSpeed;

  /// No description provided for @gpsInfoHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get gpsInfoHeading;

  /// No description provided for @gpsInfoAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get gpsInfoAccuracy;

  /// No description provided for @gpsInfoTimestamp.
  ///
  /// In en, this message translates to:
  /// **'Last Fix Time'**
  String get gpsInfoTimestamp;

  /// No description provided for @gpsInfoProvider.
  ///
  /// In en, this message translates to:
  /// **'Source Provider'**
  String get gpsInfoProvider;

  /// No description provided for @gpsInfoMocked.
  ///
  /// In en, this message translates to:
  /// **'Mocked Location'**
  String get gpsInfoMocked;

  /// No description provided for @gpsInfoPositionDetails.
  ///
  /// In en, this message translates to:
  /// **'Current Position Data'**
  String get gpsInfoPositionDetails;

  /// No description provided for @gpsInfoHardwareDetails.
  ///
  /// In en, this message translates to:
  /// **'GNSS Constellations & Hardware'**
  String get gpsInfoHardwareDetails;

  /// No description provided for @gpsInfoSatelliteCount.
  ///
  /// In en, this message translates to:
  /// **'Visible Satellites'**
  String get gpsInfoSatelliteCount;

  /// No description provided for @gpsInfoSatelliteCountUsed.
  ///
  /// In en, this message translates to:
  /// **'Satellites Used in Fix'**
  String get gpsInfoSatelliteCountUsed;

  /// No description provided for @gpsInfoLocationProviders.
  ///
  /// In en, this message translates to:
  /// **'System Location Providers'**
  String get gpsInfoLocationProviders;

  /// No description provided for @gpsInfoConstellationGps.
  ///
  /// In en, this message translates to:
  /// **'GPS (USA)'**
  String get gpsInfoConstellationGps;

  /// No description provided for @gpsInfoConstellationGlonass.
  ///
  /// In en, this message translates to:
  /// **'GLONASS (Russia)'**
  String get gpsInfoConstellationGlonass;

  /// No description provided for @gpsInfoConstellationGalileo.
  ///
  /// In en, this message translates to:
  /// **'Galileo (EU)'**
  String get gpsInfoConstellationGalileo;

  /// No description provided for @gpsInfoConstellationBeidou.
  ///
  /// In en, this message translates to:
  /// **'BeiDou (China)'**
  String get gpsInfoConstellationBeidou;

  /// No description provided for @gpsInfoConstellationQzss.
  ///
  /// In en, this message translates to:
  /// **'QZSS (Japan)'**
  String get gpsInfoConstellationQzss;

  /// No description provided for @gpsInfoConstellationSbas.
  ///
  /// In en, this message translates to:
  /// **'SBAS'**
  String get gpsInfoConstellationSbas;

  /// No description provided for @gpsInfoConstellationIrnss.
  ///
  /// In en, this message translates to:
  /// **'NavIC / IRNSS (India)'**
  String get gpsInfoConstellationIrnss;

  /// No description provided for @gpsInfoConstellationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown Constellation'**
  String get gpsInfoConstellationUnknown;

  /// No description provided for @gpsInfoStatusScanning.
  ///
  /// In en, this message translates to:
  /// **'Acquiring satellite signals...'**
  String get gpsInfoStatusScanning;

  /// No description provided for @gpsInfoStatusNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Satellite status not supported on this platform.'**
  String get gpsInfoStatusNotAvailable;

  /// No description provided for @gpsInfoSatelliteList.
  ///
  /// In en, this message translates to:
  /// **'Satellite Details'**
  String get gpsInfoSatelliteList;

  /// No description provided for @gpsInfoSatelliteSvid.
  ///
  /// In en, this message translates to:
  /// **'SVID: {svid}'**
  String gpsInfoSatelliteSvid(int svid);

  /// No description provided for @gpsInfoSatelliteCn0.
  ///
  /// In en, this message translates to:
  /// **'SNR: {cn0} dB-Hz'**
  String gpsInfoSatelliteCn0(double cn0);

  /// No description provided for @gpsInfoSatelliteUsed.
  ///
  /// In en, this message translates to:
  /// **'Used in Fix'**
  String get gpsInfoSatelliteUsed;

  /// No description provided for @gpsInfoSatelliteElevation.
  ///
  /// In en, this message translates to:
  /// **'El: {elevation}°'**
  String gpsInfoSatelliteElevation(double elevation);

  /// No description provided for @gpsInfoSatelliteAzimuth.
  ///
  /// In en, this message translates to:
  /// **'Az: {azimuth}°'**
  String gpsInfoSatelliteAzimuth(double azimuth);

  /// No description provided for @gpsInfoProviderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get gpsInfoProviderEnabled;

  /// No description provided for @gpsInfoProviderDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get gpsInfoProviderDisabled;

  /// No description provided for @toolNameChatAi.
  ///
  /// In en, this message translates to:
  /// **'AI Chat'**
  String get toolNameChatAi;

  /// No description provided for @toolDescChatAi.
  ///
  /// In en, this message translates to:
  /// **'Chat with on-device AI model Gemini Nano using ML Kit'**
  String get toolDescChatAi;

  /// No description provided for @chatAiUnsupportedPlatform.
  ///
  /// In en, this message translates to:
  /// **'On-device AI Chat is only supported on Android. Desktop and iOS platforms are not supported by the ML Kit GenAI Prompt API.'**
  String get chatAiUnsupportedPlatform;

  /// No description provided for @chatAiNewChat.
  ///
  /// In en, this message translates to:
  /// **'New Chat'**
  String get chatAiNewChat;

  /// No description provided for @chatAiModelStatus.
  ///
  /// In en, this message translates to:
  /// **'Model Status: {status}'**
  String chatAiModelStatus(String status);

  /// No description provided for @chatAiModelLoading.
  ///
  /// In en, this message translates to:
  /// **'Downloading model... This may take a while.'**
  String get chatAiModelLoading;

  /// No description provided for @chatAiModelReady.
  ///
  /// In en, this message translates to:
  /// **'Model ready'**
  String get chatAiModelReady;

  /// No description provided for @chatAiModelNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Model not downloaded. Tap Download to start.'**
  String get chatAiModelNotDownloaded;

  /// No description provided for @chatAiDownloadButton.
  ///
  /// In en, this message translates to:
  /// **'Download Model'**
  String get chatAiDownloadButton;

  /// No description provided for @chatAiInputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get chatAiInputPlaceholder;

  /// No description provided for @chatAiDeleteSession.
  ///
  /// In en, this message translates to:
  /// **'Delete Session'**
  String get chatAiDeleteSession;

  /// No description provided for @chatAiDeleteSessionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this chat session and all its messages?'**
  String get chatAiDeleteSessionConfirm;

  /// No description provided for @chatAiAttachImage.
  ///
  /// In en, this message translates to:
  /// **'Attach Image'**
  String get chatAiAttachImage;

  /// No description provided for @chatAiAttachDocument.
  ///
  /// In en, this message translates to:
  /// **'Attach Document'**
  String get chatAiAttachDocument;

  /// No description provided for @chatAiAttachTooltip.
  ///
  /// In en, this message translates to:
  /// **'Attach file or image'**
  String get chatAiAttachTooltip;

  /// No description provided for @chatAiHistoryToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatAiHistoryToday;

  /// No description provided for @chatAiHistoryYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatAiHistoryYesterday;

  /// No description provided for @chatAiHistoryLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous 7 days'**
  String get chatAiHistoryLastWeek;

  /// No description provided for @chatAiHistoryLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous 30 days'**
  String get chatAiHistoryLastMonth;

  /// No description provided for @chatAiOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open website'**
  String get chatAiOpenWebsite;

  /// No description provided for @chatAiSessionStarted.
  ///
  /// In en, this message translates to:
  /// **'Started {time}'**
  String chatAiSessionStarted(String time);

  /// No description provided for @chatAiSessionLastActive.
  ///
  /// In en, this message translates to:
  /// **'last active {time}'**
  String chatAiSessionLastActive(String time);

  /// No description provided for @chatAiSessionMessages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message} other{{count} messages}}'**
  String chatAiSessionMessages(int count);

  /// No description provided for @chatAiScrollToStart.
  ///
  /// In en, this message translates to:
  /// **'Jump to start'**
  String get chatAiScrollToStart;

  /// No description provided for @chatAiMessageCopied.
  ///
  /// In en, this message translates to:
  /// **'Message copied'**
  String get chatAiMessageCopied;

  /// No description provided for @chatAiFileDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the file from DeepSeek.'**
  String get chatAiFileDownloadFailed;

  /// No description provided for @chatAiFileUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading and reading file…'**
  String get chatAiFileUploading;

  /// No description provided for @chatAiFileUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Remove the file to send.'**
  String get chatAiFileUploadFailed;

  /// No description provided for @chatAiPrepareButton.
  ///
  /// In en, this message translates to:
  /// **'Prepare AI Core'**
  String get chatAiPrepareButton;

  /// No description provided for @chatAiClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get chatAiClearHistory;

  /// No description provided for @chatAiClearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all messages in this chat?'**
  String get chatAiClearHistoryConfirm;

  /// No description provided for @chatAiThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get chatAiThinking;

  /// No description provided for @chatAiSystemPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'System Prompt'**
  String get chatAiSystemPromptTitle;

  /// No description provided for @chatAiSystemPromptDescription.
  ///
  /// In en, this message translates to:
  /// **'Customize the instructions for the AI model. Leave empty to use the default.'**
  String get chatAiSystemPromptDescription;

  /// No description provided for @chatAiTextSize.
  ///
  /// In en, this message translates to:
  /// **'Chat text size'**
  String get chatAiTextSize;

  /// No description provided for @toolNameHexEditor.
  ///
  /// In en, this message translates to:
  /// **'Hex Editor'**
  String get toolNameHexEditor;

  /// No description provided for @toolDescHexEditor.
  ///
  /// In en, this message translates to:
  /// **'Inspect and edit files in hexadecimal and ASCII views'**
  String get toolDescHexEditor;

  /// No description provided for @hexEditorTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Any file'**
  String get hexEditorTypeLabel;

  /// No description provided for @hexEditorOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open any file'**
  String get hexEditorOpenTitle;

  /// No description provided for @hexEditorDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop any file here'**
  String get hexEditorDropSubtitle;

  /// No description provided for @hexEditorStringsTitle.
  ///
  /// In en, this message translates to:
  /// **'Printable Strings'**
  String get hexEditorStringsTitle;

  /// No description provided for @hexEditorMinLength.
  ///
  /// In en, this message translates to:
  /// **'Minimum Length'**
  String get hexEditorMinLength;

  /// No description provided for @hexEditorScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get hexEditorScan;

  /// No description provided for @hexEditorScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get hexEditorScanning;

  /// No description provided for @hexEditorScannedBytes.
  ///
  /// In en, this message translates to:
  /// **'Scanned {scanned} / {total} bytes'**
  String hexEditorScannedBytes(String scanned, String total);

  /// No description provided for @hexEditorFoundStrings.
  ///
  /// In en, this message translates to:
  /// **'Found {count} strings'**
  String hexEditorFoundStrings(int count);

  /// No description provided for @hexEditorCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get hexEditorCancelled;

  /// No description provided for @hexEditorNoStringsFound.
  ///
  /// In en, this message translates to:
  /// **'No strings found'**
  String get hexEditorNoStringsFound;

  /// No description provided for @hexEditorExportStarted.
  ///
  /// In en, this message translates to:
  /// **'Export started'**
  String get hexEditorExportStarted;

  /// No description provided for @hexEditorExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String hexEditorExportFailed(String error);

  /// No description provided for @hexEditorFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load file: {error}'**
  String hexEditorFailedToLoad(String error);

  /// No description provided for @hexEditorOffset.
  ///
  /// In en, this message translates to:
  /// **'Offset'**
  String get hexEditorOffset;

  /// No description provided for @hexEditorSize.
  ///
  /// In en, this message translates to:
  /// **'Size: {size} bytes'**
  String hexEditorSize(String size);

  /// No description provided for @hexEditorSearchType.
  ///
  /// In en, this message translates to:
  /// **'Search type'**
  String get hexEditorSearchType;

  /// No description provided for @hexEditorSearchHex.
  ///
  /// In en, this message translates to:
  /// **'Hexadecimal'**
  String get hexEditorSearchHex;

  /// No description provided for @hexEditorSearchText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get hexEditorSearchText;

  /// No description provided for @hexEditorSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search pattern'**
  String get hexEditorSearchPlaceholder;

  /// No description provided for @hexEditorShowAscii.
  ///
  /// In en, this message translates to:
  /// **'Show ASCII View'**
  String get hexEditorShowAscii;

  /// No description provided for @hexEditorReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get hexEditorReset;

  /// No description provided for @hexEditorStringsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Strings'**
  String get hexEditorStringsTooltip;

  /// No description provided for @hexEditorSearchNext.
  ///
  /// In en, this message translates to:
  /// **'Next Match'**
  String get hexEditorSearchNext;

  /// No description provided for @hexEditorSearchPrev.
  ///
  /// In en, this message translates to:
  /// **'Prev Match'**
  String get hexEditorSearchPrev;

  /// No description provided for @hexEditorInvalidHex.
  ///
  /// In en, this message translates to:
  /// **'Invalid hex pattern'**
  String get hexEditorInvalidHex;

  /// No description provided for @hexEditorHexLengthEven.
  ///
  /// In en, this message translates to:
  /// **'Hex search must be even length'**
  String get hexEditorHexLengthEven;

  /// No description provided for @hexEditorPatternNotFound.
  ///
  /// In en, this message translates to:
  /// **'Pattern not found'**
  String get hexEditorPatternNotFound;

  /// No description provided for @hexEditorEditByteTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Byte at {offset}'**
  String hexEditorEditByteTitle(String offset);

  /// No description provided for @hexEditorEditByteHex.
  ///
  /// In en, this message translates to:
  /// **'Hex'**
  String get hexEditorEditByteHex;

  /// No description provided for @hexEditorEditByteAscii.
  ///
  /// In en, this message translates to:
  /// **'ASCII'**
  String get hexEditorEditByteAscii;

  /// No description provided for @hexEditorSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get hexEditorSave;

  /// No description provided for @hexEditorDiscardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get hexEditorDiscardChangesTitle;

  /// No description provided for @hexEditorDiscardChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to discard your modifications?'**
  String get hexEditorDiscardChangesMessage;

  /// No description provided for @hexEditorKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get hexEditorKeepEditing;

  /// No description provided for @hexEditorDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get hexEditorDiscard;

  /// No description provided for @toolNameFileConverter.
  ///
  /// In en, this message translates to:
  /// **'File Converter'**
  String get toolNameFileConverter;

  /// No description provided for @toolDescFileConverter.
  ///
  /// In en, this message translates to:
  /// **'Convert documents between DOCX, PDF, HTML, Markdown and text'**
  String get toolDescFileConverter;

  /// No description provided for @fileConverterTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get fileConverterTypeLabel;

  /// No description provided for @fileConverterOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a document'**
  String get fileConverterOpenTitle;

  /// No description provided for @fileConverterDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop a DOCX, PDF, HTML, Markdown or text file here'**
  String get fileConverterDropSubtitle;

  /// No description provided for @fileConverterConvertTo.
  ///
  /// In en, this message translates to:
  /// **'Convert to'**
  String get fileConverterConvertTo;

  /// No description provided for @fileConverterConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get fileConverterConvert;

  /// No description provided for @fileConverterConverting.
  ///
  /// In en, this message translates to:
  /// **'Converting…'**
  String get fileConverterConverting;

  /// No description provided for @fileConverterUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This file type can\'t be converted'**
  String get fileConverterUnsupported;

  /// No description provided for @fileConverterError.
  ///
  /// In en, this message translates to:
  /// **'Conversion failed: {error}'**
  String fileConverterError(String error);

  /// No description provided for @fileConverterFormatDocx.
  ///
  /// In en, this message translates to:
  /// **'Word (DOCX)'**
  String get fileConverterFormatDocx;

  /// No description provided for @fileConverterFormatPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get fileConverterFormatPdf;

  /// No description provided for @fileConverterFormatHtml.
  ///
  /// In en, this message translates to:
  /// **'HTML'**
  String get fileConverterFormatHtml;

  /// No description provided for @fileConverterFormatMd.
  ///
  /// In en, this message translates to:
  /// **'Markdown'**
  String get fileConverterFormatMd;

  /// No description provided for @fileConverterFormatTxt.
  ///
  /// In en, this message translates to:
  /// **'Plain text'**
  String get fileConverterFormatTxt;

  /// No description provided for @toolNameSketchBoard.
  ///
  /// In en, this message translates to:
  /// **'Sketch Board'**
  String get toolNameSketchBoard;

  /// No description provided for @toolDescSketchBoard.
  ///
  /// In en, this message translates to:
  /// **'Infinite-canvas whiteboard with freehand, shapes, text and saved drawings'**
  String get toolDescSketchBoard;

  /// No description provided for @sketchTabDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get sketchTabDraw;

  /// No description provided for @sketchTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get sketchTabSaved;

  /// No description provided for @sketchToolSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get sketchToolSelect;

  /// No description provided for @sketchToolPan.
  ///
  /// In en, this message translates to:
  /// **'Pan'**
  String get sketchToolPan;

  /// No description provided for @sketchToolPen.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get sketchToolPen;

  /// No description provided for @sketchToolLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get sketchToolLine;

  /// No description provided for @sketchToolArrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get sketchToolArrow;

  /// No description provided for @sketchToolRect.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get sketchToolRect;

  /// No description provided for @sketchToolEllipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get sketchToolEllipse;

  /// No description provided for @sketchToolDiamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get sketchToolDiamond;

  /// No description provided for @sketchToolTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get sketchToolTriangle;

  /// No description provided for @sketchToolHexagon.
  ///
  /// In en, this message translates to:
  /// **'Hexagon'**
  String get sketchToolHexagon;

  /// No description provided for @sketchToolDoubleArrow.
  ///
  /// In en, this message translates to:
  /// **'Double arrow'**
  String get sketchToolDoubleArrow;

  /// No description provided for @sketchToolSpeechBubble.
  ///
  /// In en, this message translates to:
  /// **'Speech bubble'**
  String get sketchToolSpeechBubble;

  /// No description provided for @sketchToolCheckmark.
  ///
  /// In en, this message translates to:
  /// **'Checkmark'**
  String get sketchToolCheckmark;

  /// No description provided for @sketchToolText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get sketchToolText;

  /// No description provided for @sketchPropStroke.
  ///
  /// In en, this message translates to:
  /// **'Stroke'**
  String get sketchPropStroke;

  /// No description provided for @sketchPropFill.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get sketchPropFill;

  /// No description provided for @sketchPropWidth.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get sketchPropWidth;

  /// No description provided for @sketchPropText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get sketchPropText;

  /// No description provided for @sketchEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a tool and start drawing'**
  String get sketchEmptyHint;

  /// No description provided for @sketchGalleryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No drawings saved yet.'**
  String get sketchGalleryEmpty;

  /// No description provided for @sketchElementCount.
  ///
  /// In en, this message translates to:
  /// **'{count} elements'**
  String sketchElementCount(int count);

  /// No description provided for @sketchTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Add text'**
  String get sketchTextTitle;

  /// No description provided for @sketchTextHint.
  ///
  /// In en, this message translates to:
  /// **'Type text…'**
  String get sketchTextHint;

  /// No description provided for @sketchSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save drawing'**
  String get sketchSaveTitle;

  /// No description provided for @sketchSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Drawing name'**
  String get sketchSaveHint;

  /// No description provided for @sketchDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Drawing {date}'**
  String sketchDefaultName(String date);

  /// No description provided for @sketchSaved.
  ///
  /// In en, this message translates to:
  /// **'Drawing saved'**
  String get sketchSaved;

  /// No description provided for @sketchNothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to draw yet'**
  String get sketchNothingToExport;

  /// No description provided for @sketchExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export image'**
  String get sketchExportTitle;

  /// No description provided for @sketchExportFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get sketchExportFormat;

  /// No description provided for @sketchExportQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get sketchExportQuality;

  /// No description provided for @sketchExportLossless.
  ///
  /// In en, this message translates to:
  /// **'PNG is lossless — no quality setting.'**
  String get sketchExportLossless;

  /// No description provided for @sketchExportResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get sketchExportResolution;

  /// No description provided for @sketchExportEstimatedSize.
  ///
  /// In en, this message translates to:
  /// **'Estimated size'**
  String get sketchExportEstimatedSize;

  /// No description provided for @sketchCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get sketchCopied;

  /// No description provided for @sketchDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete drawing'**
  String get sketchDeleteTitle;

  /// No description provided for @sketchDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the saved drawing.'**
  String get sketchDeleteContent;

  /// No description provided for @sketchClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear canvas'**
  String get sketchClearTitle;

  /// No description provided for @sketchClearContent.
  ///
  /// In en, this message translates to:
  /// **'Remove everything from the canvas?'**
  String get sketchClearContent;

  /// No description provided for @sketchBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get sketchBackgroundTitle;

  /// No description provided for @sketchBgCheckerboard.
  ///
  /// In en, this message translates to:
  /// **'Checkerboard'**
  String get sketchBgCheckerboard;

  /// No description provided for @sketchBgWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get sketchBgWhite;

  /// No description provided for @sketchBgBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get sketchBgBlack;

  /// No description provided for @sketchMenuBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get sketchMenuBackground;

  /// No description provided for @sketchMenuResetView.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get sketchMenuResetView;

  /// No description provided for @sketchUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get sketchUndo;

  /// No description provided for @sketchRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get sketchRedo;

  /// No description provided for @sketchToolShapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get sketchToolShapes;

  /// No description provided for @sketchColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get sketchColorTitle;

  /// No description provided for @sketchColorOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get sketchColorOpacity;

  /// No description provided for @sketchDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get sketchDiscardTitle;

  /// No description provided for @sketchDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Discard them?'**
  String get sketchDiscardMessage;

  /// No description provided for @sketchDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get sketchDiscard;

  /// No description provided for @sketchKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get sketchKeepEditing;

  /// No description provided for @sketchBringToFront.
  ///
  /// In en, this message translates to:
  /// **'Bring to front'**
  String get sketchBringToFront;

  /// No description provided for @sketchSendToBack.
  ///
  /// In en, this message translates to:
  /// **'Send to back'**
  String get sketchSendToBack;

  /// No description provided for @sketchGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get sketchGroup;

  /// No description provided for @sketchUngroup.
  ///
  /// In en, this message translates to:
  /// **'Ungroup'**
  String get sketchUngroup;

  /// No description provided for @sketchResetRotation.
  ///
  /// In en, this message translates to:
  /// **'Reset rotation'**
  String get sketchResetRotation;

  /// No description provided for @sketchInsertImage.
  ///
  /// In en, this message translates to:
  /// **'Insert image'**
  String get sketchInsertImage;

  /// No description provided for @sketchPasteImage.
  ///
  /// In en, this message translates to:
  /// **'Paste image'**
  String get sketchPasteImage;

  /// No description provided for @sketchNoClipboardImage.
  ///
  /// In en, this message translates to:
  /// **'No image in clipboard'**
  String get sketchNoClipboardImage;

  /// No description provided for @sketchPropBrush.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get sketchPropBrush;

  /// No description provided for @sketchBrushNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get sketchBrushNormal;

  /// No description provided for @sketchBrushShaky.
  ///
  /// In en, this message translates to:
  /// **'Shaky'**
  String get sketchBrushShaky;

  /// No description provided for @sketchBrushNatural.
  ///
  /// In en, this message translates to:
  /// **'Natural'**
  String get sketchBrushNatural;

  /// No description provided for @sketchSelectBox.
  ///
  /// In en, this message translates to:
  /// **'Box select'**
  String get sketchSelectBox;

  /// No description provided for @sketchSelectLasso.
  ///
  /// In en, this message translates to:
  /// **'Lasso select'**
  String get sketchSelectLasso;

  /// No description provided for @sketchResetImageSize.
  ///
  /// In en, this message translates to:
  /// **'Reset image size'**
  String get sketchResetImageSize;

  /// No description provided for @sketchMenuInfo.
  ///
  /// In en, this message translates to:
  /// **'Board info'**
  String get sketchMenuInfo;

  /// No description provided for @sketchInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Sketch Board Information'**
  String get sketchInfoTitle;

  /// No description provided for @sketchInfoViewportSize.
  ///
  /// In en, this message translates to:
  /// **'Viewport Size'**
  String get sketchInfoViewportSize;

  /// No description provided for @sketchInfoContentBounds.
  ///
  /// In en, this message translates to:
  /// **'Content Dimensions'**
  String get sketchInfoContentBounds;

  /// No description provided for @sketchInfoTotalElements.
  ///
  /// In en, this message translates to:
  /// **'Total Elements'**
  String get sketchInfoTotalElements;

  /// No description provided for @sketchInfoZoomLevel.
  ///
  /// In en, this message translates to:
  /// **'Zoom Level'**
  String get sketchInfoZoomLevel;

  /// No description provided for @sketchInfoElementsBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Elements Breakdown'**
  String get sketchInfoElementsBreakdown;

  /// No description provided for @sketchInfoPenElements.
  ///
  /// In en, this message translates to:
  /// **'Pen Elements'**
  String get sketchInfoPenElements;

  /// No description provided for @sketchInfoShapeElements.
  ///
  /// In en, this message translates to:
  /// **'Shape Elements'**
  String get sketchInfoShapeElements;

  /// No description provided for @sketchInfoTextElements.
  ///
  /// In en, this message translates to:
  /// **'Text Elements'**
  String get sketchInfoTextElements;

  /// No description provided for @sketchInfoImageElements.
  ///
  /// In en, this message translates to:
  /// **'Image Elements'**
  String get sketchInfoImageElements;

  /// No description provided for @sketchInfoGroupElements.
  ///
  /// In en, this message translates to:
  /// **'Group Elements'**
  String get sketchInfoGroupElements;

  /// No description provided for @sketchInfoViewOffset.
  ///
  /// In en, this message translates to:
  /// **'Camera Position'**
  String get sketchInfoViewOffset;

  /// No description provided for @sketchInfoUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get sketchInfoUnsavedChanges;

  /// No description provided for @toolNameUnitConverter.
  ///
  /// In en, this message translates to:
  /// **'Unit Converter'**
  String get toolNameUnitConverter;

  /// No description provided for @toolDescUnitConverter.
  ///
  /// In en, this message translates to:
  /// **'Convert between units across many categories'**
  String get toolDescUnitConverter;

  /// No description provided for @ucFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get ucFrom;

  /// No description provided for @ucTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get ucTo;

  /// No description provided for @ucSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap units'**
  String get ucSwap;

  /// No description provided for @ucCopyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get ucCopyResult;

  /// No description provided for @ucCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get ucCopied;

  /// No description provided for @ucValueHint.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get ucValueHint;

  /// No description provided for @ucAllUnits.
  ///
  /// In en, this message translates to:
  /// **'All units'**
  String get ucAllUnits;

  /// No description provided for @ucCatLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get ucCatLength;

  /// No description provided for @ucCatMass.
  ///
  /// In en, this message translates to:
  /// **'Mass'**
  String get ucCatMass;

  /// No description provided for @ucCatTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get ucCatTemperature;

  /// No description provided for @ucCatArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get ucCatArea;

  /// No description provided for @ucCatVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get ucCatVolume;

  /// No description provided for @ucCatSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get ucCatSpeed;

  /// No description provided for @ucCatTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get ucCatTime;

  /// No description provided for @ucCatData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get ucCatData;

  /// No description provided for @ucCatPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get ucCatPressure;

  /// No description provided for @ucCatEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get ucCatEnergy;

  /// No description provided for @ucCatPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get ucCatPower;

  /// No description provided for @ucCatAngle.
  ///
  /// In en, this message translates to:
  /// **'Angle'**
  String get ucCatAngle;

  /// No description provided for @ucCatFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get ucCatFrequency;

  /// No description provided for @ucCatDataRate.
  ///
  /// In en, this message translates to:
  /// **'Data Rate'**
  String get ucCatDataRate;

  /// No description provided for @ucCatFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel Economy'**
  String get ucCatFuel;

  /// No description provided for @ucuMeter.
  ///
  /// In en, this message translates to:
  /// **'Meter'**
  String get ucuMeter;

  /// No description provided for @ucuKilometer.
  ///
  /// In en, this message translates to:
  /// **'Kilometer'**
  String get ucuKilometer;

  /// No description provided for @ucuCentimeter.
  ///
  /// In en, this message translates to:
  /// **'Centimeter'**
  String get ucuCentimeter;

  /// No description provided for @ucuMillimeter.
  ///
  /// In en, this message translates to:
  /// **'Millimeter'**
  String get ucuMillimeter;

  /// No description provided for @ucuMile.
  ///
  /// In en, this message translates to:
  /// **'Mile'**
  String get ucuMile;

  /// No description provided for @ucuYard.
  ///
  /// In en, this message translates to:
  /// **'Yard'**
  String get ucuYard;

  /// No description provided for @ucuFoot.
  ///
  /// In en, this message translates to:
  /// **'Foot'**
  String get ucuFoot;

  /// No description provided for @ucuInch.
  ///
  /// In en, this message translates to:
  /// **'Inch'**
  String get ucuInch;

  /// No description provided for @ucuKilogram.
  ///
  /// In en, this message translates to:
  /// **'Kilogram'**
  String get ucuKilogram;

  /// No description provided for @ucuGram.
  ///
  /// In en, this message translates to:
  /// **'Gram'**
  String get ucuGram;

  /// No description provided for @ucuMilligram.
  ///
  /// In en, this message translates to:
  /// **'Milligram'**
  String get ucuMilligram;

  /// No description provided for @ucuMetricTon.
  ///
  /// In en, this message translates to:
  /// **'Metric ton'**
  String get ucuMetricTon;

  /// No description provided for @ucuPound.
  ///
  /// In en, this message translates to:
  /// **'Pound'**
  String get ucuPound;

  /// No description provided for @ucuOunce.
  ///
  /// In en, this message translates to:
  /// **'Ounce'**
  String get ucuOunce;

  /// No description provided for @ucuStone.
  ///
  /// In en, this message translates to:
  /// **'Stone'**
  String get ucuStone;

  /// No description provided for @ucuUsTon.
  ///
  /// In en, this message translates to:
  /// **'US ton'**
  String get ucuUsTon;

  /// No description provided for @ucuCelsius.
  ///
  /// In en, this message translates to:
  /// **'Celsius'**
  String get ucuCelsius;

  /// No description provided for @ucuFahrenheit.
  ///
  /// In en, this message translates to:
  /// **'Fahrenheit'**
  String get ucuFahrenheit;

  /// No description provided for @ucuKelvin.
  ///
  /// In en, this message translates to:
  /// **'Kelvin'**
  String get ucuKelvin;

  /// No description provided for @ucuRankine.
  ///
  /// In en, this message translates to:
  /// **'Rankine'**
  String get ucuRankine;

  /// No description provided for @ucuSquareMeter.
  ///
  /// In en, this message translates to:
  /// **'Square meter'**
  String get ucuSquareMeter;

  /// No description provided for @ucuSquareKilometer.
  ///
  /// In en, this message translates to:
  /// **'Square kilometer'**
  String get ucuSquareKilometer;

  /// No description provided for @ucuSquareCentimeter.
  ///
  /// In en, this message translates to:
  /// **'Square centimeter'**
  String get ucuSquareCentimeter;

  /// No description provided for @ucuHectare.
  ///
  /// In en, this message translates to:
  /// **'Hectare'**
  String get ucuHectare;

  /// No description provided for @ucuSquareMile.
  ///
  /// In en, this message translates to:
  /// **'Square mile'**
  String get ucuSquareMile;

  /// No description provided for @ucuAcre.
  ///
  /// In en, this message translates to:
  /// **'Acre'**
  String get ucuAcre;

  /// No description provided for @ucuSquareFoot.
  ///
  /// In en, this message translates to:
  /// **'Square foot'**
  String get ucuSquareFoot;

  /// No description provided for @ucuLiter.
  ///
  /// In en, this message translates to:
  /// **'Liter'**
  String get ucuLiter;

  /// No description provided for @ucuMilliliter.
  ///
  /// In en, this message translates to:
  /// **'Milliliter'**
  String get ucuMilliliter;

  /// No description provided for @ucuCubicMeter.
  ///
  /// In en, this message translates to:
  /// **'Cubic meter'**
  String get ucuCubicMeter;

  /// No description provided for @ucuGallonUs.
  ///
  /// In en, this message translates to:
  /// **'Gallon (US)'**
  String get ucuGallonUs;

  /// No description provided for @ucuQuartUs.
  ///
  /// In en, this message translates to:
  /// **'Quart (US)'**
  String get ucuQuartUs;

  /// No description provided for @ucuPintUs.
  ///
  /// In en, this message translates to:
  /// **'Pint (US)'**
  String get ucuPintUs;

  /// No description provided for @ucuCupUs.
  ///
  /// In en, this message translates to:
  /// **'Cup (US)'**
  String get ucuCupUs;

  /// No description provided for @ucuFluidOunceUs.
  ///
  /// In en, this message translates to:
  /// **'Fluid ounce (US)'**
  String get ucuFluidOunceUs;

  /// No description provided for @ucuMeterPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Meter per second'**
  String get ucuMeterPerSecond;

  /// No description provided for @ucuKilometerPerHour.
  ///
  /// In en, this message translates to:
  /// **'Kilometer per hour'**
  String get ucuKilometerPerHour;

  /// No description provided for @ucuMilePerHour.
  ///
  /// In en, this message translates to:
  /// **'Mile per hour'**
  String get ucuMilePerHour;

  /// No description provided for @ucuFootPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Foot per second'**
  String get ucuFootPerSecond;

  /// No description provided for @ucuKnot.
  ///
  /// In en, this message translates to:
  /// **'Knot'**
  String get ucuKnot;

  /// No description provided for @ucuMach.
  ///
  /// In en, this message translates to:
  /// **'Mach'**
  String get ucuMach;

  /// No description provided for @ucuSecond.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get ucuSecond;

  /// No description provided for @ucuMillisecond.
  ///
  /// In en, this message translates to:
  /// **'Millisecond'**
  String get ucuMillisecond;

  /// No description provided for @ucuMinute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get ucuMinute;

  /// No description provided for @ucuHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get ucuHour;

  /// No description provided for @ucuDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get ucuDay;

  /// No description provided for @ucuWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get ucuWeek;

  /// No description provided for @ucuMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get ucuMonth;

  /// No description provided for @ucuYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get ucuYear;

  /// No description provided for @ucuByte.
  ///
  /// In en, this message translates to:
  /// **'Byte'**
  String get ucuByte;

  /// No description provided for @ucuKilobyte.
  ///
  /// In en, this message translates to:
  /// **'Kilobyte'**
  String get ucuKilobyte;

  /// No description provided for @ucuMegabyte.
  ///
  /// In en, this message translates to:
  /// **'Megabyte'**
  String get ucuMegabyte;

  /// No description provided for @ucuGigabyte.
  ///
  /// In en, this message translates to:
  /// **'Gigabyte'**
  String get ucuGigabyte;

  /// No description provided for @ucuTerabyte.
  ///
  /// In en, this message translates to:
  /// **'Terabyte'**
  String get ucuTerabyte;

  /// No description provided for @ucuKibibyte.
  ///
  /// In en, this message translates to:
  /// **'Kibibyte'**
  String get ucuKibibyte;

  /// No description provided for @ucuMebibyte.
  ///
  /// In en, this message translates to:
  /// **'Mebibyte'**
  String get ucuMebibyte;

  /// No description provided for @ucuGibibyte.
  ///
  /// In en, this message translates to:
  /// **'Gibibyte'**
  String get ucuGibibyte;

  /// No description provided for @ucuBit.
  ///
  /// In en, this message translates to:
  /// **'Bit'**
  String get ucuBit;

  /// No description provided for @ucuMegabit.
  ///
  /// In en, this message translates to:
  /// **'Megabit'**
  String get ucuMegabit;

  /// No description provided for @ucuPascal.
  ///
  /// In en, this message translates to:
  /// **'Pascal'**
  String get ucuPascal;

  /// No description provided for @ucuKilopascal.
  ///
  /// In en, this message translates to:
  /// **'Kilopascal'**
  String get ucuKilopascal;

  /// No description provided for @ucuBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get ucuBar;

  /// No description provided for @ucuMillibar.
  ///
  /// In en, this message translates to:
  /// **'Millibar'**
  String get ucuMillibar;

  /// No description provided for @ucuAtmosphere.
  ///
  /// In en, this message translates to:
  /// **'Atmosphere'**
  String get ucuAtmosphere;

  /// No description provided for @ucuTorr.
  ///
  /// In en, this message translates to:
  /// **'Torr'**
  String get ucuTorr;

  /// No description provided for @ucuPsi.
  ///
  /// In en, this message translates to:
  /// **'Pounds per square inch'**
  String get ucuPsi;

  /// No description provided for @ucuMmhg.
  ///
  /// In en, this message translates to:
  /// **'Millimeter of mercury'**
  String get ucuMmhg;

  /// No description provided for @ucuJoule.
  ///
  /// In en, this message translates to:
  /// **'Joule'**
  String get ucuJoule;

  /// No description provided for @ucuKilojoule.
  ///
  /// In en, this message translates to:
  /// **'Kilojoule'**
  String get ucuKilojoule;

  /// No description provided for @ucuCalorie.
  ///
  /// In en, this message translates to:
  /// **'Calorie'**
  String get ucuCalorie;

  /// No description provided for @ucuKilocalorie.
  ///
  /// In en, this message translates to:
  /// **'Kilocalorie'**
  String get ucuKilocalorie;

  /// No description provided for @ucuWattHour.
  ///
  /// In en, this message translates to:
  /// **'Watt hour'**
  String get ucuWattHour;

  /// No description provided for @ucuKilowattHour.
  ///
  /// In en, this message translates to:
  /// **'Kilowatt hour'**
  String get ucuKilowattHour;

  /// No description provided for @ucuElectronvolt.
  ///
  /// In en, this message translates to:
  /// **'Electronvolt'**
  String get ucuElectronvolt;

  /// No description provided for @ucuBtu.
  ///
  /// In en, this message translates to:
  /// **'British thermal unit'**
  String get ucuBtu;

  /// No description provided for @ucuWatt.
  ///
  /// In en, this message translates to:
  /// **'Watt'**
  String get ucuWatt;

  /// No description provided for @ucuKilowatt.
  ///
  /// In en, this message translates to:
  /// **'Kilowatt'**
  String get ucuKilowatt;

  /// No description provided for @ucuMegawatt.
  ///
  /// In en, this message translates to:
  /// **'Megawatt'**
  String get ucuMegawatt;

  /// No description provided for @ucuMilliwatt.
  ///
  /// In en, this message translates to:
  /// **'Milliwatt'**
  String get ucuMilliwatt;

  /// No description provided for @ucuHorsepower.
  ///
  /// In en, this message translates to:
  /// **'Horsepower'**
  String get ucuHorsepower;

  /// No description provided for @ucuMetricHorsepower.
  ///
  /// In en, this message translates to:
  /// **'Metric horsepower'**
  String get ucuMetricHorsepower;

  /// No description provided for @ucuDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get ucuDegree;

  /// No description provided for @ucuRadian.
  ///
  /// In en, this message translates to:
  /// **'Radian'**
  String get ucuRadian;

  /// No description provided for @ucuGradian.
  ///
  /// In en, this message translates to:
  /// **'Gradian'**
  String get ucuGradian;

  /// No description provided for @ucuArcminute.
  ///
  /// In en, this message translates to:
  /// **'Arcminute'**
  String get ucuArcminute;

  /// No description provided for @ucuArcsecond.
  ///
  /// In en, this message translates to:
  /// **'Arcsecond'**
  String get ucuArcsecond;

  /// No description provided for @ucuTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get ucuTurn;

  /// No description provided for @ucuHertz.
  ///
  /// In en, this message translates to:
  /// **'Hertz'**
  String get ucuHertz;

  /// No description provided for @ucuKilohertz.
  ///
  /// In en, this message translates to:
  /// **'Kilohertz'**
  String get ucuKilohertz;

  /// No description provided for @ucuMegahertz.
  ///
  /// In en, this message translates to:
  /// **'Megahertz'**
  String get ucuMegahertz;

  /// No description provided for @ucuGigahertz.
  ///
  /// In en, this message translates to:
  /// **'Gigahertz'**
  String get ucuGigahertz;

  /// No description provided for @ucuRpm.
  ///
  /// In en, this message translates to:
  /// **'Revolutions per minute'**
  String get ucuRpm;

  /// No description provided for @ucuBitPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Bit per second'**
  String get ucuBitPerSecond;

  /// No description provided for @ucuKilobitPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Kilobit per second'**
  String get ucuKilobitPerSecond;

  /// No description provided for @ucuMegabitPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Megabit per second'**
  String get ucuMegabitPerSecond;

  /// No description provided for @ucuGigabitPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Gigabit per second'**
  String get ucuGigabitPerSecond;

  /// No description provided for @ucuBytePerSecond.
  ///
  /// In en, this message translates to:
  /// **'Byte per second'**
  String get ucuBytePerSecond;

  /// No description provided for @ucuKilobytePerSecond.
  ///
  /// In en, this message translates to:
  /// **'Kilobyte per second'**
  String get ucuKilobytePerSecond;

  /// No description provided for @ucuMegabytePerSecond.
  ///
  /// In en, this message translates to:
  /// **'Megabyte per second'**
  String get ucuMegabytePerSecond;

  /// No description provided for @ucuGigabytePerSecond.
  ///
  /// In en, this message translates to:
  /// **'Gigabyte per second'**
  String get ucuGigabytePerSecond;

  /// No description provided for @ucuKmPerLiter.
  ///
  /// In en, this message translates to:
  /// **'Kilometers per liter'**
  String get ucuKmPerLiter;

  /// No description provided for @ucuLiterPer100km.
  ///
  /// In en, this message translates to:
  /// **'Liters per 100 km'**
  String get ucuLiterPer100km;

  /// No description provided for @ucuMpgUs.
  ///
  /// In en, this message translates to:
  /// **'Miles per gallon (US)'**
  String get ucuMpgUs;

  /// No description provided for @ucuMpgUk.
  ///
  /// In en, this message translates to:
  /// **'Miles per gallon (UK)'**
  String get ucuMpgUk;

  /// No description provided for @focusBreathingBox.
  ///
  /// In en, this message translates to:
  /// **'Box 4-4-4-4'**
  String get focusBreathingBox;

  /// No description provided for @focusBreathingRelax.
  ///
  /// In en, this message translates to:
  /// **'Relax 4-7-8'**
  String get focusBreathingRelax;

  /// No description provided for @focusBreathingCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm 5-5'**
  String get focusBreathingCalm;

  /// No description provided for @focusBreathingInhale.
  ///
  /// In en, this message translates to:
  /// **'Inhale'**
  String get focusBreathingInhale;

  /// No description provided for @focusBreathingHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get focusBreathingHold;

  /// No description provided for @focusBreathingExhale.
  ///
  /// In en, this message translates to:
  /// **'Exhale'**
  String get focusBreathingExhale;

  /// No description provided for @focusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get focusReady;

  /// No description provided for @hexEditorModified.
  ///
  /// In en, this message translates to:
  /// **'MODIFIED'**
  String get hexEditorModified;

  /// No description provided for @sketchCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard failed'**
  String get sketchCopyFailed;

  /// No description provided for @sketchExportLabelImage.
  ///
  /// In en, this message translates to:
  /// **'{format} image'**
  String sketchExportLabelImage(String format);

  /// No description provided for @sketchImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get sketchImageLabel;

  /// No description provided for @sigPngImage.
  ///
  /// In en, this message translates to:
  /// **'PNG image'**
  String get sigPngImage;

  /// No description provided for @sigSvgImage.
  ///
  /// In en, this message translates to:
  /// **'SVG image'**
  String get sigSvgImage;

  /// No description provided for @sigCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard failed'**
  String get sigCopyFailed;

  /// No description provided for @chatAiDocumentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get chatAiDocumentsLabel;

  /// No description provided for @toolNameCodeHighlight.
  ///
  /// In en, this message translates to:
  /// **'Code Highlight & Edit'**
  String get toolNameCodeHighlight;

  /// No description provided for @toolDescCodeHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlight syntax and edit code files'**
  String get toolDescCodeHighlight;

  /// No description provided for @codeHighlightPasteCode.
  ///
  /// In en, this message translates to:
  /// **'Paste Code'**
  String get codeHighlightPasteCode;

  /// No description provided for @codeHighlightLoadFile.
  ///
  /// In en, this message translates to:
  /// **'Load File'**
  String get codeHighlightLoadFile;

  /// No description provided for @codeHighlightLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get codeHighlightLanguage;

  /// No description provided for @codeHighlightTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get codeHighlightTheme;

  /// No description provided for @codeHighlightEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Code Editor'**
  String get codeHighlightEditorTitle;

  /// No description provided for @codeHighlightEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Paste code or drop a file here to get started'**
  String get codeHighlightEmptyText;

  /// No description provided for @codeHighlightFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load code: {error}'**
  String codeHighlightFailedToLoad(String error);

  /// No description provided for @codeHighlightCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied to clipboard'**
  String get codeHighlightCopied;

  /// No description provided for @codeHighlightFailedToCopy.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy code: {error}'**
  String codeHighlightFailedToCopy(String error);

  /// No description provided for @codeHighlightTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Text or source code files'**
  String get codeHighlightTypeLabel;

  /// No description provided for @codeHighlightOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open code file'**
  String get codeHighlightOpenTitle;

  /// No description provided for @codeHighlightDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop file here or click to choose'**
  String get codeHighlightDropSubtitle;

  /// No description provided for @codeHighlightOpenInViewer.
  ///
  /// In en, this message translates to:
  /// **'Open in Code Highlighter'**
  String get codeHighlightOpenInViewer;

  /// No description provided for @codeHighlightThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get codeHighlightThemeLight;

  /// No description provided for @codeHighlightThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get codeHighlightThemeDark;

  /// No description provided for @codeHighlightExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Option'**
  String get codeHighlightExportTitle;

  /// No description provided for @codeHighlightExportText.
  ///
  /// In en, this message translates to:
  /// **'Export as Raw Text File'**
  String get codeHighlightExportText;

  /// No description provided for @codeHighlightExportImage.
  ///
  /// In en, this message translates to:
  /// **'Export as Colored Image'**
  String get codeHighlightExportImage;

  /// No description provided for @codeHighlightSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get codeHighlightSaveImage;

  /// No description provided for @codeHighlightCopyImage.
  ///
  /// In en, this message translates to:
  /// **'Copy Image'**
  String get codeHighlightCopyImage;

  /// No description provided for @codeHighlightCopiedImage.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get codeHighlightCopiedImage;

  /// No description provided for @codeHighlightFailedToCopyImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy image: {error}'**
  String codeHighlightFailedToCopyImage(String error);

  /// No description provided for @codeHighlightFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get codeHighlightFormat;

  /// No description provided for @codeHighlightFailedToSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to save image: {error}'**
  String codeHighlightFailedToSaveImage(String error);

  /// No description provided for @codeHighlightExportWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Large Image Warning'**
  String get codeHighlightExportWarningTitle;

  /// No description provided for @codeHighlightExportWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'This file contains {lines} lines. Exporting very long code files as an image may fail to render due to memory limits, or the text might be too small to be readable. We recommend exporting as a raw text file instead.'**
  String codeHighlightExportWarningMessage(int lines);

  /// No description provided for @toolNameBluetoothScanner.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Scanner'**
  String get toolNameBluetoothScanner;

  /// No description provided for @toolDescBluetoothScanner.
  ///
  /// In en, this message translates to:
  /// **'Scan for nearby Bluetooth Low Energy devices and identify them.'**
  String get toolDescBluetoothScanner;

  /// No description provided for @bleStartScan.
  ///
  /// In en, this message translates to:
  /// **'Start Scan'**
  String get bleStartScan;

  /// No description provided for @bleStopScan.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get bleStopScan;

  /// No description provided for @bleStartScanning.
  ///
  /// In en, this message translates to:
  /// **'Start scanning to discover nearby BLE devices'**
  String get bleStartScanning;

  /// No description provided for @bleNoDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get bleNoDevicesFound;

  /// No description provided for @bleClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get bleClearHistory;

  /// No description provided for @bleFilterHighConfidence.
  ///
  /// In en, this message translates to:
  /// **'High Confidence'**
  String get bleFilterHighConfidence;

  /// No description provided for @bleFilterBeacons.
  ///
  /// In en, this message translates to:
  /// **'Beacons'**
  String get bleFilterBeacons;

  /// No description provided for @bleFilterUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get bleFilterUnknown;

  /// No description provided for @bleFilterRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get bleFilterRecent;

  /// No description provided for @bleFilterStrongSignal.
  ///
  /// In en, this message translates to:
  /// **'Strong Signal'**
  String get bleFilterStrongSignal;

  /// No description provided for @bleBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Off'**
  String get bleBluetoothOff;

  /// No description provided for @bleDeviceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device} other{{count} devices}}'**
  String bleDeviceCount(int count);

  /// No description provided for @bleCategoryAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get bleCategoryAudio;

  /// No description provided for @bleCategoryWearables.
  ///
  /// In en, this message translates to:
  /// **'Wearables'**
  String get bleCategoryWearables;

  /// No description provided for @bleCategoryHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get bleCategoryHealth;

  /// No description provided for @bleCategoryFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get bleCategoryFitness;

  /// No description provided for @bleCategoryIoT.
  ///
  /// In en, this message translates to:
  /// **'IoT'**
  String get bleCategoryIoT;

  /// No description provided for @bleCategoryPhones.
  ///
  /// In en, this message translates to:
  /// **'Phones'**
  String get bleCategoryPhones;

  /// No description provided for @bleCategoryComputers.
  ///
  /// In en, this message translates to:
  /// **'Computers'**
  String get bleCategoryComputers;

  /// No description provided for @bleCategoryInput.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get bleCategoryInput;

  /// No description provided for @bleCategoryGaming.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get bleCategoryGaming;

  /// No description provided for @bleCategoryVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get bleCategoryVehicle;

  /// No description provided for @bleCategoryUnidentified.
  ///
  /// In en, this message translates to:
  /// **'Unidentified'**
  String get bleCategoryUnidentified;

  /// No description provided for @bleConfidenceMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get bleConfidenceMedium;

  /// No description provided for @bleConfidenceLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get bleConfidenceLow;

  /// No description provided for @bleDetailConfidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get bleDetailConfidence;

  /// No description provided for @bleDetailCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get bleDetailCategory;

  /// No description provided for @bleDetailType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get bleDetailType;

  /// No description provided for @bleDetailRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get bleDetailRole;

  /// No description provided for @bleDetailRSSI.
  ///
  /// In en, this message translates to:
  /// **'RSSI'**
  String get bleDetailRSSI;

  /// No description provided for @bleDetailDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get bleDetailDistance;

  /// No description provided for @bleDetailManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get bleDetailManufacturer;

  /// No description provided for @bleDetailIdentifiedAs.
  ///
  /// In en, this message translates to:
  /// **'Identified As'**
  String get bleDetailIdentifiedAs;

  /// No description provided for @bleDetailFirstSeen.
  ///
  /// In en, this message translates to:
  /// **'First seen'**
  String get bleDetailFirstSeen;

  /// No description provided for @bleDetailLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get bleDetailLastSeen;

  /// No description provided for @bleDetailSightings.
  ///
  /// In en, this message translates to:
  /// **'Sightings'**
  String get bleDetailSightings;

  /// No description provided for @bleDetailStrongestRSSI.
  ///
  /// In en, this message translates to:
  /// **'Strongest RSSI'**
  String get bleDetailStrongestRSSI;

  /// No description provided for @bleDetailSensorData.
  ///
  /// In en, this message translates to:
  /// **'Sensor Data'**
  String get bleDetailSensorData;

  /// No description provided for @bleDetailTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get bleDetailTemperature;

  /// No description provided for @bleDetailHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get bleDetailHumidity;

  /// No description provided for @bleDetailBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get bleDetailBattery;

  /// No description provided for @bleDetailBeacons.
  ///
  /// In en, this message translates to:
  /// **'Beacons'**
  String get bleDetailBeacons;

  /// No description provided for @bleDetailServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get bleDetailServices;

  /// No description provided for @bleDetailWhyIdentified.
  ///
  /// In en, this message translates to:
  /// **'Why identified'**
  String get bleDetailWhyIdentified;

  /// No description provided for @bleDetailRawData.
  ///
  /// In en, this message translates to:
  /// **'Raw Data'**
  String get bleDetailRawData;

  /// No description provided for @bleTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get bleTimeJustNow;

  /// No description provided for @bleTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String bleTimeMinutesAgo(int minutes);

  /// No description provided for @bleTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String bleTimeHoursAgo(int hours);

  /// No description provided for @bleTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String bleTimeDaysAgo(int days);

  /// No description provided for @toolNameStringTransformer.
  ///
  /// In en, this message translates to:
  /// **'String Transformer'**
  String get toolNameStringTransformer;

  /// No description provided for @toolDescStringTransformer.
  ///
  /// In en, this message translates to:
  /// **'Convert text between various formats: camelCase, snake_case, kebab-case, PascalCase, URL slugs, Base64, Hex, and decode ad URLs.'**
  String get toolDescStringTransformer;

  /// No description provided for @stringTransformerInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Input Text'**
  String get stringTransformerInputLabel;

  /// No description provided for @stringTransformerOutputLabel.
  ///
  /// In en, this message translates to:
  /// **'Output Text'**
  String get stringTransformerOutputLabel;

  /// No description provided for @stringTransformerSelectTransform.
  ///
  /// In en, this message translates to:
  /// **'Select Transformation'**
  String get stringTransformerSelectTransform;

  /// No description provided for @stringTransformerCharsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chars'**
  String stringTransformerCharsCount(int count);

  /// No description provided for @stringTransformerSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap Input/Output'**
  String get stringTransformerSwap;

  /// No description provided for @stringTransformerTypeCamel.
  ///
  /// In en, this message translates to:
  /// **'camelCase'**
  String get stringTransformerTypeCamel;

  /// No description provided for @stringTransformerTypeSnake.
  ///
  /// In en, this message translates to:
  /// **'snake_case'**
  String get stringTransformerTypeSnake;

  /// No description provided for @stringTransformerTypeKebab.
  ///
  /// In en, this message translates to:
  /// **'kebab-case'**
  String get stringTransformerTypeKebab;

  /// No description provided for @stringTransformerTypePascal.
  ///
  /// In en, this message translates to:
  /// **'PascalCase'**
  String get stringTransformerTypePascal;

  /// No description provided for @stringTransformerTypeUrlSlug.
  ///
  /// In en, this message translates to:
  /// **'URL Slug'**
  String get stringTransformerTypeUrlSlug;

  /// No description provided for @stringTransformerTypeBase64Encode.
  ///
  /// In en, this message translates to:
  /// **'Base64 Encode'**
  String get stringTransformerTypeBase64Encode;

  /// No description provided for @stringTransformerTypeBase64Decode.
  ///
  /// In en, this message translates to:
  /// **'Base64 Decode'**
  String get stringTransformerTypeBase64Decode;

  /// No description provided for @stringTransformerTypeHexEncode.
  ///
  /// In en, this message translates to:
  /// **'Hex Encode'**
  String get stringTransformerTypeHexEncode;

  /// No description provided for @stringTransformerTypeHexDecode.
  ///
  /// In en, this message translates to:
  /// **'Hex Decode'**
  String get stringTransformerTypeHexDecode;

  /// No description provided for @stringTransformerTypeAdUrlDecode.
  ///
  /// In en, this message translates to:
  /// **'Ad URL Decode'**
  String get stringTransformerTypeAdUrlDecode;

  /// No description provided for @stringTransformerPlaceholderInput.
  ///
  /// In en, this message translates to:
  /// **'Type or paste text here...'**
  String get stringTransformerPlaceholderInput;

  /// No description provided for @stringTransformerPlaceholderOutput.
  ///
  /// In en, this message translates to:
  /// **'Result will appear here...'**
  String get stringTransformerPlaceholderOutput;

  /// No description provided for @stringTransformerCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get stringTransformerCopied;

  /// No description provided for @stringTransformerFailedToCopy.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy: {error}'**
  String stringTransformerFailedToCopy(String error);

  /// No description provided for @stringTransformerInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String stringTransformerInvalidInput(String message);

  /// No description provided for @stringTransformerNoEmbeddedUrl.
  ///
  /// In en, this message translates to:
  /// **'No embedded URL detected.'**
  String get stringTransformerNoEmbeddedUrl;

  /// No description provided for @toolNameTreadmillControl.
  ///
  /// In en, this message translates to:
  /// **'Treadmill Control'**
  String get toolNameTreadmillControl;

  /// No description provided for @toolDescTreadmillControl.
  ///
  /// In en, this message translates to:
  /// **'Control your treadmill and monitor heart rate via Bluetooth'**
  String get toolDescTreadmillControl;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedLabel;

  /// No description provided for @inclineLabel.
  ///
  /// In en, this message translates to:
  /// **'Incline'**
  String get inclineLabel;

  /// No description provided for @hrLabel.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get hrLabel;

  /// No description provided for @elapsedTime.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get elapsedTime;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @calories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get calories;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout History'**
  String get historyTitle;

  /// No description provided for @workoutStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get workoutStart;

  /// No description provided for @workoutPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get workoutPause;

  /// No description provided for @workoutResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get workoutResume;

  /// No description provided for @workoutStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get workoutStop;

  /// No description provided for @importHistory.
  ///
  /// In en, this message translates to:
  /// **'Import Workouts'**
  String get importHistory;

  /// No description provided for @exportHistory.
  ///
  /// In en, this message translates to:
  /// **'Export Workouts'**
  String get exportHistory;

  /// No description provided for @treadmillHistorySync.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get treadmillHistorySync;

  /// No description provided for @treadmillHistorySyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sync is not enabled. Turn it on in Settings.'**
  String get treadmillHistorySyncDisabled;

  /// No description provided for @treadmillHistorySyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Synced: {pushed} pushed, {pulled} pulled'**
  String treadmillHistorySyncSuccess(int pushed, int pulled);

  /// No description provided for @treadmillHistorySyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String treadmillHistorySyncFailed(String error);

  /// No description provided for @treadmillConnectDevices.
  ///
  /// In en, this message translates to:
  /// **'Connect devices'**
  String get treadmillConnectDevices;

  /// No description provided for @treadmillBadgeTreadmill.
  ///
  /// In en, this message translates to:
  /// **'Treadmill'**
  String get treadmillBadgeTreadmill;

  /// No description provided for @treadmillStatusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get treadmillStatusConnected;

  /// No description provided for @treadmillStatusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get treadmillStatusConnecting;

  /// No description provided for @treadmillStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get treadmillStatusDisconnected;

  /// No description provided for @treadmillSessionRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout still running'**
  String get treadmillSessionRunningTitle;

  /// No description provided for @treadmillSessionRunningMessage.
  ///
  /// In en, this message translates to:
  /// **'Leaving this screen keeps recording in the background - the session is saved automatically and can be recovered even if the app is closed. Stop it now to file it in the history.'**
  String get treadmillSessionRunningMessage;

  /// No description provided for @treadmillKeepRecording.
  ///
  /// In en, this message translates to:
  /// **'Leave, keep recording'**
  String get treadmillKeepRecording;

  /// No description provided for @treadmillStopAndSave.
  ///
  /// In en, this message translates to:
  /// **'Stop and save'**
  String get treadmillStopAndSave;

  /// No description provided for @treadmillRecoveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Unfinished workout found'**
  String get treadmillRecoveredTitle;

  /// No description provided for @treadmillRecoveredMessage.
  ///
  /// In en, this message translates to:
  /// **'A workout of {duration} with {distance} km was still recording when the app closed.'**
  String treadmillRecoveredMessage(String duration, String distance);

  /// No description provided for @treadmillRecoveredResume.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get treadmillRecoveredResume;

  /// No description provided for @treadmillRecoveredSave.
  ///
  /// In en, this message translates to:
  /// **'Save to history'**
  String get treadmillRecoveredSave;

  /// No description provided for @treadmillRecoveredDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get treadmillRecoveredDiscard;

  /// No description provided for @treadmillRecoveredSaved.
  ///
  /// In en, this message translates to:
  /// **'Workout saved to history'**
  String get treadmillRecoveredSaved;

  /// No description provided for @treadmillPublishNow.
  ///
  /// In en, this message translates to:
  /// **'Publish now'**
  String get treadmillPublishNow;

  /// No description provided for @treadmillPublishNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts go to Health Connect when one ends, on a manual sync and when the health dashboard opens, at most once every five minutes.'**
  String get treadmillPublishNowSubtitle;

  /// No description provided for @treadmillPublishDone.
  ///
  /// In en, this message translates to:
  /// **'Published {count} workout(s) to Health Connect'**
  String treadmillPublishDone(int count);

  /// No description provided for @treadmillPublishNothing.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is already up to date'**
  String get treadmillPublishNothing;

  /// No description provided for @treadmillPublishFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} workout(s) could not be published to Health Connect'**
  String treadmillPublishFailed(int count);

  /// No description provided for @treadmillPublishNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Health Connect did not grant write access'**
  String get treadmillPublishNoPermission;

  /// No description provided for @treadmillPublishThrottled.
  ///
  /// In en, this message translates to:
  /// **'Just published — nothing new to send'**
  String get treadmillPublishThrottled;

  /// No description provided for @treadmillPublishDisabled.
  ///
  /// In en, this message translates to:
  /// **'Publishing to Health Connect is switched off'**
  String get treadmillPublishDisabled;

  /// No description provided for @treadmillPublishUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is only available on Android'**
  String get treadmillPublishUnsupported;

  /// No description provided for @treadmillRemoveFromHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Remove workouts from Health Connect'**
  String get treadmillRemoveFromHealthConnect;

  /// No description provided for @treadmillRemoveFromHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deletes everything this app wrote there and publishes it again on the next run.'**
  String get treadmillRemoveFromHealthConnectSubtitle;

  /// No description provided for @treadmillRemoveFromHealthConnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Every treadmill record ToolLab wrote is deleted from Health Connect. Records from other apps are not touched. Distance records are the exception: Health Connect offers no way to delete them here, so they are overwritten on the next publish. Your local workout history stays and is published again on the next run.'**
  String get treadmillRemoveFromHealthConnectConfirm;

  /// No description provided for @treadmillRemoveFromHealthConnectAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get treadmillRemoveFromHealthConnectAction;

  /// No description provided for @treadmillRemoveFromHealthConnectDone.
  ///
  /// In en, this message translates to:
  /// **'Removed — {count} workout(s) will be published again'**
  String treadmillRemoveFromHealthConnectDone(int count);

  /// No description provided for @treadmillRemoveFromHealthConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Removing the Health Connect data failed'**
  String get treadmillRemoveFromHealthConnectFailed;

  /// No description provided for @treadmillHistoryDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get treadmillHistoryDashboard;

  /// No description provided for @treadmillHistoryWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get treadmillHistoryWorkouts;

  /// No description provided for @treadmillHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts saved yet'**
  String get treadmillHistoryEmpty;

  /// No description provided for @treadmillHistoryOverview.
  ///
  /// In en, this message translates to:
  /// **'Your running story'**
  String get treadmillHistoryOverview;

  /// No description provided for @treadmillHistoryOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every recorded workout, in one place.'**
  String get treadmillHistoryOverviewSubtitle;

  /// No description provided for @treadmillHistoryLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get treadmillHistoryLastSevenDays;

  /// No description provided for @treadmillHistoryDistanceLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Distance in the last 7 days'**
  String get treadmillHistoryDistanceLastSevenDays;

  /// No description provided for @treadmillHistoryDistanceChartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily distance with a seven-day trend'**
  String get treadmillHistoryDistanceChartSubtitle;

  /// No description provided for @treadmillHistoryTotalDistance.
  ///
  /// In en, this message translates to:
  /// **'Total distance'**
  String get treadmillHistoryTotalDistance;

  /// No description provided for @treadmillHistoryTotalDuration.
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get treadmillHistoryTotalDuration;

  /// No description provided for @treadmillHistoryTotalCalories.
  ///
  /// In en, this message translates to:
  /// **'Total calories'**
  String get treadmillHistoryTotalCalories;

  /// No description provided for @treadmillHistoryAverageSpeed.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get treadmillHistoryAverageSpeed;

  /// No description provided for @treadmillHistoryWorkoutCount.
  ///
  /// In en, this message translates to:
  /// **'Total workouts'**
  String get treadmillHistoryWorkoutCount;

  /// No description provided for @treadmillHistoryScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Dashboard screenshot'**
  String get treadmillHistoryScreenshot;

  /// No description provided for @treadmillHistorySaveScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Save screenshot'**
  String get treadmillHistorySaveScreenshot;

  /// No description provided for @treadmillHistoryShareScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Share screenshot'**
  String get treadmillHistoryShareScreenshot;

  /// No description provided for @treadmillHistoryScreenshotFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create dashboard screenshot'**
  String get treadmillHistoryScreenshotFailed;

  /// No description provided for @treadmillHistoryGenerateReport.
  ///
  /// In en, this message translates to:
  /// **'Generate PDF report'**
  String get treadmillHistoryGenerateReport;

  /// No description provided for @treadmillHistoryReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Treadmill Workout Report'**
  String get treadmillHistoryReportTitle;

  /// No description provided for @treadmillHistoryReportGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get treadmillHistoryReportGenerated;

  /// No description provided for @treadmillHistoryReportDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get treadmillHistoryReportDate;

  /// No description provided for @treadmillHistoryReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate workout report'**
  String get treadmillHistoryReportFailed;

  /// No description provided for @treadmillHistoryTotalWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Total workouts'**
  String get treadmillHistoryTotalWorkouts;

  /// No description provided for @treadmillHistoryLongestDuration.
  ///
  /// In en, this message translates to:
  /// **'Longest duration'**
  String get treadmillHistoryLongestDuration;

  /// No description provided for @treadmillHistoryMostCalories.
  ///
  /// In en, this message translates to:
  /// **'Most calories'**
  String get treadmillHistoryMostCalories;

  /// No description provided for @treadmillHistoryMostSteps.
  ///
  /// In en, this message translates to:
  /// **'Most steps'**
  String get treadmillHistoryMostSteps;

  /// No description provided for @treadmillHistoryHeartRateLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Average heart rate in the last 7 days'**
  String get treadmillHistoryHeartRateLastSevenDays;

  /// No description provided for @treadmillHistoryAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get treadmillHistoryAllTime;

  /// No description provided for @treadmillHistoryPersonalBests.
  ///
  /// In en, this message translates to:
  /// **'Personal bests'**
  String get treadmillHistoryPersonalBests;

  /// No description provided for @treadmillHistoryLongestRun.
  ///
  /// In en, this message translates to:
  /// **'Longest run'**
  String get treadmillHistoryLongestRun;

  /// No description provided for @treadmillHistoryTopSpeed.
  ///
  /// In en, this message translates to:
  /// **'Top speed'**
  String get treadmillHistoryTopSpeed;

  /// No description provided for @treadmillHistoryAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get treadmillHistoryAverage;

  /// No description provided for @treadmillHistoryAverageHr.
  ///
  /// In en, this message translates to:
  /// **'Avg HR'**
  String get treadmillHistoryAverageHr;

  /// No description provided for @treadmillHistoryHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get treadmillHistoryHeartRate;

  /// No description provided for @treadmillHistoryHeartRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All-time workout intensity, with a last 7-day trend below'**
  String get treadmillHistoryHeartRateSubtitle;

  /// No description provided for @treadmillHistoryRestingAverage.
  ///
  /// In en, this message translates to:
  /// **'Workout average'**
  String get treadmillHistoryRestingAverage;

  /// No description provided for @treadmillHistoryPeakHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Highest peak'**
  String get treadmillHistoryPeakHeartRate;

  /// No description provided for @treadmillHistoryImportNoNewWorkouts.
  ///
  /// In en, this message translates to:
  /// **'All workouts from this backup are already saved'**
  String get treadmillHistoryImportNoNewWorkouts;

  /// No description provided for @treadmillHistoryImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully imported {count} workouts'**
  String treadmillHistoryImportSuccess(int count);

  /// No description provided for @treadmillDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Details'**
  String get treadmillDetailsTitle;

  /// No description provided for @treadmillScreenshotCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get treadmillScreenshotCopy;

  /// No description provided for @treadmillScreenshotCopied.
  ///
  /// In en, this message translates to:
  /// **'Screenshot copied to clipboard'**
  String get treadmillScreenshotCopied;

  /// No description provided for @treadmillScreenshotCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy screenshot to clipboard'**
  String get treadmillScreenshotCopyFailed;

  /// No description provided for @treadmillDetailsScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Workout screenshot'**
  String get treadmillDetailsScreenshot;

  /// No description provided for @treadmillDetailsScreenshotFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create workout screenshot'**
  String get treadmillDetailsScreenshotFailed;

  /// No description provided for @treadmillDetailsDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get treadmillDetailsDuration;

  /// No description provided for @treadmillDetailsPaceUnit.
  ///
  /// In en, this message translates to:
  /// **'min/km'**
  String get treadmillDetailsPaceUnit;

  /// No description provided for @treadmillDetailsAvgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get treadmillDetailsAvgSpeed;

  /// No description provided for @treadmillDetailsMaxSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get treadmillDetailsMaxSpeed;

  /// No description provided for @treadmillDetailsAvgHr.
  ///
  /// In en, this message translates to:
  /// **'Avg heart rate'**
  String get treadmillDetailsAvgHr;

  /// No description provided for @treadmillDetailsMaxHr.
  ///
  /// In en, this message translates to:
  /// **'Max heart rate'**
  String get treadmillDetailsMaxHr;

  /// No description provided for @treadmillDetailsMinHr.
  ///
  /// In en, this message translates to:
  /// **'Min heart rate'**
  String get treadmillDetailsMinHr;

  /// No description provided for @treadmillDetailsCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get treadmillDetailsCalories;

  /// No description provided for @treadmillDetailsSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get treadmillDetailsSteps;

  /// No description provided for @treadmillDetailsAvgIncline.
  ///
  /// In en, this message translates to:
  /// **'Avg incline'**
  String get treadmillDetailsAvgIncline;

  /// No description provided for @treadmillDetailsMaxIncline.
  ///
  /// In en, this message translates to:
  /// **'Max incline'**
  String get treadmillDetailsMaxIncline;

  /// No description provided for @treadmillDetailsSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get treadmillDetailsSpeed;

  /// No description provided for @treadmillDetailsChart.
  ///
  /// In en, this message translates to:
  /// **'Speed & heart rate'**
  String get treadmillDetailsChart;

  /// No description provided for @treadmillDetailsIncline.
  ///
  /// In en, this message translates to:
  /// **'Incline'**
  String get treadmillDetailsIncline;

  /// No description provided for @treadmillDetailsZones.
  ///
  /// In en, this message translates to:
  /// **'Heart rate zones'**
  String get treadmillDetailsZones;

  /// No description provided for @treadmillDetailsZone1.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get treadmillDetailsZone1;

  /// No description provided for @treadmillDetailsZone2.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get treadmillDetailsZone2;

  /// No description provided for @treadmillDetailsZone3.
  ///
  /// In en, this message translates to:
  /// **'Aerobic'**
  String get treadmillDetailsZone3;

  /// No description provided for @treadmillDetailsZone4.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get treadmillDetailsZone4;

  /// No description provided for @treadmillDetailsZone5.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get treadmillDetailsZone5;

  /// No description provided for @treadmillDetailsSplits.
  ///
  /// In en, this message translates to:
  /// **'Kilometer splits'**
  String get treadmillDetailsSplits;

  /// No description provided for @treadmillDetailsSplitKm.
  ///
  /// In en, this message translates to:
  /// **'Km'**
  String get treadmillDetailsSplitKm;

  /// No description provided for @treadmillDetailsSplitTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get treadmillDetailsSplitTime;

  /// No description provided for @treadmillDetailsSplitPace.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get treadmillDetailsSplitPace;

  /// No description provided for @treadmillDetailsSplitHr.
  ///
  /// In en, this message translates to:
  /// **'HR'**
  String get treadmillDetailsSplitHr;

  /// No description provided for @treadmillDetailsNoSamples.
  ///
  /// In en, this message translates to:
  /// **'No detailed samples were recorded for this workout'**
  String get treadmillDetailsNoSamples;

  /// No description provided for @toolNameAudioLab.
  ///
  /// In en, this message translates to:
  /// **'Audio Lab'**
  String get toolNameAudioLab;

  /// No description provided for @toolDescAudioLab.
  ///
  /// In en, this message translates to:
  /// **'Locate, mask, analyze, and generate audio signals'**
  String get toolDescAudioLab;

  /// No description provided for @sfTitleFinder.
  ///
  /// In en, this message translates to:
  /// **'Finder'**
  String get sfTitleFinder;

  /// No description provided for @sfTitleCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get sfTitleCounter;

  /// No description provided for @sfTitleGenerator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get sfTitleGenerator;

  /// No description provided for @sfModeTracker.
  ///
  /// In en, this message translates to:
  /// **'Locate'**
  String get sfModeTracker;

  /// No description provided for @sfModeCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get sfModeCounter;

  /// No description provided for @sfModeGenerator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get sfModeGenerator;

  /// No description provided for @sfStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get sfStop;

  /// No description provided for @sfPlaybackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get sfPlaybackSpeed;

  /// No description provided for @sfPlayTone.
  ///
  /// In en, this message translates to:
  /// **'Play tone'**
  String get sfPlayTone;

  /// No description provided for @sfPlayCounter.
  ///
  /// In en, this message translates to:
  /// **'Play counter tone'**
  String get sfPlayCounter;

  /// No description provided for @sfMicDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission needed'**
  String get sfMicDeniedTitle;

  /// No description provided for @sfMicDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Grant microphone access to locate and analyze room sounds.'**
  String get sfMicDeniedBody;

  /// No description provided for @sfMicUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone capture unavailable'**
  String get sfMicUnavailableTitle;

  /// No description provided for @sfMicUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Live microphone analysis isn\'t supported on this platform. The frequency generator still works.'**
  String get sfMicUnavailableBody;

  /// No description provided for @sfGrantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant access'**
  String get sfGrantPermission;

  /// No description provided for @sfOpenGenerator.
  ///
  /// In en, this message translates to:
  /// **'Open generator'**
  String get sfOpenGenerator;

  /// No description provided for @sfTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Locate the source'**
  String get sfTrackerTitle;

  /// No description provided for @sfLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get sfLevel;

  /// No description provided for @sfDominant.
  ///
  /// In en, this message translates to:
  /// **'Dominant'**
  String get sfDominant;

  /// No description provided for @sfPeakHold.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get sfPeakHold;

  /// No description provided for @sfGuidanceHotter.
  ///
  /// In en, this message translates to:
  /// **'Getting warmer — closer to the source'**
  String get sfGuidanceHotter;

  /// No description provided for @sfGuidanceColder.
  ///
  /// In en, this message translates to:
  /// **'Getting colder — moving away'**
  String get sfGuidanceColder;

  /// No description provided for @sfGuidanceSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady — move to change the reading'**
  String get sfGuidanceSteady;

  /// No description provided for @sfGuidanceSilent.
  ///
  /// In en, this message translates to:
  /// **'Too quiet — no clear sound detected'**
  String get sfGuidanceSilent;

  /// No description provided for @sfSetReference.
  ///
  /// In en, this message translates to:
  /// **'Mark spot'**
  String get sfSetReference;

  /// No description provided for @sfClearReference.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get sfClearReference;

  /// No description provided for @sfResetPeak.
  ///
  /// In en, this message translates to:
  /// **'Reset peak'**
  String get sfResetPeak;

  /// No description provided for @sfVsReference.
  ///
  /// In en, this message translates to:
  /// **'vs. marked spot'**
  String get sfVsReference;

  /// No description provided for @sfSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Spectrum'**
  String get sfSpectrum;

  /// No description provided for @sfCounterTitle.
  ///
  /// In en, this message translates to:
  /// **'Counter / mask tone'**
  String get sfCounterTitle;

  /// No description provided for @sfCounterDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'A phone speaker can\'t truly cancel room noise. This plays a matching tone (optionally phase-inverted) plus optional masking noise to make the sound less noticeable.'**
  String get sfCounterDisclaimer;

  /// No description provided for @sfDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get sfDetected;

  /// No description provided for @sfUseDetected.
  ///
  /// In en, this message translates to:
  /// **'Use detected'**
  String get sfUseDetected;

  /// No description provided for @sfCounterMicOff.
  ///
  /// In en, this message translates to:
  /// **'Microphone analysis is off — set the target frequency manually below.'**
  String get sfCounterMicOff;

  /// No description provided for @sfTargetFrequency.
  ///
  /// In en, this message translates to:
  /// **'Target frequency'**
  String get sfTargetFrequency;

  /// No description provided for @sfWaveform.
  ///
  /// In en, this message translates to:
  /// **'Waveform'**
  String get sfWaveform;

  /// No description provided for @sfPhase.
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get sfPhase;

  /// No description provided for @sfInvertPhase.
  ///
  /// In en, this message translates to:
  /// **'Invert phase (180°)'**
  String get sfInvertPhase;

  /// No description provided for @sfMaskNoise.
  ///
  /// In en, this message translates to:
  /// **'Masking noise'**
  String get sfMaskNoise;

  /// No description provided for @sfVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get sfVolume;

  /// No description provided for @sfGeneratorTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequency generator'**
  String get sfGeneratorTitle;

  /// No description provided for @sfGeneratorHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a frequency and waveform to generate a pure test tone.'**
  String get sfGeneratorHint;

  /// No description provided for @sfTitleDoppler.
  ///
  /// In en, this message translates to:
  /// **'Doppler'**
  String get sfTitleDoppler;

  /// No description provided for @sfModeDoppler.
  ///
  /// In en, this message translates to:
  /// **'Doppler'**
  String get sfModeDoppler;

  /// No description provided for @sfDopplerTitle.
  ///
  /// In en, this message translates to:
  /// **'Doppler Effect Analysis'**
  String get sfDopplerTitle;

  /// No description provided for @sfDopplerExplanation.
  ///
  /// In en, this message translates to:
  /// **'Record a passing tone (like a car horn or siren) to estimate its speed, frequency, and distance, or load a previously saved WAV audio clip.'**
  String get sfDopplerExplanation;

  /// No description provided for @sfDopplerLoadClip.
  ///
  /// In en, this message translates to:
  /// **'Load WAV Clip'**
  String get sfDopplerLoadClip;

  /// No description provided for @sfDopplerVelocity.
  ///
  /// In en, this message translates to:
  /// **'Velocity'**
  String get sfDopplerVelocity;

  /// No description provided for @sfDopplerDistance.
  ///
  /// In en, this message translates to:
  /// **'Closest Distance'**
  String get sfDopplerDistance;

  /// No description provided for @sfDopplerSourceFreq.
  ///
  /// In en, this message translates to:
  /// **'Source Frequency'**
  String get sfDopplerSourceFreq;

  /// No description provided for @sfDopplerInflection.
  ///
  /// In en, this message translates to:
  /// **'Inflection Time'**
  String get sfDopplerInflection;

  /// No description provided for @sfDopplerTemp.
  ///
  /// In en, this message translates to:
  /// **'Air Temperature'**
  String get sfDopplerTemp;

  /// No description provided for @sfDopplerSpeedOfSound.
  ///
  /// In en, this message translates to:
  /// **'Speed of Sound'**
  String get sfDopplerSpeedOfSound;

  /// No description provided for @sfDopplerParameters.
  ///
  /// In en, this message translates to:
  /// **'Model Parameters'**
  String get sfDopplerParameters;

  /// No description provided for @sfDopplerStatusNoData.
  ///
  /// In en, this message translates to:
  /// **'No audio clip recorded yet. Start recording above or load a demo.'**
  String get sfDopplerStatusNoData;

  /// No description provided for @sfDopplerStatusAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing audio clip...'**
  String get sfDopplerStatusAnalyzing;

  /// No description provided for @sfDopplerStatusSuccess.
  ///
  /// In en, this message translates to:
  /// **'Analysis complete. Adjust markers to align the theoretical model (solid line) with the recorded peak frequencies (purple dots).'**
  String get sfDopplerStatusSuccess;

  /// No description provided for @sfDopplerGraphTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequency vs. Time'**
  String get sfDopplerGraphTitle;

  /// No description provided for @sfDopplerInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Understanding the Doppler Graph'**
  String get sfDopplerInfoTitle;

  /// No description provided for @sfDopplerInfoContent.
  ///
  /// In en, this message translates to:
  /// **'• X-Axis (Horizontal): Time in seconds.\n• Y-Axis (Vertical): Frequency in Hertz (Hz).\n• Dots: Detected peak frequencies from the recorded clip.\n• Solid Line: Theoretical Doppler model curve.\n• Vertical Line (t₀): Time of closest approach.\n\nGoal: Adjust the parameters to align the solid line with the dots.'**
  String get sfDopplerInfoContent;

  /// No description provided for @sfWaveSine.
  ///
  /// In en, this message translates to:
  /// **'Sine'**
  String get sfWaveSine;

  /// No description provided for @sfWaveSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get sfWaveSquare;

  /// No description provided for @sfWaveTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get sfWaveTriangle;

  /// No description provided for @sfWaveSawtooth.
  ///
  /// In en, this message translates to:
  /// **'Sawtooth'**
  String get sfWaveSawtooth;

  /// No description provided for @sfToneNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Tone active'**
  String get sfToneNotificationTitle;

  /// No description provided for @sfToneNotificationText.
  ///
  /// In en, this message translates to:
  /// **'ToolLab is generating a tone'**
  String get sfToneNotificationText;

  /// No description provided for @sfSleepNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep sound recorder'**
  String get sfSleepNotificationTitle;

  /// No description provided for @sfSleepNotificationText.
  ///
  /// In en, this message translates to:
  /// **'Recording sleep sounds'**
  String get sfSleepNotificationText;

  /// No description provided for @sfSleepRecorderTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Sound Recorder'**
  String get sfSleepRecorderTitle;

  /// No description provided for @sfSleepRecorderIntro.
  ///
  /// In en, this message translates to:
  /// **'Records only chunks with sound and discards silence to save space. Place the phone near the bed, plug in the charger, then turn off the screen.'**
  String get sfSleepRecorderIntro;

  /// No description provided for @sfSleepMicUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Microphone not available.'**
  String get sfSleepMicUnavailable;

  /// No description provided for @sfSleepStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Recording could not be started.'**
  String get sfSleepStartFailed;

  /// No description provided for @sfSleepLiveActive.
  ///
  /// In en, this message translates to:
  /// **'Live: {db} dB · Last sound: {last}'**
  String sfSleepLiveActive(Object db, Object last);

  /// No description provided for @sfSleepLiveIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle · live level {db} dB'**
  String sfSleepLiveIdle(Object db);

  /// No description provided for @sfSleepNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get sfSleepNone;

  /// No description provided for @sfSleepDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration:'**
  String get sfSleepDurationLabel;

  /// No description provided for @sfSleepTimerHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String sfSleepTimerHours(int hours);

  /// No description provided for @sfSleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sfSleepTimerMinutes(int minutes);

  /// No description provided for @sfSleepTimerHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String sfSleepTimerHoursMinutes(int hours, int minutes);

  /// No description provided for @sfSleepTimerCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get sfSleepTimerCustom;

  /// No description provided for @sfSleepTimerCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Recording duration'**
  String get sfSleepTimerCustomTitle;

  /// No description provided for @sfSleepTimerHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get sfSleepTimerHoursLabel;

  /// No description provided for @sfSleepTimerMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get sfSleepTimerMinutesLabel;

  /// No description provided for @sfSleepEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Stops at {time}'**
  String sfSleepEndsAt(Object time);

  /// No description provided for @sfSleepGraceLabel.
  ///
  /// In en, this message translates to:
  /// **'Grace period:'**
  String get sfSleepGraceLabel;

  /// No description provided for @sfSleepGraceOff.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get sfSleepGraceOff;

  /// No description provided for @sfSleepGraceHint.
  ///
  /// In en, this message translates to:
  /// **'Recording starts only after the grace period, so the sounds of falling asleep are not recorded.'**
  String get sfSleepGraceHint;

  /// No description provided for @sfSleepGraceCountdown.
  ///
  /// In en, this message translates to:
  /// **'Recording starts in {time} (at {at})'**
  String sfSleepGraceCountdown(Object at, Object time);

  /// No description provided for @sfSleepGraceSkip.
  ///
  /// In en, this message translates to:
  /// **'Start recording now'**
  String get sfSleepGraceSkip;

  /// No description provided for @sfSleepChunkLabel.
  ///
  /// In en, this message translates to:
  /// **'Chunk length:'**
  String get sfSleepChunkLabel;

  /// No description provided for @sfSleepChunkSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String sfSleepChunkSeconds(int seconds);

  /// No description provided for @sfSleepChunkHint.
  ///
  /// In en, this message translates to:
  /// **'Shorter chunks place sounds more precisely; longer chunks create fewer files.'**
  String get sfSleepChunkHint;

  /// No description provided for @sfSleepNotificationWaiting.
  ///
  /// In en, this message translates to:
  /// **'Recording starts at {time}'**
  String sfSleepNotificationWaiting(Object time);

  /// No description provided for @sfSleepFinishing.
  ///
  /// In en, this message translates to:
  /// **'Saving and syncing the session…'**
  String get sfSleepFinishing;

  /// No description provided for @sfSleepThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Threshold: {db} dB ({amp})'**
  String sfSleepThresholdLabel(Object amp, Object db);

  /// No description provided for @sfSleepLastPeak.
  ///
  /// In en, this message translates to:
  /// **'Last chunk peak: {db} dB ({amp})'**
  String sfSleepLastPeak(Object amp, Object db);

  /// No description provided for @sfSleepPeakVsThreshold.
  ///
  /// In en, this message translates to:
  /// **'Last chunk peak: {peak} (threshold {threshold})'**
  String sfSleepPeakVsThreshold(Object peak, Object threshold);

  /// No description provided for @sfSleepCalibrate.
  ///
  /// In en, this message translates to:
  /// **'Calibrate to ambient noise'**
  String get sfSleepCalibrate;

  /// No description provided for @sfSleepAdaptive.
  ///
  /// In en, this message translates to:
  /// **'Adaptive threshold'**
  String get sfSleepAdaptive;

  /// No description provided for @sfSleepCaptureNote.
  ///
  /// In en, this message translates to:
  /// **'Noise suppression, echo cancellation and auto-gain are disabled for capture.'**
  String get sfSleepCaptureNote;

  /// No description provided for @sfSleepStart.
  ///
  /// In en, this message translates to:
  /// **'Start sleep recording'**
  String get sfSleepStart;

  /// No description provided for @sfSleepViewSessions.
  ///
  /// In en, this message translates to:
  /// **'View sessions'**
  String get sfSleepViewSessions;

  /// No description provided for @sfSleepElapsed.
  ///
  /// In en, this message translates to:
  /// **'Recording… elapsed {time}'**
  String sfSleepElapsed(Object time);

  /// No description provided for @sfSleepSavedChunks.
  ///
  /// In en, this message translates to:
  /// **'Saved chunks: {count}'**
  String sfSleepSavedChunks(int count);

  /// No description provided for @sfSleepCatSnore.
  ///
  /// In en, this message translates to:
  /// **'Snoring'**
  String get sfSleepCatSnore;

  /// No description provided for @sfSleepCatSpeech.
  ///
  /// In en, this message translates to:
  /// **'Talking'**
  String get sfSleepCatSpeech;

  /// No description provided for @sfSleepCatCough.
  ///
  /// In en, this message translates to:
  /// **'Coughing'**
  String get sfSleepCatCough;

  /// No description provided for @sfSleepCatImpulse.
  ///
  /// In en, this message translates to:
  /// **'Knock / bang'**
  String get sfSleepCatImpulse;

  /// No description provided for @sfSleepCatMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement / rustle'**
  String get sfSleepCatMovement;

  /// No description provided for @sfSleepCatSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady noise'**
  String get sfSleepCatSteady;

  /// No description provided for @sfSleepCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sfSleepCatOther;

  /// No description provided for @sfSleepCatUnanalyzed.
  ///
  /// In en, this message translates to:
  /// **'Not analyzed'**
  String get sfSleepCatUnanalyzed;

  /// No description provided for @sfSleepSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Sessions'**
  String get sfSleepSessionsTitle;

  /// No description provided for @sfSleepNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get sfSleepNoSessions;

  /// No description provided for @sfSleepSync.
  ///
  /// In en, this message translates to:
  /// **'Sync sessions'**
  String get sfSleepSync;

  /// No description provided for @sfSleepSyncedResult.
  ///
  /// In en, this message translates to:
  /// **'Synced: {pulled} pulled, {pushed} pushed'**
  String sfSleepSyncedResult(Object pulled, Object pushed);

  /// No description provided for @sfSleepSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String sfSleepSyncFailed(Object error);

  /// No description provided for @sfSleepOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get sfSleepOverviewTitle;

  /// No description provided for @sfSleepOverviewSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions: {count}'**
  String sfSleepOverviewSessions(Object count);

  /// No description provided for @sfSleepStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get sfSleepStorage;

  /// No description provided for @sfSleepStorageDetail.
  ///
  /// In en, this message translates to:
  /// **'Audio (WAV) {wav} · Metadata (JSON) {json}'**
  String sfSleepStorageDetail(Object json, Object wav);

  /// No description provided for @sfSleepTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Chunks per night'**
  String get sfSleepTrendTitle;

  /// No description provided for @sfSleepSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{chunks} chunks · {duration} · {size}'**
  String sfSleepSessionSubtitle(Object chunks, Object duration, Object size);

  /// No description provided for @sfSleepDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sfSleepDuration;

  /// No description provided for @sfSleepRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded audio'**
  String get sfSleepRecorded;

  /// No description provided for @sfSleepChunks.
  ///
  /// In en, this message translates to:
  /// **'Chunks'**
  String get sfSleepChunks;

  /// No description provided for @sfSleepLoudest.
  ///
  /// In en, this message translates to:
  /// **'Loudest'**
  String get sfSleepLoudest;

  /// No description provided for @sfSleepAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get sfSleepAverage;

  /// No description provided for @sfSleepFirstEvent.
  ///
  /// In en, this message translates to:
  /// **'First sound'**
  String get sfSleepFirstEvent;

  /// No description provided for @sfSleepLastEvent.
  ///
  /// In en, this message translates to:
  /// **'Last sound'**
  String get sfSleepLastEvent;

  /// No description provided for @sfSleepAudioData.
  ///
  /// In en, this message translates to:
  /// **'Audio (WAV)'**
  String get sfSleepAudioData;

  /// No description provided for @sfSleepJsonData.
  ///
  /// In en, this message translates to:
  /// **'Metadata (JSON)'**
  String get sfSleepJsonData;

  /// No description provided for @sfSleepTotalData.
  ///
  /// In en, this message translates to:
  /// **'Total size'**
  String get sfSleepTotalData;

  /// No description provided for @sfSleepAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing chunks… {percent}%'**
  String sfSleepAnalyzing(Object percent);

  /// No description provided for @sfSleepAnalysisHint.
  ///
  /// In en, this message translates to:
  /// **'Chunks are not classified yet.'**
  String get sfSleepAnalysisHint;

  /// No description provided for @sfSleepAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Analyze chunks'**
  String get sfSleepAnalyze;

  /// No description provided for @sfSleepReanalyze.
  ///
  /// In en, this message translates to:
  /// **'Re-analyze'**
  String get sfSleepReanalyze;

  /// No description provided for @sfSleepSoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sounds (tap to filter)'**
  String get sfSleepSoundsTitle;

  /// No description provided for @sfSleepAllSounds.
  ///
  /// In en, this message translates to:
  /// **'All {count}'**
  String sfSleepAllSounds(Object count);

  /// No description provided for @sfSleepThresholdShort.
  ///
  /// In en, this message translates to:
  /// **'thr'**
  String get sfSleepThresholdShort;

  /// No description provided for @sfSleepPlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play all ({count})'**
  String sfSleepPlayAll(Object count);

  /// No description provided for @sfSleepPrevChunk.
  ///
  /// In en, this message translates to:
  /// **'Previous chunk'**
  String get sfSleepPrevChunk;

  /// No description provided for @sfSleepNextChunk.
  ///
  /// In en, this message translates to:
  /// **'Next chunk'**
  String get sfSleepNextChunk;

  /// No description provided for @sfSleepResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get sfSleepResume;

  /// No description provided for @sfSleepPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get sfSleepPause;

  /// No description provided for @sfSleepStopPlayback.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get sfSleepStopPlayback;

  /// No description provided for @sfSleepPlaybackStatus.
  ///
  /// In en, this message translates to:
  /// **'{index}/{total} · {time}'**
  String sfSleepPlaybackStatus(Object index, Object time, Object total);

  /// No description provided for @sfSleepSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get sfSleepSpeed;

  /// No description provided for @sfSleepPlaybackGain.
  ///
  /// In en, this message translates to:
  /// **'Playback boost'**
  String get sfSleepPlaybackGain;

  /// No description provided for @sfSleepGainValue.
  ///
  /// In en, this message translates to:
  /// **'{gain}× boost'**
  String sfSleepGainValue(String gain);

  /// No description provided for @sfSleepSkipQuiet.
  ///
  /// In en, this message translates to:
  /// **'Skip quiet parts'**
  String get sfSleepSkipQuiet;

  /// No description provided for @sfSleepAnnotate.
  ///
  /// In en, this message translates to:
  /// **'Annotate'**
  String get sfSleepAnnotate;

  /// No description provided for @sfSleepPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get sfSleepPeak;

  /// No description provided for @sfSleepActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get sfSleepActive;

  /// No description provided for @sfSleepBursts.
  ///
  /// In en, this message translates to:
  /// **'Bursts'**
  String get sfSleepBursts;

  /// No description provided for @sfSleepFloor.
  ///
  /// In en, this message translates to:
  /// **'Noise floor'**
  String get sfSleepFloor;

  /// No description provided for @sfSleepMixed.
  ///
  /// In en, this message translates to:
  /// **'mixed sounds'**
  String get sfSleepMixed;

  /// No description provided for @sfSleepMixShare.
  ///
  /// In en, this message translates to:
  /// **'main sound {percent}% of the time'**
  String sfSleepMixShare(int percent);

  /// No description provided for @sfSleepDominant.
  ///
  /// In en, this message translates to:
  /// **'Dominant'**
  String get sfSleepDominant;

  /// No description provided for @sfSleepRhythm.
  ///
  /// In en, this message translates to:
  /// **'Rhythm {seconds} s'**
  String sfSleepRhythm(Object seconds);

  /// No description provided for @sfSleepConfidence.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String sfSleepConfidence(Object percent);

  /// No description provided for @sfSleepChunkOf.
  ///
  /// In en, this message translates to:
  /// **'Chunk {index} of {total}'**
  String sfSleepChunkOf(Object index, Object total);

  /// No description provided for @sfSleepFileMissing.
  ///
  /// In en, this message translates to:
  /// **'Audio is not on this device yet. Sync to download it.'**
  String get sfSleepFileMissing;

  /// No description provided for @sfSleepPlayChunk.
  ///
  /// In en, this message translates to:
  /// **'Play chunk'**
  String get sfSleepPlayChunk;

  /// No description provided for @sfSleepPlayFromHere.
  ///
  /// In en, this message translates to:
  /// **'Play from here'**
  String get sfSleepPlayFromHere;

  /// No description provided for @sfSleepSaveChunk.
  ///
  /// In en, this message translates to:
  /// **'Save WAV'**
  String get sfSleepSaveChunk;

  /// No description provided for @sfSleepChunkList.
  ///
  /// In en, this message translates to:
  /// **'Chunks ({count})'**
  String sfSleepChunkList(Object count);

  /// No description provided for @sfSleepShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show {count} more'**
  String sfSleepShowMore(Object count);

  /// No description provided for @sfSleepLoadStages.
  ///
  /// In en, this message translates to:
  /// **'Load sleep stages'**
  String get sfSleepLoadStages;

  /// No description provided for @sfSleepNoStages.
  ///
  /// In en, this message translates to:
  /// **'No sleep stages found.'**
  String get sfSleepNoStages;

  /// No description provided for @sfSleepTrim.
  ///
  /// In en, this message translates to:
  /// **'Trim'**
  String get sfSleepTrim;

  /// No description provided for @sfSleepTrimTitle.
  ///
  /// In en, this message translates to:
  /// **'Trim session'**
  String get sfSleepTrimTitle;

  /// No description provided for @sfSleepTrimHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the start and end markers. Everything outside them is removed from the session, audio included, here and on the server.'**
  String get sfSleepTrimHint;

  /// No description provided for @sfSleepTrimStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get sfSleepTrimStart;

  /// No description provided for @sfSleepTrimEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get sfSleepTrimEnd;

  /// No description provided for @sfSleepTrimEarlier.
  ///
  /// In en, this message translates to:
  /// **'1 minute earlier'**
  String get sfSleepTrimEarlier;

  /// No description provided for @sfSleepTrimLater.
  ///
  /// In en, this message translates to:
  /// **'1 minute later'**
  String get sfSleepTrimLater;

  /// No description provided for @sfSleepTrimKept.
  ///
  /// In en, this message translates to:
  /// **'Kept'**
  String get sfSleepTrimKept;

  /// No description provided for @sfSleepTrimRemovedChunks.
  ///
  /// In en, this message translates to:
  /// **'Removed chunks'**
  String get sfSleepTrimRemovedChunks;

  /// No description provided for @sfSleepTrimFreed.
  ///
  /// In en, this message translates to:
  /// **'Freed'**
  String get sfSleepTrimFreed;

  /// No description provided for @sfSleepTrimAuto.
  ///
  /// In en, this message translates to:
  /// **'From sleep stages'**
  String get sfSleepTrimAuto;

  /// No description provided for @sfSleepTrimConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Keep only {start} – {end} and delete {count} chunks outside it? This cannot be undone; synced copies are removed on the next sync.'**
  String sfSleepTrimConfirmBody(int count, String start, String end);

  /// No description provided for @sfSleepTrimDone.
  ///
  /// In en, this message translates to:
  /// **'Session trimmed'**
  String get sfSleepTrimDone;

  /// No description provided for @sfSleepTrimFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not trim the session while it is being recorded, analyzed or compressed.'**
  String get sfSleepTrimFailed;

  /// No description provided for @sfSleepExportReport.
  ///
  /// In en, this message translates to:
  /// **'Export report'**
  String get sfSleepExportReport;

  /// No description provided for @sfSleepPdfReport.
  ///
  /// In en, this message translates to:
  /// **'PDF report'**
  String get sfSleepPdfReport;

  /// No description provided for @sfSleepPdfFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the PDF report.'**
  String get sfSleepPdfFailed;

  /// No description provided for @sfSleepPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep sound report'**
  String get sfSleepPdfTitle;

  /// No description provided for @sfSleepPdfTimeline.
  ///
  /// In en, this message translates to:
  /// **'Night timeline'**
  String get sfSleepPdfTimeline;

  /// No description provided for @sfSleepPdfSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get sfSleepPdfSummary;

  /// No description provided for @sfSleepPdfCategories.
  ///
  /// In en, this message translates to:
  /// **'Sound categories'**
  String get sfSleepPdfCategories;

  /// No description provided for @sfSleepPdfStages.
  ///
  /// In en, this message translates to:
  /// **'Sleep stages'**
  String get sfSleepPdfStages;

  /// No description provided for @sfSleepPdfEvents.
  ///
  /// In en, this message translates to:
  /// **'All sound events'**
  String get sfSleepPdfEvents;

  /// No description provided for @sfSleepPdfColTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get sfSleepPdfColTime;

  /// No description provided for @sfSleepPdfColCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get sfSleepPdfColCategory;

  /// No description provided for @sfSleepPdfColConfidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get sfSleepPdfColConfidence;

  /// No description provided for @sfSleepPdfColPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get sfSleepPdfColPeak;

  /// No description provided for @sfSleepPdfColStage.
  ///
  /// In en, this message translates to:
  /// **'Sleep stage'**
  String get sfSleepPdfColStage;

  /// No description provided for @sfSleepPdfColNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get sfSleepPdfColNote;

  /// No description provided for @sfSleepPdfColCount.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get sfSleepPdfColCount;

  /// No description provided for @sfSleepPdfColShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get sfSleepPdfColShare;

  /// No description provided for @sfSleepPdfColDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sfSleepPdfColDuration;

  /// No description provided for @sfSleepPdfSummaryEvents.
  ///
  /// In en, this message translates to:
  /// **'{count} sound events over {duration} of recording ({recorded} of audio kept).'**
  String sfSleepPdfSummaryEvents(int count, String duration, String recorded);

  /// No description provided for @sfSleepPdfSummaryTop.
  ///
  /// In en, this message translates to:
  /// **'Most frequent: {category} ({count}×, {share} %).'**
  String sfSleepPdfSummaryTop(String category, int count, int share);

  /// No description provided for @sfSleepPdfSummaryLoudest.
  ///
  /// In en, this message translates to:
  /// **'Loudest at {time}: {db} dB ({category}).'**
  String sfSleepPdfSummaryLoudest(String time, String db, String category);

  /// No description provided for @sfSleepPdfSummaryStages.
  ///
  /// In en, this message translates to:
  /// **'Health sleep stages cover {duration}; most sounds fell into {stage} ({count}).'**
  String sfSleepPdfSummaryStages(String duration, String stage, int count);

  /// No description provided for @sfSleepPdfSummaryTime.
  ///
  /// In en, this message translates to:
  /// **'Longest share: {category} ({duration}, {share} % of all sound).'**
  String sfSleepPdfSummaryTime(String category, String duration, int share);

  /// No description provided for @sfSleepPdfNoStages.
  ///
  /// In en, this message translates to:
  /// **'No Health sleep stages were found for this night.'**
  String get sfSleepPdfNoStages;

  /// No description provided for @sfSleepPdfNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No sound crossed the recording threshold this night.'**
  String get sfSleepPdfNoEvents;

  /// No description provided for @sfSleepPdfDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Sound categories come from an on-device heuristic, not a trained model, and are no medical diagnosis.'**
  String get sfSleepPdfDisclaimer;

  /// No description provided for @sfSleepPdfPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String sfSleepPdfPage(int page, int pages);

  /// No description provided for @sfSleepDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete session?'**
  String get sfSleepDeleteTitle;

  /// No description provided for @sfSleepCompress.
  ///
  /// In en, this message translates to:
  /// **'Compress audio'**
  String get sfSleepCompress;

  /// No description provided for @sfSleepCompressAll.
  ///
  /// In en, this message translates to:
  /// **'Compress all audio'**
  String get sfSleepCompressAll;

  /// No description provided for @sfSleepCompressing.
  ///
  /// In en, this message translates to:
  /// **'Compressing…'**
  String get sfSleepCompressing;

  /// No description provided for @sfSleepCompressTitle.
  ///
  /// In en, this message translates to:
  /// **'Compress this session?'**
  String get sfSleepCompressTitle;

  /// No description provided for @sfSleepCompressAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Compress all sessions?'**
  String get sfSleepCompressAllTitle;

  /// No description provided for @sfSleepCompressBody.
  ///
  /// In en, this message translates to:
  /// **'Convert WAV chunks to lossless FLAC. Original WAV files stay until sync confirms the replacements. Update your other devices before syncing; older versions cannot read these chunks. Sleep sessions may be shared with other builds on this device.'**
  String get sfSleepCompressBody;

  /// No description provided for @sfSleepCompressed.
  ///
  /// In en, this message translates to:
  /// **'Compressed {count} chunks. Original files remain until a later sync verifies them.'**
  String sfSleepCompressed(int count);

  /// No description provided for @sfSleepCompressNone.
  ///
  /// In en, this message translates to:
  /// **'No chunks were compressed. They may be unsupported, missing, or already smaller than FLAC.'**
  String get sfSleepCompressNone;

  /// No description provided for @sfSleepCompressFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not compress this session.'**
  String get sfSleepCompressFailed;

  /// No description provided for @sfSleepKeepAudio.
  ///
  /// In en, this message translates to:
  /// **'Keep audio on device'**
  String get sfSleepKeepAudio;

  /// No description provided for @sfSleepKeepDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String sfSleepKeepDays(int days);

  /// No description provided for @sfSleepKeepForever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get sfSleepKeepForever;

  /// No description provided for @sfSleepKeepHint.
  ///
  /// In en, this message translates to:
  /// **'Older sessions keep their audio on the sync server only and load it when played. Deleting a session removes it everywhere.'**
  String get sfSleepKeepHint;

  /// No description provided for @sfSleepCloudChunks.
  ///
  /// In en, this message translates to:
  /// **'{count} chunks on the server only'**
  String sfSleepCloudChunks(int count);

  /// No description provided for @sfSleepInCloud.
  ///
  /// In en, this message translates to:
  /// **'On server'**
  String get sfSleepInCloud;

  /// No description provided for @sfSleepCloudUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This audio is on the sync server and could not be loaded.'**
  String get sfSleepCloudUnavailable;

  /// No description provided for @sfSleepDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this session and its {count} chunks? Synced copies are removed on the next sync.'**
  String sfSleepDeleteBody(Object count);

  /// No description provided for @sfMicDefault.
  ///
  /// In en, this message translates to:
  /// **'Default microphone'**
  String get sfMicDefault;

  /// No description provided for @sfRefreshMics.
  ///
  /// In en, this message translates to:
  /// **'Rescan microphones'**
  String get sfRefreshMics;

  /// No description provided for @sfMicGain.
  ///
  /// In en, this message translates to:
  /// **'Mic gain'**
  String get sfMicGain;

  /// No description provided for @sfInputSettings.
  ///
  /// In en, this message translates to:
  /// **'Input settings'**
  String get sfInputSettings;

  /// No description provided for @sfSaveClipButton.
  ///
  /// In en, this message translates to:
  /// **'Save clip'**
  String get sfSaveClipButton;

  /// No description provided for @sfSpectrumSettings.
  ///
  /// In en, this message translates to:
  /// **'Spectrum settings'**
  String get sfSpectrumSettings;

  /// No description provided for @sfRecordClip.
  ///
  /// In en, this message translates to:
  /// **'Record clip'**
  String get sfRecordClip;

  /// No description provided for @sfStopAndSave.
  ///
  /// In en, this message translates to:
  /// **'Stop & save'**
  String get sfStopAndSave;

  /// No description provided for @sfClipSavedAndroid.
  ///
  /// In en, this message translates to:
  /// **'Audio clip saved to Downloads'**
  String get sfClipSavedAndroid;

  /// No description provided for @sfClipSaved.
  ///
  /// In en, this message translates to:
  /// **'Clip saved to {path}'**
  String sfClipSaved(String path);

  /// No description provided for @sfClipSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the audio clip'**
  String get sfClipSaveError;

  /// No description provided for @sfEnlargeSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Enlarge spectrum'**
  String get sfEnlargeSpectrum;

  /// No description provided for @sfMaxHold.
  ///
  /// In en, this message translates to:
  /// **'Max hold'**
  String get sfMaxHold;

  /// No description provided for @sfResetZoom.
  ///
  /// In en, this message translates to:
  /// **'Reset zoom'**
  String get sfResetZoom;

  /// No description provided for @sfRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get sfRange;

  /// No description provided for @sfScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Screenshot'**
  String get sfScreenshot;

  /// No description provided for @sfCopyImage.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get sfCopyImage;

  /// No description provided for @sfSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get sfSaveImage;

  /// No description provided for @sfImageCopied.
  ///
  /// In en, this message translates to:
  /// **'Spectrum copied to clipboard'**
  String get sfImageCopied;

  /// No description provided for @sfImageCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy the spectrum image'**
  String get sfImageCopyFailed;

  /// No description provided for @sfSpectrogram.
  ///
  /// In en, this message translates to:
  /// **'Spectrogram'**
  String get sfSpectrogram;

  /// No description provided for @sfStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get sfStopRecording;

  /// No description provided for @sfPauseRecording.
  ///
  /// In en, this message translates to:
  /// **'Pause recording'**
  String get sfPauseRecording;

  /// No description provided for @sfResumeRecording.
  ///
  /// In en, this message translates to:
  /// **'Resume recording'**
  String get sfResumeRecording;

  /// No description provided for @sfRecordingLabel.
  ///
  /// In en, this message translates to:
  /// **'REC'**
  String get sfRecordingLabel;

  /// No description provided for @sfSavingClip.
  ///
  /// In en, this message translates to:
  /// **'Saving clip…'**
  String get sfSavingClip;

  /// No description provided for @sfResFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get sfResFast;

  /// No description provided for @sfResBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get sfResBalanced;

  /// No description provided for @sfResFine.
  ///
  /// In en, this message translates to:
  /// **'Fine'**
  String get sfResFine;

  /// No description provided for @sfBinWidth.
  ///
  /// In en, this message translates to:
  /// **'≈ {hz} Hz per bin'**
  String sfBinWidth(String hz);

  /// No description provided for @sfTitleMorse.
  ///
  /// In en, this message translates to:
  /// **'Morse Code'**
  String get sfTitleMorse;

  /// No description provided for @sfTitleRecordings.
  ///
  /// In en, this message translates to:
  /// **'Recordings'**
  String get sfTitleRecordings;

  /// No description provided for @sfPlayClip.
  ///
  /// In en, this message translates to:
  /// **'Play clip'**
  String get sfPlayClip;

  /// No description provided for @sfTrimClip.
  ///
  /// In en, this message translates to:
  /// **'Trim clip'**
  String get sfTrimClip;

  /// No description provided for @sfNormalizeClip.
  ///
  /// In en, this message translates to:
  /// **'Normalize'**
  String get sfNormalizeClip;

  /// No description provided for @sfMaxRecordLength.
  ///
  /// In en, this message translates to:
  /// **'Max recording length'**
  String get sfMaxRecordLength;

  /// No description provided for @sfSampleRate.
  ///
  /// In en, this message translates to:
  /// **'Sample rate'**
  String get sfSampleRate;

  /// No description provided for @sfNoiseSuppress.
  ///
  /// In en, this message translates to:
  /// **'Noise suppression'**
  String get sfNoiseSuppress;

  /// No description provided for @sfEchoCancel.
  ///
  /// In en, this message translates to:
  /// **'Echo cancellation'**
  String get sfEchoCancel;

  /// No description provided for @sfAutoGain.
  ///
  /// In en, this message translates to:
  /// **'Auto gain'**
  String get sfAutoGain;

  /// No description provided for @sfMemoReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get sfMemoReady;

  /// No description provided for @sfMemoRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get sfMemoRecording;

  /// No description provided for @sfMemoPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get sfMemoPaused;

  /// No description provided for @sfMemoHint.
  ///
  /// In en, this message translates to:
  /// **'Records straight to a lossless file. Keeps recording with the screen off.'**
  String get sfMemoHint;

  /// No description provided for @sfMemoDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Grant microphone access to record memos.'**
  String get sfMemoDeniedBody;

  /// No description provided for @sfMemoStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start recording. Check the selected microphone and format.'**
  String get sfMemoStartFailed;

  /// No description provided for @sfMemoSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {name}'**
  String sfMemoSaved(String name);

  /// No description provided for @sfMemoDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get sfMemoDiscard;

  /// No description provided for @sfMemoDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard recording?'**
  String get sfMemoDiscardTitle;

  /// No description provided for @sfMemoDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'The current recording will be deleted.'**
  String get sfMemoDiscardBody;

  /// No description provided for @sfMemoPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak {db} dB'**
  String sfMemoPeak(String db);

  /// No description provided for @sfMemoClipping.
  ///
  /// In en, this message translates to:
  /// **'Clipping — move the mic away'**
  String get sfMemoClipping;

  /// No description provided for @sfMemoSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recording quality'**
  String get sfMemoSettingsTitle;

  /// No description provided for @sfMemoSettingsNextRecording.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to the next recording.'**
  String get sfMemoSettingsNextRecording;

  /// No description provided for @sfMemoFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get sfMemoFormat;

  /// No description provided for @sfMemoFormatWavHint.
  ///
  /// In en, this message translates to:
  /// **'Lossless and editable (trim, normalize).'**
  String get sfMemoFormatWavHint;

  /// No description provided for @sfMemoFormatFlacHint.
  ///
  /// In en, this message translates to:
  /// **'Lossless at about half the size. Not editable.'**
  String get sfMemoFormatFlacHint;

  /// No description provided for @sfMemoChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get sfMemoChannels;

  /// No description provided for @sfMemoMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get sfMemoMono;

  /// No description provided for @sfMemoStereo.
  ///
  /// In en, this message translates to:
  /// **'Stereo'**
  String get sfMemoStereo;

  /// No description provided for @sfMemoSource.
  ///
  /// In en, this message translates to:
  /// **'Microphone mode'**
  String get sfMemoSource;

  /// No description provided for @sfMemoSourceStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get sfMemoSourceStandard;

  /// No description provided for @sfMemoSourceCamcorder.
  ///
  /// In en, this message translates to:
  /// **'Camcorder'**
  String get sfMemoSourceCamcorder;

  /// No description provided for @sfMemoSourceVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get sfMemoSourceVoice;

  /// No description provided for @sfMemoSourceRaw.
  ///
  /// In en, this message translates to:
  /// **'Raw (unprocessed)'**
  String get sfMemoSourceRaw;

  /// No description provided for @sfMemoUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get sfMemoUnlimited;

  /// No description provided for @sfMemoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String sfMemoMinutes(int count);

  /// No description provided for @sfMemoProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get sfMemoProcessing;

  /// No description provided for @sfMemoProcessingHint.
  ///
  /// In en, this message translates to:
  /// **'Leave these off for the most natural sound.'**
  String get sfMemoProcessingHint;

  /// No description provided for @sfMemoNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice memo'**
  String get sfMemoNotificationTitle;

  /// No description provided for @sfMemoNotificationRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get sfMemoNotificationRecording;

  /// No description provided for @sfMemoNotificationPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get sfMemoNotificationPaused;

  /// No description provided for @sfMemoListSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recording} other{{count} recordings}} · {size}'**
  String sfMemoListSummary(int count, String size);

  /// No description provided for @sfMemoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recordings yet.'**
  String get sfMemoEmpty;

  /// No description provided for @sfMemoRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename recording'**
  String get sfMemoRenameTitle;

  /// No description provided for @sfMemoSaveTo.
  ///
  /// In en, this message translates to:
  /// **'Save to…'**
  String get sfMemoSaveTo;

  /// No description provided for @sfMemoEditFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the recording'**
  String get sfMemoEditFailed;

  /// No description provided for @sfMemoNormalized.
  ///
  /// In en, this message translates to:
  /// **'Recording normalized'**
  String get sfMemoNormalized;

  /// No description provided for @sfMemoDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete recording?'**
  String get sfMemoDeleteTitle;

  /// No description provided for @sfMemoDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be permanently deleted.'**
  String sfMemoDeleteBody(String name);

  /// No description provided for @sfMemoPausePlayback.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get sfMemoPausePlayback;

  /// No description provided for @sfMemoSkipBack.
  ///
  /// In en, this message translates to:
  /// **'Back 5 s'**
  String get sfMemoSkipBack;

  /// No description provided for @sfMemoSkipForward.
  ///
  /// In en, this message translates to:
  /// **'Forward 5 s'**
  String get sfMemoSkipForward;

  /// No description provided for @sfMemoTrimSelection.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} ({length})'**
  String sfMemoTrimSelection(String start, String end, String length);

  /// No description provided for @sfMemoTrimReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get sfMemoTrimReplace;

  /// No description provided for @sfMemoTrimSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save as copy'**
  String get sfMemoTrimSaveCopy;

  /// No description provided for @sfMorseGenTab.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get sfMorseGenTab;

  /// No description provided for @sfMorseAnalTab.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get sfMorseAnalTab;

  /// No description provided for @sfMorseWpm.
  ///
  /// In en, this message translates to:
  /// **'Morse Speed'**
  String get sfMorseWpm;

  /// No description provided for @sfMorsePlayMode.
  ///
  /// In en, this message translates to:
  /// **'Signal Mode'**
  String get sfMorsePlayMode;

  /// No description provided for @sfMorsePlayBoth.
  ///
  /// In en, this message translates to:
  /// **'Sound & Flash'**
  String get sfMorsePlayBoth;

  /// No description provided for @sfMorsePlaySound.
  ///
  /// In en, this message translates to:
  /// **'Sound only'**
  String get sfMorsePlaySound;

  /// No description provided for @sfMorsePlayFlash.
  ///
  /// In en, this message translates to:
  /// **'Flash only'**
  String get sfMorsePlayFlash;

  /// No description provided for @sfMorsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Message to encode...'**
  String get sfMorsePlaceholder;

  /// No description provided for @sfMorseDecodedOutput.
  ///
  /// In en, this message translates to:
  /// **'Decoded Text'**
  String get sfMorseDecodedOutput;

  /// No description provided for @sfMorseLiveListening.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get sfMorseLiveListening;

  /// No description provided for @sfMorseExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Morse audio exported successfully'**
  String get sfMorseExportSuccess;

  /// No description provided for @toolNameCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get toolNameCompass;

  /// No description provided for @toolDescCompass.
  ///
  /// In en, this message translates to:
  /// **'Tilt-compensated heading dial with magnetic status'**
  String get toolDescCompass;

  /// No description provided for @compassHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get compassHeading;

  /// No description provided for @compassMagneticField.
  ///
  /// In en, this message translates to:
  /// **'Magnetic Field'**
  String get compassMagneticField;

  /// No description provided for @compassInterferenceNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get compassInterferenceNormal;

  /// No description provided for @compassInterferenceWarning.
  ///
  /// In en, this message translates to:
  /// **'Interference Detected'**
  String get compassInterferenceWarning;

  /// No description provided for @compassCalibrateTip.
  ///
  /// In en, this message translates to:
  /// **'Keep away from metal or magnets if heading feels inaccurate.'**
  String get compassCalibrateTip;

  /// No description provided for @compassInfoTooltip.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get compassInfoTooltip;

  /// No description provided for @compassInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Using the Compass'**
  String get compassInfoTitle;

  /// No description provided for @compassInfoIntro.
  ///
  /// In en, this message translates to:
  /// **'The compass shows your heading — the direction the top edge of your device is pointing — from the built-in magnetometer and accelerometer.'**
  String get compassInfoIntro;

  /// No description provided for @compassStepLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Hold the device flat'**
  String get compassStepLevelTitle;

  /// No description provided for @compassStepLevelBody.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen facing up and roughly level with the ground. The level indicator turns green when you are flat enough for an accurate reading. Reading it while tilted or held upright is unreliable.'**
  String get compassStepLevelBody;

  /// No description provided for @compassStepCalibrateTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Calibrate with a figure-8'**
  String get compassStepCalibrateTitle;

  /// No description provided for @compassStepCalibrateBody.
  ///
  /// In en, this message translates to:
  /// **'If the heading drifts, spins, or never settles, wave the device slowly through a figure-8 motion a few times. This recalibrates the magnetometer — the most common cause of a jumpy compass.'**
  String get compassStepCalibrateBody;

  /// No description provided for @compassStepMetalTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Stay clear of metal'**
  String get compassStepMetalTitle;

  /// No description provided for @compassStepMetalBody.
  ///
  /// In en, this message translates to:
  /// **'Magnets, speakers, laptops, phone cases, cars and steel furniture bend the magnetic field. The Magnetic Field panel warns you when interference is detected.'**
  String get compassStepMetalBody;

  /// No description provided for @compassStepReadTitle.
  ///
  /// In en, this message translates to:
  /// **'4. Read the heading'**
  String get compassStepReadTitle;

  /// No description provided for @compassStepReadBody.
  ///
  /// In en, this message translates to:
  /// **'The red needle stays pointing up; the dial rotates so N sits at magnetic north. The large number and letters (e.g. 214° SW) are your current heading.'**
  String get compassStepReadBody;

  /// No description provided for @compassSimNote.
  ///
  /// In en, this message translates to:
  /// **'On devices without magnetic sensors the compass runs in simulation — swipe horizontally on the dial to turn it.'**
  String get compassSimNote;

  /// No description provided for @compassLevelGood.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get compassLevelGood;

  /// No description provided for @compassLevelHoldFlat.
  ///
  /// In en, this message translates to:
  /// **'Hold flat'**
  String get compassLevelHoldFlat;

  /// No description provided for @compassTiltLabel.
  ///
  /// In en, this message translates to:
  /// **'Tilt {deg}°'**
  String compassTiltLabel(String deg);

  /// No description provided for @compassHoldFlatHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the device flat and level for an accurate heading.'**
  String get compassHoldFlatHint;

  /// No description provided for @compassCalibrateHint.
  ///
  /// In en, this message translates to:
  /// **'Heading unstable? Wave the device in a figure-8 to recalibrate.'**
  String get compassCalibrateHint;

  /// No description provided for @toolNameFileManager.
  ///
  /// In en, this message translates to:
  /// **'File Manager'**
  String get toolNameFileManager;

  /// No description provided for @toolDescFileManager.
  ///
  /// In en, this message translates to:
  /// **'Browse local files and FTP or SMB network shares'**
  String get toolDescFileManager;

  /// No description provided for @fileManagerAppFiles.
  ///
  /// In en, this message translates to:
  /// **'Default folder'**
  String get fileManagerAppFiles;

  /// No description provided for @fileManagerConnections.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get fileManagerConnections;

  /// No description provided for @fileManagerAddConnection.
  ///
  /// In en, this message translates to:
  /// **'Add connection'**
  String get fileManagerAddConnection;

  /// No description provided for @fileManagerRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get fileManagerRefresh;

  /// No description provided for @fileManagerNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get fileManagerNewFolder;

  /// No description provided for @fileManagerFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite folder'**
  String get fileManagerFavorite;

  /// No description provided for @fileManagerEmptyFolder.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get fileManagerEmptyFolder;

  /// No description provided for @fileManagerBrokenLink.
  ///
  /// In en, this message translates to:
  /// **'Broken link - the target no longer exists'**
  String get fileManagerBrokenLink;

  /// No description provided for @fileManagerFtp.
  ///
  /// In en, this message translates to:
  /// **'FTP'**
  String get fileManagerFtp;

  /// No description provided for @fileManagerSmb.
  ///
  /// In en, this message translates to:
  /// **'SMB'**
  String get fileManagerSmb;

  /// No description provided for @fileManagerConnectionName.
  ///
  /// In en, this message translates to:
  /// **'Connection name'**
  String get fileManagerConnectionName;

  /// No description provided for @fileManagerHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get fileManagerHost;

  /// No description provided for @fileManagerPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get fileManagerPort;

  /// No description provided for @fileManagerShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get fileManagerShare;

  /// No description provided for @fileManagerUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get fileManagerUsername;

  /// No description provided for @fileManagerPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get fileManagerPassword;

  /// No description provided for @fileManagerInitialPath.
  ///
  /// In en, this message translates to:
  /// **'Initial path'**
  String get fileManagerInitialPath;

  /// No description provided for @fileManagerAllFilesAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow access to all files'**
  String get fileManagerAllFilesAccess;

  /// No description provided for @fileManagerCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get fileManagerCut;

  /// No description provided for @fileManagerPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get fileManagerPaste;

  /// No description provided for @fileManagerDiscoverShares.
  ///
  /// In en, this message translates to:
  /// **'Discover shares'**
  String get fileManagerDiscoverShares;

  /// No description provided for @fileManagerDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete selected files?'**
  String get fileManagerDeleteTitle;

  /// No description provided for @fileManagerDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} selected item(s), including all contents of selected folders? This cannot be undone.'**
  String fileManagerDeleteMessage(int count);

  /// No description provided for @fileManagerSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String fileManagerSelected(int count);

  /// No description provided for @fileManagerSelect.
  ///
  /// In en, this message translates to:
  /// **'Select files'**
  String get fileManagerSelect;

  /// No description provided for @fileManagerSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get fileManagerSelectAll;

  /// No description provided for @fileManagerCopying.
  ///
  /// In en, this message translates to:
  /// **'Copying files'**
  String get fileManagerCopying;

  /// No description provided for @fileManagerMoving.
  ///
  /// In en, this message translates to:
  /// **'Moving files'**
  String get fileManagerMoving;

  /// No description provided for @fileManagerDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting files'**
  String get fileManagerDeleting;

  /// No description provided for @fileManagerOperationProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} files processed'**
  String fileManagerOperationProgress(int completed, int total);

  /// No description provided for @fileManagerOperationBackground.
  ///
  /// In en, this message translates to:
  /// **'Continues while ToolLab is in the background'**
  String get fileManagerOperationBackground;

  /// No description provided for @fileManagerMoveBuffer.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s) ready to move'**
  String fileManagerMoveBuffer(int count);

  /// No description provided for @fileManagerCopyBuffer.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s) ready to copy'**
  String fileManagerCopyBuffer(int count);

  /// No description provided for @fileManagerDropActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add dropped files'**
  String get fileManagerDropActionTitle;

  /// No description provided for @fileManagerDropActionMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose whether to copy or move the dropped files.'**
  String get fileManagerDropActionMessage;

  /// No description provided for @fileManagerMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get fileManagerMove;

  /// No description provided for @fileManagerSettings.
  ///
  /// In en, this message translates to:
  /// **'File Manager settings'**
  String get fileManagerSettings;

  /// No description provided for @fileManagerSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort files by'**
  String get fileManagerSortBy;

  /// No description provided for @fileManagerSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fileManagerSortName;

  /// No description provided for @fileManagerSortDate.
  ///
  /// In en, this message translates to:
  /// **'Modified date'**
  String get fileManagerSortDate;

  /// No description provided for @fileManagerSortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get fileManagerSortSize;

  /// No description provided for @fileManagerSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending order'**
  String get fileManagerSortAscending;

  /// No description provided for @fileManagerRemoveConnectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove connection?'**
  String get fileManagerRemoveConnectionTitle;

  /// No description provided for @fileManagerRemoveConnectionMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove saved connection \"{name}\" and its stored password?'**
  String fileManagerRemoveConnectionMessage(String name);

  /// No description provided for @fileManagerClearClipboard.
  ///
  /// In en, this message translates to:
  /// **'Clear clipboard'**
  String get fileManagerClearClipboard;

  /// No description provided for @fileManagerOpenChooser.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get fileManagerOpenChooser;

  /// No description provided for @fileManagerOpenImages.
  ///
  /// In en, this message translates to:
  /// **'Open images with'**
  String get fileManagerOpenImages;

  /// No description provided for @fileManagerOpenPdf.
  ///
  /// In en, this message translates to:
  /// **'Open PDFs with'**
  String get fileManagerOpenPdf;

  /// No description provided for @fileManagerOpenAudio.
  ///
  /// In en, this message translates to:
  /// **'Open audio with'**
  String get fileManagerOpenAudio;

  /// No description provided for @fileManagerOpenVideo.
  ///
  /// In en, this message translates to:
  /// **'Open video with'**
  String get fileManagerOpenVideo;

  /// No description provided for @fileManagerOpenInternalPlayer.
  ///
  /// In en, this message translates to:
  /// **'Android system player'**
  String get fileManagerOpenInternalPlayer;

  /// No description provided for @fileManagerOpenVideoPlayer.
  ///
  /// In en, this message translates to:
  /// **'ToolLab video player'**
  String get fileManagerOpenVideoPlayer;

  /// No description provided for @fileManagerOpenMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Open Markdown with'**
  String get fileManagerOpenMarkdown;

  /// No description provided for @fileManagerOpenText.
  ///
  /// In en, this message translates to:
  /// **'Open text files with'**
  String get fileManagerOpenText;

  /// No description provided for @fileManagerOpenSqlite.
  ///
  /// In en, this message translates to:
  /// **'Open SQLite databases with'**
  String get fileManagerOpenSqlite;

  /// No description provided for @fileManagerOpenWithSystem.
  ///
  /// In en, this message translates to:
  /// **'Open with system default'**
  String get fileManagerOpenWithSystem;

  /// No description provided for @fileManagerDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get fileManagerDownloads;

  /// No description provided for @fileManagerGrantFileAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow access to device files'**
  String get fileManagerGrantFileAccess;

  /// No description provided for @fileManagerDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get fileManagerDetails;

  /// No description provided for @fileManagerDetailSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get fileManagerDetailSize;

  /// No description provided for @fileManagerDetailModified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get fileManagerDetailModified;

  /// No description provided for @fileManagerDetailType.
  ///
  /// In en, this message translates to:
  /// **'File type'**
  String get fileManagerDetailType;

  /// No description provided for @fileManagerDetailPath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get fileManagerDetailPath;

  /// No description provided for @fileManagerFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get fileManagerFolder;

  /// No description provided for @fileManagerStartupFolder.
  ///
  /// In en, this message translates to:
  /// **'Startup folder'**
  String get fileManagerStartupFolder;

  /// No description provided for @fileManagerCurrentFolder.
  ///
  /// In en, this message translates to:
  /// **'Current folder'**
  String get fileManagerCurrentFolder;

  /// No description provided for @fileManagerSorting.
  ///
  /// In en, this message translates to:
  /// **'Sorting'**
  String get fileManagerSorting;

  /// No description provided for @fileManagerOpenWith.
  ///
  /// In en, this message translates to:
  /// **'Open with'**
  String get fileManagerOpenWith;

  /// No description provided for @fileManagerFoldersFirst.
  ///
  /// In en, this message translates to:
  /// **'Folders before files'**
  String get fileManagerFoldersFirst;

  /// No description provided for @fileManagerFileExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'File already exists'**
  String get fileManagerFileExistsTitle;

  /// No description provided for @fileManagerFileExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'{names} already exists in this folder.'**
  String fileManagerFileExistsMessage(String names);

  /// No description provided for @fileManagerKeepBoth.
  ///
  /// In en, this message translates to:
  /// **'Keep both'**
  String get fileManagerKeepBoth;

  /// No description provided for @fileManagerOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get fileManagerOverwrite;

  /// No description provided for @fileManagerRecentLocations.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get fileManagerRecentLocations;

  /// No description provided for @fileManagerCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get fileManagerCategories;

  /// No description provided for @fileManagerCategoryImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get fileManagerCategoryImages;

  /// No description provided for @fileManagerCategoryApps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get fileManagerCategoryApps;

  /// No description provided for @fileManagerCategorySystem.
  ///
  /// In en, this message translates to:
  /// **'System files'**
  String get fileManagerCategorySystem;

  /// No description provided for @fileManagerNoImages.
  ///
  /// In en, this message translates to:
  /// **'No images found'**
  String get fileManagerNoImages;

  /// No description provided for @fileManagerNoApps.
  ///
  /// In en, this message translates to:
  /// **'No apps found'**
  String get fileManagerNoApps;

  /// No description provided for @fileManagerNoSystemPaths.
  ///
  /// In en, this message translates to:
  /// **'No system folders available'**
  String get fileManagerNoSystemPaths;

  /// No description provided for @fileManagerAppCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app} other{{count} apps}}'**
  String fileManagerAppCount(int count);

  /// No description provided for @fileManagerStorageUsed.
  ///
  /// In en, this message translates to:
  /// **'{used} of {total} used'**
  String fileManagerStorageUsed(String used, String total);

  /// No description provided for @fileManagerStorageFree.
  ///
  /// In en, this message translates to:
  /// **'{free} free'**
  String fileManagerStorageFree(String free);

  /// No description provided for @fileManagerOpenAppInfo.
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get fileManagerOpenAppInfo;

  /// No description provided for @fileManagerFolderItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get fileManagerFolderItems;

  /// No description provided for @fileManagerFolderFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count} files'**
  String fileManagerFolderFileCount(int count);

  /// No description provided for @fileManagerFolderItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String fileManagerFolderItemCount(int count);

  /// No description provided for @fileManagerInstallApk.
  ///
  /// In en, this message translates to:
  /// **'Install APK'**
  String get fileManagerInstallApk;

  /// No description provided for @fileManagerStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get fileManagerStorage;

  /// No description provided for @fileManagerCompressZip.
  ///
  /// In en, this message translates to:
  /// **'Compress to ZIP'**
  String get fileManagerCompressZip;

  /// No description provided for @fileManagerCompressing.
  ///
  /// In en, this message translates to:
  /// **'Creating ZIP archive'**
  String get fileManagerCompressing;

  /// No description provided for @fileManagerExtract.
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get fileManagerExtract;

  /// No description provided for @fileManagerExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting archive'**
  String get fileManagerExtracting;

  /// No description provided for @fileManagerArchiveConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive files already exist'**
  String get fileManagerArchiveConflictTitle;

  /// No description provided for @fileManagerArchiveConflictMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} extracted files already exist.'**
  String fileManagerArchiveConflictMessage(int count);

  /// No description provided for @fileManagerItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String fileManagerItemCount(int count);

  /// No description provided for @fileManagerCollapseGroup.
  ///
  /// In en, this message translates to:
  /// **'Collapse folder'**
  String get fileManagerCollapseGroup;

  /// No description provided for @fileManagerExpandGroup.
  ///
  /// In en, this message translates to:
  /// **'Expand folder'**
  String get fileManagerExpandGroup;

  /// No description provided for @fileManagerOpenFolder.
  ///
  /// In en, this message translates to:
  /// **'Open folder in explorer'**
  String get fileManagerOpenFolder;

  /// No description provided for @fileManagerMoreEntries.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String fileManagerMoreEntries(int count);

  /// No description provided for @fileManagerSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get fileManagerSkip;

  /// No description provided for @fileManagerApplyToAll.
  ///
  /// In en, this message translates to:
  /// **'Apply to all conflicts'**
  String get fileManagerApplyToAll;

  /// No description provided for @fileManagerDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get fileManagerDocuments;

  /// No description provided for @toolNameHealthDashboard.
  ///
  /// In en, this message translates to:
  /// **'Health Dashboard'**
  String get toolNameHealthDashboard;

  /// No description provided for @toolDescHealthDashboard.
  ///
  /// In en, this message translates to:
  /// **'Bring your health data and workouts together'**
  String get toolDescHealthDashboard;

  /// No description provided for @healthDashboardRefresh.
  ///
  /// In en, this message translates to:
  /// **'Sync health data and the backend'**
  String get healthDashboardRefresh;

  /// No description provided for @healthDashboardHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your health, in focus'**
  String get healthDashboardHeadline;

  /// No description provided for @healthDashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A single private view of your activity and recovery.'**
  String get healthDashboardSubtitle;

  /// No description provided for @healthDashboardDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get healthDashboardDistance;

  /// No description provided for @healthDashboardDistanceAllTime.
  ///
  /// In en, this message translates to:
  /// **'Distance · all time'**
  String get healthDashboardDistanceAllTime;

  /// No description provided for @healthDashboardCaloriesAllTime.
  ///
  /// In en, this message translates to:
  /// **'Calories · all time'**
  String get healthDashboardCaloriesAllTime;

  /// No description provided for @healthDashboardActiveTimeAllTime.
  ///
  /// In en, this message translates to:
  /// **'Active time · all time'**
  String get healthDashboardActiveTimeAllTime;

  /// No description provided for @healthDashboardStepsAllTime.
  ///
  /// In en, this message translates to:
  /// **'Steps · all time'**
  String get healthDashboardStepsAllTime;

  /// No description provided for @healthDashboardWorkoutsAllTime.
  ///
  /// In en, this message translates to:
  /// **'Workouts · all time'**
  String get healthDashboardWorkoutsAllTime;

  /// No description provided for @healthDashboardDistanceLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Distance · last 7 days'**
  String get healthDashboardDistanceLastSevenDays;

  /// No description provided for @healthDashboardCaloriesLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Calories · last 7 days'**
  String get healthDashboardCaloriesLastSevenDays;

  /// No description provided for @healthDashboardActiveTimeLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Active time · last 7 days'**
  String get healthDashboardActiveTimeLastSevenDays;

  /// No description provided for @healthDashboardStepsLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Steps · last 7 days'**
  String get healthDashboardStepsLastSevenDays;

  /// No description provided for @healthDashboardLatestRestingHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Latest resting heart rate'**
  String get healthDashboardLatestRestingHeartRate;

  /// No description provided for @healthDashboardLatestHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Latest heart rate'**
  String get healthDashboardLatestHeartRate;

  /// No description provided for @healthDashboardCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get healthDashboardCalories;

  /// No description provided for @healthDashboardCaloriesIntakeAllTime.
  ///
  /// In en, this message translates to:
  /// **'Calories intake · all time'**
  String get healthDashboardCaloriesIntakeAllTime;

  /// No description provided for @healthDashboardCaloriesIntakeLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Calories intake · last 7 days'**
  String get healthDashboardCaloriesIntakeLastSevenDays;

  /// No description provided for @healthDashboardCaloriesIntakeToday.
  ///
  /// In en, this message translates to:
  /// **'Calories intake · today'**
  String get healthDashboardCaloriesIntakeToday;

  /// No description provided for @healthDashboardCaloriesToday.
  ///
  /// In en, this message translates to:
  /// **'Calories · today'**
  String get healthDashboardCaloriesToday;

  /// No description provided for @healthDashboardNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get healthDashboardNutrition;

  /// No description provided for @healthDashboardMeal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get healthDashboardMeal;

  /// No description provided for @healthDashboardMealsOnDay.
  ///
  /// In en, this message translates to:
  /// **'Meals on {date}'**
  String healthDashboardMealsOnDay(String date);

  /// No description provided for @healthDashboardNoMeals.
  ///
  /// In en, this message translates to:
  /// **'No meals recorded.'**
  String get healthDashboardNoMeals;

  /// No description provided for @healthDashboardMealTimeline.
  ///
  /// In en, this message translates to:
  /// **'Meal timeline'**
  String get healthDashboardMealTimeline;

  /// No description provided for @healthDashboardProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get healthDashboardProtein;

  /// No description provided for @healthDashboardCarbohydrates.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrates'**
  String get healthDashboardCarbohydrates;

  /// No description provided for @healthDashboardFat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get healthDashboardFat;

  /// No description provided for @healthDashboardActiveTime.
  ///
  /// In en, this message translates to:
  /// **'Active time'**
  String get healthDashboardActiveTime;

  /// No description provided for @healthDashboardWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get healthDashboardWorkouts;

  /// No description provided for @healthDashboardStepsToday.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get healthDashboardStepsToday;

  /// No description provided for @healthDashboardWeight.
  ///
  /// In en, this message translates to:
  /// **'Latest weight'**
  String get healthDashboardWeight;

  /// No description provided for @healthDashboardRestingHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Resting heart rate'**
  String get healthDashboardRestingHeartRate;

  /// No description provided for @healthDashboardLastSleep.
  ///
  /// In en, this message translates to:
  /// **'Latest sleep'**
  String get healthDashboardLastSleep;

  /// No description provided for @healthDashboardWorkoutTrend.
  ///
  /// In en, this message translates to:
  /// **'Distance · last 7 days'**
  String get healthDashboardWorkoutTrend;

  /// No description provided for @healthDashboardHeartRateTrend.
  ///
  /// In en, this message translates to:
  /// **'Average heart rate · last 7 days'**
  String get healthDashboardHeartRateTrend;

  /// No description provided for @healthDashboardRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get healthDashboardRecentActivity;

  /// No description provided for @healthDashboardNoData.
  ///
  /// In en, this message translates to:
  /// **'No health data yet. Sync a treadmill workout or connect Health Connect on Android.'**
  String get healthDashboardNoData;

  /// No description provided for @healthDashboardTreadmillRun.
  ///
  /// In en, this message translates to:
  /// **'Treadmill run'**
  String get healthDashboardTreadmillRun;

  /// No description provided for @healthDashboardConnectHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect and import Health Connect'**
  String get healthDashboardConnectHealthConnect;

  /// No description provided for @healthDashboardImportHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Import Health Connect now'**
  String get healthDashboardImportHealthConnect;

  /// No description provided for @healthDashboardManageHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Manage Health Connect'**
  String get healthDashboardManageHealthConnect;

  /// No description provided for @healthDashboardManageHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open Android permissions or Health Connect system settings.'**
  String get healthDashboardManageHealthConnectSubtitle;

  /// No description provided for @healthDashboardHealthConnectImported.
  ///
  /// In en, this message translates to:
  /// **'Health Connect data imported'**
  String get healthDashboardHealthConnectImported;

  /// No description provided for @healthDashboardHealthConnectRepaired.
  ///
  /// In en, this message translates to:
  /// **'Health Connect cache repaired'**
  String get healthDashboardHealthConnectRepaired;

  /// No description provided for @healthDashboardSyncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Sync already in progress'**
  String get healthDashboardSyncInProgress;

  /// No description provided for @healthDashboardSyncInProgressBody.
  ///
  /// In en, this message translates to:
  /// **'A Health Connect import or cloud sync is still running. Wait for it to finish before starting another one.'**
  String get healthDashboardSyncInProgressBody;

  /// No description provided for @healthDashboardSyncNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No health data changes to sync'**
  String get healthDashboardSyncNoChanges;

  /// No description provided for @healthDashboardRepairHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Start Health Connect import over'**
  String get healthDashboardRepairHealthConnect;

  /// No description provided for @healthDashboardRepairHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear locally imported Health Connect data and import history again.'**
  String get healthDashboardRepairHealthConnectSubtitle;

  /// No description provided for @healthDashboardResetHealthConnectDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes all locally imported Health Connect cache and canonical records on this device. It does not affect Health Connect or cloud data. The next import starts from the beginning and can take a long time. Regular imports resume from the last successful sync.'**
  String get healthDashboardResetHealthConnectDescription;

  /// No description provided for @healthDashboardStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get healthDashboardStartOver;

  /// No description provided for @healthDashboardConnectHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests access and imports all available historical data from Health Connect.'**
  String get healthDashboardConnectHealthConnectSubtitle;

  /// No description provided for @healthDashboardHealthConnectAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Export Health Connect analysis'**
  String get healthDashboardHealthConnectAnalysis;

  /// No description provided for @healthDashboardHealthConnectAnalysisSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read every supported type and save raw records, metadata, sessions, routes, and per-type errors to a separate SQLite database.'**
  String get healthDashboardHealthConnectAnalysisSubtitle;

  /// No description provided for @healthDashboardHealthConnectAnalysisFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect analysis export failed'**
  String get healthDashboardHealthConnectAnalysisFailed;

  /// No description provided for @healthDashboardHealthConnectDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Export Health Connect discovery'**
  String get healthDashboardHealthConnectDiscovery;

  /// No description provided for @healthDashboardHealthConnectDiscoverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Quickly inspect every supported type with one sample page each. This does not export full history.'**
  String get healthDashboardHealthConnectDiscoverySubtitle;

  /// No description provided for @healthDashboardHealthConnectDiscoveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect discovery export failed'**
  String get healthDashboardHealthConnectDiscoveryFailed;

  /// No description provided for @healthDashboardHealthConnectComparison.
  ///
  /// In en, this message translates to:
  /// **'Export source comparison'**
  String get healthDashboardHealthConnectComparison;

  /// No description provided for @healthDashboardHealthConnectComparisonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export 90 days of compact Zepp, Google Fit, and Renpho values. Excludes raw records, routes, and other sources.'**
  String get healthDashboardHealthConnectComparisonSubtitle;

  /// No description provided for @healthDashboardHealthConnectComparisonDone.
  ///
  /// In en, this message translates to:
  /// **'Source comparison saved to Downloads'**
  String get healthDashboardHealthConnectComparisonDone;

  /// No description provided for @healthDashboardHealthConnectComparisonFailed.
  ///
  /// In en, this message translates to:
  /// **'Source comparison export failed'**
  String get healthDashboardHealthConnectComparisonFailed;

  /// No description provided for @healthDashboardHealthConnectComparisonProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Exporting source comparison'**
  String get healthDashboardHealthConnectComparisonProgressTitle;

  /// No description provided for @healthDashboardHealthConnectComparisonProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Preparing source comparison...'**
  String get healthDashboardHealthConnectComparisonProgressStatus;

  /// No description provided for @healthDashboardHealthConnectComparisonProgressCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Health Connect records processed'**
  String healthDashboardHealthConnectComparisonProgressCount(int count);

  /// No description provided for @healthDashboardHealthConnectComparisonProgressHint.
  ///
  /// In en, this message translates to:
  /// **'The export keeps running in the background with a notification. You can switch away or turn the screen off.'**
  String get healthDashboardHealthConnectComparisonProgressHint;

  /// No description provided for @healthDashboardAutoHealthConnectSync.
  ///
  /// In en, this message translates to:
  /// **'Sync Health Connect on open'**
  String get healthDashboardAutoHealthConnectSync;

  /// No description provided for @healthDashboardAutoHealthConnectSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import Health Connect data whenever the dashboard opens.'**
  String get healthDashboardAutoHealthConnectSyncSubtitle;

  /// No description provided for @healthDashboardSettings.
  ///
  /// In en, this message translates to:
  /// **'Health dashboard settings'**
  String get healthDashboardSettings;

  /// No description provided for @healthDashboardDataToShow.
  ///
  /// In en, this message translates to:
  /// **'Data to show'**
  String get healthDashboardDataToShow;

  /// No description provided for @healthDashboardSectionAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get healthDashboardSectionAccess;

  /// No description provided for @healthDashboardSectionSelect.
  ///
  /// In en, this message translates to:
  /// **'What to collect'**
  String get healthDashboardSectionSelect;

  /// No description provided for @healthDashboardSectionSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing is pulled unless you enable it here.'**
  String get healthDashboardSectionSelectHint;

  /// No description provided for @healthDashboardSectionCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get healthDashboardSectionCollect;

  /// No description provided for @healthDashboardSectionCollectHint.
  ///
  /// In en, this message translates to:
  /// **'Fills the new typed store. Not shown on the dashboard yet.'**
  String get healthDashboardSectionCollectHint;

  /// No description provided for @healthDashboardSectionCurrent.
  ///
  /// In en, this message translates to:
  /// **'Dashboard data'**
  String get healthDashboardSectionCurrent;

  /// No description provided for @healthDashboardSectionCurrentHint.
  ///
  /// In en, this message translates to:
  /// **'The older import that still feeds the dashboard you see.'**
  String get healthDashboardSectionCurrentHint;

  /// No description provided for @healthDashboardDataTypes.
  ///
  /// In en, this message translates to:
  /// **'Data types'**
  String get healthDashboardDataTypes;

  /// No description provided for @healthDashboardDataTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what to pull from Health Connect'**
  String get healthDashboardDataTypesSubtitle;

  /// No description provided for @healthDashboardDataSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get healthDashboardDataSources;

  /// No description provided for @healthDashboardDataSourcesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which app each type is pulled from'**
  String get healthDashboardDataSourcesSubtitle;

  /// No description provided for @healthDashboardScanSources.
  ///
  /// In en, this message translates to:
  /// **'Scan available data'**
  String get healthDashboardScanSources;

  /// No description provided for @healthDashboardScanSourcesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finds which types hold data and which apps wrote it'**
  String get healthDashboardScanSourcesSubtitle;

  /// No description provided for @healthDashboardImportSelected.
  ///
  /// In en, this message translates to:
  /// **'Import selected data'**
  String get healthDashboardImportSelected;

  /// No description provided for @healthDashboardImportSelectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full history for every enabled type'**
  String get healthDashboardImportSelectedSubtitle;

  /// No description provided for @healthDashboardImportRestart.
  ///
  /// In en, this message translates to:
  /// **'Re-import from scratch'**
  String get healthDashboardImportRestart;

  /// No description provided for @healthDashboardImportRestartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clears stored data and reads all history again'**
  String get healthDashboardImportRestartSubtitle;

  /// No description provided for @healthDashboardSyncChanges.
  ///
  /// In en, this message translates to:
  /// **'Sync changes now'**
  String get healthDashboardSyncChanges;

  /// No description provided for @healthDashboardSyncChangesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fetches only what changed since the last sync'**
  String get healthDashboardSyncChangesSubtitle;

  /// No description provided for @healthDashboardNoTypesFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing scanned yet. Run a scan to see what is available.'**
  String get healthDashboardNoTypesFound;

  /// No description provided for @healthDashboardNoSourcesFound.
  ///
  /// In en, this message translates to:
  /// **'No apps found for this type yet.'**
  String get healthDashboardNoSourcesFound;

  /// No description provided for @healthDashboardTypeRecordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} imported'**
  String healthDashboardTypeRecordCount(int count);

  /// No description provided for @healthDashboardDataSourcesHint.
  ///
  /// In en, this message translates to:
  /// **'Apps this data type is read from. Switching one off keeps what it already contributed - it only stops being read and stops counting towards totals.'**
  String get healthDashboardDataSourcesHint;

  /// No description provided for @healthDashboardApps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get healthDashboardApps;

  /// No description provided for @healthDashboardAppsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch writing apps on or off and set which one wins'**
  String get healthDashboardAppsSubtitle;

  /// No description provided for @healthDashboardNoAppsFound.
  ///
  /// In en, this message translates to:
  /// **'No writing apps known yet. Scan for sources first.'**
  String get healthDashboardNoAppsFound;

  /// No description provided for @healthDashboardAppPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority order'**
  String get healthDashboardAppPriority;

  /// No description provided for @healthDashboardAppPriorityHint.
  ///
  /// In en, this message translates to:
  /// **'The topmost app with data for a day is the one that day\'s totals are computed from. Apps below it stay as a fallback for days it did not cover.'**
  String get healthDashboardAppPriorityHint;

  /// No description provided for @healthDashboardAppRowCount.
  ///
  /// In en, this message translates to:
  /// **'{count} rows stored'**
  String healthDashboardAppRowCount(int count);

  /// No description provided for @healthDashboardAppTypeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} data types'**
  String healthDashboardAppTypeCount(int count);

  /// No description provided for @healthDashboardAppMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Higher priority'**
  String get healthDashboardAppMoveUp;

  /// No description provided for @healthDashboardAppMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Lower priority'**
  String get healthDashboardAppMoveDown;

  /// No description provided for @healthDashboardAppDeleteData.
  ///
  /// In en, this message translates to:
  /// **'Delete stored data'**
  String get healthDashboardAppDeleteData;

  /// No description provided for @healthDashboardAppDeleteDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete every row this app contributed and shrink the database. Switching the app off instead keeps its data and costs nothing to undo.'**
  String get healthDashboardAppDeleteDataConfirm;

  /// No description provided for @healthDashboardAppDeleteHere.
  ///
  /// In en, this message translates to:
  /// **'Free up space on this device'**
  String get healthDashboardAppDeleteHere;

  /// No description provided for @healthDashboardAppDeleteHereHint.
  ///
  /// In en, this message translates to:
  /// **'Removes the rows here only. Other devices keep their copy, and this one gets it back on the next sync unless the app is switched off.'**
  String get healthDashboardAppDeleteHereHint;

  /// No description provided for @healthDashboardAppDeleteEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Remove from every device'**
  String get healthDashboardAppDeleteEverywhere;

  /// No description provided for @healthDashboardAppDeleteEverywhereHint.
  ///
  /// In en, this message translates to:
  /// **'Says the data is wrong and deletes the server copy too, so every device drops it. This cannot be undone.'**
  String get healthDashboardAppDeleteEverywhereHint;

  /// No description provided for @healthDashboardAutoSync.
  ///
  /// In en, this message translates to:
  /// **'Sync changes on open'**
  String get healthDashboardAutoSync;

  /// No description provided for @healthDashboardAutoSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fetch what Health Connect reports as changed each time the tool opens. Off means data only arrives when you import manually.'**
  String get healthDashboardAutoSyncSubtitle;

  /// No description provided for @healthDashboardImportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Import full history?'**
  String get healthDashboardImportConfirmTitle;

  /// No description provided for @healthDashboardImportConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{count} data types are selected. Reading their full history can take hours on a large store. It continues in the background and can be interrupted.'**
  String healthDashboardImportConfirmBody(int count);

  /// No description provided for @healthDashboardImportConfirmNoTypes.
  ///
  /// In en, this message translates to:
  /// **'No data types are selected, so an import would store nothing. Scan for sources first, then pick what to collect.'**
  String get healthDashboardImportConfirmNoTypes;

  /// No description provided for @healthDashboardScanFirstHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been discovered yet. Scan Health Connect to find which data types hold data and which apps wrote them.'**
  String get healthDashboardScanFirstHint;

  /// No description provided for @healthDashboardSourceRecordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} seen'**
  String healthDashboardSourceRecordCount(int count);

  /// No description provided for @healthDashboardStoreSummary.
  ///
  /// In en, this message translates to:
  /// **'{points} measurements, {sessions} sessions'**
  String healthDashboardStoreSummary(int points, int sessions);

  /// No description provided for @healthDashboardStoreEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing stored yet. Scan, then import.'**
  String get healthDashboardStoreEmptyHint;

  /// No description provided for @healthDashboardStoreRollupRows.
  ///
  /// In en, this message translates to:
  /// **'{rows} daily summary rows'**
  String healthDashboardStoreRollupRows(int rows);

  /// No description provided for @healthDashboardBaselineEstablished.
  ///
  /// In en, this message translates to:
  /// **'Change tracking started. Run an import to load history.'**
  String get healthDashboardBaselineEstablished;

  /// No description provided for @healthDashboardSyncChangesResult.
  ///
  /// In en, this message translates to:
  /// **'{updated} updated, {removed} removed'**
  String healthDashboardSyncChangesResult(int updated, int removed);

  /// No description provided for @healthDashboardFullImportNeeded.
  ///
  /// In en, this message translates to:
  /// **'Change tracking expired and recovery failed. A full import is needed.'**
  String get healthDashboardFullImportNeeded;

  /// No description provided for @healthDashboardSyncRecovered.
  ///
  /// In en, this message translates to:
  /// **'Change tracking expired. Re-read recent history: {imported} records.'**
  String healthDashboardSyncRecovered(int imported);

  /// No description provided for @healthDashboardShowTreadmill.
  ///
  /// In en, this message translates to:
  /// **'Treadmill workouts'**
  String get healthDashboardShowTreadmill;

  /// No description provided for @healthDashboardShowTreadmillSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Include local treadmill runs in dashboard totals and activity.'**
  String get healthDashboardShowTreadmillSubtitle;

  /// No description provided for @healthDashboardSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get healthDashboardSync;

  /// No description provided for @healthDashboardSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get healthDashboardSyncNow;

  /// No description provided for @healthDashboardSyncEnabled.
  ///
  /// In en, this message translates to:
  /// **'Sync health records with your configured backend.'**
  String get healthDashboardSyncEnabled;

  /// No description provided for @healthDashboardSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enable backend sync in Settings first.'**
  String get healthDashboardSyncDisabled;

  /// No description provided for @healthDashboardSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Synced: {pushed} pushed, {pulled} pulled'**
  String healthDashboardSyncSuccess(int pushed, int pulled);

  /// No description provided for @healthDashboardSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Health data sync failed'**
  String get healthDashboardSyncFailed;

  /// No description provided for @healthDashboardHealthConnectWorkout.
  ///
  /// In en, this message translates to:
  /// **'Health Connect workout'**
  String get healthDashboardHealthConnectWorkout;

  /// No description provided for @healthDashboardLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get healthDashboardLastSevenDays;

  /// No description provided for @healthDashboardHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get healthDashboardHistory;

  /// No description provided for @healthDashboardDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get healthDashboardDetails;

  /// No description provided for @healthDashboardDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get healthDashboardDate;

  /// No description provided for @healthDashboardTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get healthDashboardTime;

  /// No description provided for @healthDashboardSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get healthDashboardSource;

  /// No description provided for @healthDashboardData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get healthDashboardData;

  /// No description provided for @healthDashboardHuaweiHealth.
  ///
  /// In en, this message translates to:
  /// **'Huawei Health'**
  String get healthDashboardHuaweiHealth;

  /// No description provided for @healthDashboardAmazfit.
  ///
  /// In en, this message translates to:
  /// **'Amazfit / Zepp'**
  String get healthDashboardAmazfit;

  /// No description provided for @healthDashboardGoogleFit.
  ///
  /// In en, this message translates to:
  /// **'Google Fit'**
  String get healthDashboardGoogleFit;

  /// No description provided for @healthDashboardSamsungHealth.
  ///
  /// In en, this message translates to:
  /// **'Samsung Health'**
  String get healthDashboardSamsungHealth;

  /// No description provided for @healthDashboardFitbit.
  ///
  /// In en, this message translates to:
  /// **'Fitbit'**
  String get healthDashboardFitbit;

  /// No description provided for @healthDashboardGarmin.
  ///
  /// In en, this message translates to:
  /// **'Garmin'**
  String get healthDashboardGarmin;

  /// No description provided for @healthDashboardWithings.
  ///
  /// In en, this message translates to:
  /// **'Withings'**
  String get healthDashboardWithings;

  /// No description provided for @healthDashboardRenpho.
  ///
  /// In en, this message translates to:
  /// **'Renpho'**
  String get healthDashboardRenpho;

  /// No description provided for @healthDashboardMiFitness.
  ///
  /// In en, this message translates to:
  /// **'Mi Fitness'**
  String get healthDashboardMiFitness;

  /// No description provided for @healthDashboardSourceHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthDashboardSourceHealthConnect;

  /// No description provided for @healthDashboardSourceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown app'**
  String get healthDashboardSourceUnknown;

  /// No description provided for @healthDashboardSourcePreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferred data sources'**
  String get healthDashboardSourcePreferences;

  /// No description provided for @healthDashboardSourcePreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use a preferred app for each metric when records overlap.'**
  String get healthDashboardSourcePreferencesSubtitle;

  /// No description provided for @healthDashboardAnySource.
  ///
  /// In en, this message translates to:
  /// **'Any source'**
  String get healthDashboardAnySource;

  /// No description provided for @healthDashboardNap.
  ///
  /// In en, this message translates to:
  /// **'Nap'**
  String get healthDashboardNap;

  /// No description provided for @healthDashboardNaps.
  ///
  /// In en, this message translates to:
  /// **'Naps'**
  String get healthDashboardNaps;

  /// No description provided for @healthDashboardAllData.
  ///
  /// In en, this message translates to:
  /// **'All Health Data'**
  String get healthDashboardAllData;

  /// No description provided for @healthDashboardSleepDetails.
  ///
  /// In en, this message translates to:
  /// **'Sleep details'**
  String get healthDashboardSleepDetails;

  /// No description provided for @healthDashboardSleepDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get healthDashboardSleepDuration;

  /// No description provided for @healthDashboardSleepStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get healthDashboardSleepStart;

  /// No description provided for @healthDashboardSleepEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get healthDashboardSleepEnd;

  /// No description provided for @healthDashboardSleepStageTimes.
  ///
  /// In en, this message translates to:
  /// **'×{count}'**
  String healthDashboardSleepStageTimes(int count);

  /// No description provided for @healthDashboardSleepStageDuration.
  ///
  /// In en, this message translates to:
  /// **'{duration} ({count} times)'**
  String healthDashboardSleepStageDuration(Object duration, Object count);

  /// No description provided for @healthDashboardSleepStages.
  ///
  /// In en, this message translates to:
  /// **'Sleep stages'**
  String get healthDashboardSleepStages;

  /// No description provided for @healthDashboardTrends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get healthDashboardTrends;

  /// No description provided for @healthDashboardWeightTrend.
  ///
  /// In en, this message translates to:
  /// **'Weight · last 7 days'**
  String get healthDashboardWeightTrend;

  /// No description provided for @healthDashboardPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get healthDashboardPreviousDay;

  /// No description provided for @healthDashboardNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get healthDashboardNextDay;

  /// No description provided for @healthDashboardSleepAwake.
  ///
  /// In en, this message translates to:
  /// **'Awake'**
  String get healthDashboardSleepAwake;

  /// No description provided for @healthDashboardSleepRem.
  ///
  /// In en, this message translates to:
  /// **'REM'**
  String get healthDashboardSleepRem;

  /// No description provided for @healthDashboardSleepLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get healthDashboardSleepLight;

  /// No description provided for @healthDashboardSleepDeep.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get healthDashboardSleepDeep;

  /// No description provided for @healthDashboardHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get healthDashboardHeartRate;

  /// No description provided for @healthDashboardNoSleepHeartRate.
  ///
  /// In en, this message translates to:
  /// **'No heart-rate samples during this sleep session'**
  String get healthDashboardNoSleepHeartRate;

  /// No description provided for @healthDashboardSectionBackground.
  ///
  /// In en, this message translates to:
  /// **'Automatic sync'**
  String get healthDashboardSectionBackground;

  /// No description provided for @healthDashboardBackgroundSync.
  ///
  /// In en, this message translates to:
  /// **'Sync in the background'**
  String get healthDashboardBackgroundSync;

  /// No description provided for @healthDashboardBackgroundSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import Health Connect changes and send them to the backend while the app is closed.'**
  String get healthDashboardBackgroundSyncSubtitle;

  /// No description provided for @healthDashboardBackup.
  ///
  /// In en, this message translates to:
  /// **'Data backup'**
  String get healthDashboardBackup;

  /// No description provided for @healthDashboardExportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export health database'**
  String get healthDashboardExportBackup;

  /// No description provided for @healthDashboardExportBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save Health Dashboard records as a SQLite database.'**
  String get healthDashboardExportBackupSubtitle;

  /// No description provided for @healthDashboardExportBackupWarning.
  ///
  /// In en, this message translates to:
  /// **'Exporting a large health database can take a while. It keeps running if you leave the app, and the file is saved when it finishes.'**
  String get healthDashboardExportBackupWarning;

  /// No description provided for @healthDashboardExportBackupProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Exporting health database'**
  String get healthDashboardExportBackupProgressTitle;

  /// No description provided for @healthDashboardExportBackupProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Measuring the database...'**
  String get healthDashboardExportBackupProgressStatus;

  /// No description provided for @healthDashboardExportBackupStatusWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing the backup file...'**
  String get healthDashboardExportBackupStatusWriting;

  /// No description provided for @healthDashboardExportBackupStatusSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving to the Downloads folder...'**
  String get healthDashboardExportBackupStatusSaving;

  /// No description provided for @healthDashboardExportBackupProgressCount.
  ///
  /// In en, this message translates to:
  /// **'Written {processed} of {total} rows'**
  String healthDashboardExportBackupProgressCount(int processed, int total);

  /// No description provided for @healthDashboardExportBackupProgressHint.
  ///
  /// In en, this message translates to:
  /// **'You can leave the app; the backup keeps being written in the background.'**
  String get healthDashboardExportBackupProgressHint;

  /// No description provided for @healthDashboardExportBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export health database'**
  String get healthDashboardExportBackupFailed;

  /// No description provided for @healthDashboardExportBackupSavedDownloads.
  ///
  /// In en, this message translates to:
  /// **'Health database saved to the Downloads folder'**
  String get healthDashboardExportBackupSavedDownloads;

  /// No description provided for @healthDashboardExportBackupSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Health database saved to {path}'**
  String healthDashboardExportBackupSavedTo(String path);

  /// No description provided for @healthDashboardImportBackup.
  ///
  /// In en, this message translates to:
  /// **'Import health database'**
  String get healthDashboardImportBackup;

  /// No description provided for @healthDashboardImportBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replace all stored records with a Health Dashboard SQLite backup.'**
  String get healthDashboardImportBackupSubtitle;

  /// No description provided for @healthDashboardImportBackupWarning.
  ///
  /// In en, this message translates to:
  /// **'This deletes all stored health data and replaces it with the backup\'s contents. Anything collected since the backup was taken is lost. Health Connect is not touched, so a new import can fetch that data again.'**
  String get healthDashboardImportBackupWarning;

  /// No description provided for @healthDashboardImportBackupReplace.
  ///
  /// In en, this message translates to:
  /// **'Delete and restore'**
  String get healthDashboardImportBackupReplace;

  /// No description provided for @healthDashboardImportBackupTooNew.
  ///
  /// In en, this message translates to:
  /// **'This backup comes from a newer app version and cannot be restored'**
  String get healthDashboardImportBackupTooNew;

  /// No description provided for @healthDashboardImportBackupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} health records'**
  String healthDashboardImportBackupSuccess(int count);

  /// No description provided for @healthDashboardImportBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not import health database'**
  String get healthDashboardImportBackupFailed;

  /// No description provided for @healthDashboardSelectedDay.
  ///
  /// In en, this message translates to:
  /// **'Selected day'**
  String get healthDashboardSelectedDay;

  /// No description provided for @healthDashboardImportBackupProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Restoring health database'**
  String get healthDashboardImportBackupProgressTitle;

  /// No description provided for @healthDashboardImportBackupProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Replacing table {processed} of {total}...'**
  String healthDashboardImportBackupProgressStatus(int processed, int total);

  /// No description provided for @healthDashboardImportBackupProgressCount.
  ///
  /// In en, this message translates to:
  /// **'Restored {processed} of {total} tables'**
  String healthDashboardImportBackupProgressCount(int processed, int total);

  /// No description provided for @healthDashboardImportBackupProgressHint.
  ///
  /// In en, this message translates to:
  /// **'You can leave the app; the restore keeps running in the background.'**
  String get healthDashboardImportBackupProgressHint;

  /// No description provided for @healthDashboardImportHealthConnectProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Importing health data'**
  String get healthDashboardImportHealthConnectProgressTitle;

  /// No description provided for @healthDashboardImportHealthConnectProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Fetching records from Health Connect...'**
  String get healthDashboardImportHealthConnectProgressStatus;

  /// No description provided for @healthDashboardImportHealthConnectProgressCount.
  ///
  /// In en, this message translates to:
  /// **'Fetched {count} records so far'**
  String healthDashboardImportHealthConnectProgressCount(int count);

  /// No description provided for @healthDashboardImportHealthConnectProgressHint.
  ///
  /// In en, this message translates to:
  /// **'The import keeps running in the background with a notification. You can switch away or turn the screen off.'**
  String get healthDashboardImportHealthConnectProgressHint;

  /// No description provided for @healthDashboardHealthConnectAnalysisProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Exporting Health Connect analysis'**
  String get healthDashboardHealthConnectAnalysisProgressTitle;

  /// No description provided for @healthDashboardHealthConnectAnalysisProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Reading Health Connect records...'**
  String get healthDashboardHealthConnectAnalysisProgressStatus;

  /// No description provided for @healthDashboardHealthConnectAnalysisProgressCount.
  ///
  /// In en, this message translates to:
  /// **'Analyzed {count} records'**
  String healthDashboardHealthConnectAnalysisProgressCount(int count);

  /// No description provided for @healthDashboardHealthConnectAnalysisProgressHint.
  ///
  /// In en, this message translates to:
  /// **'This does not change dashboard data. The export keeps running in the background with a notification.'**
  String get healthDashboardHealthConnectAnalysisProgressHint;

  /// No description provided for @healthDashboardSevenDayTotal.
  ///
  /// In en, this message translates to:
  /// **'7-Day Total'**
  String get healthDashboardSevenDayTotal;

  /// No description provided for @healthDashboardSevenDayAvg.
  ///
  /// In en, this message translates to:
  /// **'7-Day Avg'**
  String get healthDashboardSevenDayAvg;

  /// No description provided for @healthDashboardSevenDayMin.
  ///
  /// In en, this message translates to:
  /// **'7-Day Min'**
  String get healthDashboardSevenDayMin;

  /// No description provided for @healthDashboardSevenDayMax.
  ///
  /// In en, this message translates to:
  /// **'7-Day Max'**
  String get healthDashboardSevenDayMax;

  /// No description provided for @healthDashboardNightAvg.
  ///
  /// In en, this message translates to:
  /// **'Night Avg'**
  String get healthDashboardNightAvg;

  /// No description provided for @healthDashboardNightMin.
  ///
  /// In en, this message translates to:
  /// **'Night Min'**
  String get healthDashboardNightMin;

  /// No description provided for @healthDashboardNightMax.
  ///
  /// In en, this message translates to:
  /// **'Night Max'**
  String get healthDashboardNightMax;

  /// No description provided for @healthDashboardDayTotal.
  ///
  /// In en, this message translates to:
  /// **'Day Total'**
  String get healthDashboardDayTotal;

  /// No description provided for @healthDashboardDayAvg.
  ///
  /// In en, this message translates to:
  /// **'Day Avg'**
  String get healthDashboardDayAvg;

  /// No description provided for @healthDashboardDayMin.
  ///
  /// In en, this message translates to:
  /// **'Day Min'**
  String get healthDashboardDayMin;

  /// No description provided for @healthDashboardDayMax.
  ///
  /// In en, this message translates to:
  /// **'Day Max'**
  String get healthDashboardDayMax;

  /// No description provided for @healthDashboardWorkoutDayTotals.
  ///
  /// In en, this message translates to:
  /// **'Day total'**
  String get healthDashboardWorkoutDayTotals;

  /// No description provided for @healthDashboardWorkoutSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get healthDashboardWorkoutSessions;

  /// No description provided for @healthDashboardPace.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get healthDashboardPace;

  /// No description provided for @healthDashboardAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get healthDashboardAverage;

  /// No description provided for @healthDashboardMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get healthDashboardMinimum;

  /// No description provided for @healthDashboardMaximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get healthDashboardMaximum;

  /// No description provided for @healthDashboardAvgHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Avg heart rate'**
  String get healthDashboardAvgHeartRate;

  /// No description provided for @healthDashboardMaxHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Max heart rate'**
  String get healthDashboardMaxHeartRate;

  /// No description provided for @healthDashboardAvgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get healthDashboardAvgSpeed;

  /// No description provided for @healthDashboardMaxSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get healthDashboardMaxSpeed;

  /// No description provided for @healthDashboardCadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence'**
  String get healthDashboardCadence;

  /// No description provided for @healthDashboardPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get healthDashboardPower;

  /// No description provided for @healthDashboardDuringWorkout.
  ///
  /// In en, this message translates to:
  /// **'During the workout'**
  String get healthDashboardDuringWorkout;

  /// No description provided for @healthDashboardLaps.
  ///
  /// In en, this message translates to:
  /// **'Laps'**
  String get healthDashboardLaps;

  /// No description provided for @healthDashboardLap.
  ///
  /// In en, this message translates to:
  /// **'Lap {number}'**
  String healthDashboardLap(int number);

  /// No description provided for @healthDashboardSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get healthDashboardSpeed;

  /// No description provided for @healthDashboardCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get healthDashboardCount;

  /// No description provided for @healthDashboardBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure'**
  String get healthDashboardBloodPressure;

  /// No description provided for @healthDashboardPercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get healthDashboardPercentage;

  /// No description provided for @healthDashboardFloors.
  ///
  /// In en, this message translates to:
  /// **'Floors'**
  String get healthDashboardFloors;

  /// No description provided for @healthDashboardDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get healthDashboardDuration;

  /// No description provided for @treadmillSyncToHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Sync workouts to Health Connect'**
  String get treadmillSyncToHealthConnect;

  /// No description provided for @treadmillSyncToHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write treadmill run sessions to Health Connect when finished.'**
  String get treadmillSyncToHealthConnectSubtitle;

  /// No description provided for @healthDashboardCloudBackendSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud Backend Sync'**
  String get healthDashboardCloudBackendSync;

  /// No description provided for @healthDashboardHealthConnectSettings.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthDashboardHealthConnectSettings;

  /// No description provided for @healthDashboardHealthConnectSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions, import, automatic sync on open, and starting the import over.'**
  String get healthDashboardHealthConnectSettingsSubtitle;

  /// No description provided for @healthDashboardHealthConnectOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Health Connect settings'**
  String get healthDashboardHealthConnectOpenFailed;

  /// No description provided for @healthDashboardHealthConnectImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect import failed'**
  String get healthDashboardHealthConnectImportFailed;

  /// No description provided for @healthDashboardHealthConnectRepairFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect repair failed'**
  String get healthDashboardHealthConnectRepairFailed;

  /// No description provided for @healthDashboardHrv.
  ///
  /// In en, this message translates to:
  /// **'HRV (RMSSD)'**
  String get healthDashboardHrv;

  /// No description provided for @healthDashboardOxygenSaturation.
  ///
  /// In en, this message translates to:
  /// **'Oxygen Saturation'**
  String get healthDashboardOxygenSaturation;

  /// No description provided for @healthDashboardRespiratoryRate.
  ///
  /// In en, this message translates to:
  /// **'Respiratory Rate'**
  String get healthDashboardRespiratoryRate;

  /// No description provided for @healthDashboardBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get healthDashboardBodyFat;

  /// No description provided for @healthDashboardBloodGlucose.
  ///
  /// In en, this message translates to:
  /// **'Blood Glucose'**
  String get healthDashboardBloodGlucose;

  /// No description provided for @healthDashboardBmr.
  ///
  /// In en, this message translates to:
  /// **'BMR'**
  String get healthDashboardBmr;

  /// No description provided for @healthDashboardVo2Max.
  ///
  /// In en, this message translates to:
  /// **'VO2 Max'**
  String get healthDashboardVo2Max;

  /// No description provided for @healthDashboardLatestOxygenSaturation.
  ///
  /// In en, this message translates to:
  /// **'Latest Oxygen Saturation'**
  String get healthDashboardLatestOxygenSaturation;

  /// No description provided for @healthDashboardLatestRespiratoryRate.
  ///
  /// In en, this message translates to:
  /// **'Latest Respiratory Rate'**
  String get healthDashboardLatestRespiratoryRate;

  /// No description provided for @healthDashboardLatestBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Latest Body Fat'**
  String get healthDashboardLatestBodyFat;

  /// No description provided for @healthDashboardHrvTrend.
  ///
  /// In en, this message translates to:
  /// **'HRV (RMSSD) · last 7 days'**
  String get healthDashboardHrvTrend;

  /// No description provided for @healthDashboardOxygenSaturationTrend.
  ///
  /// In en, this message translates to:
  /// **'Oxygen Saturation (SpO2) · last 7 days'**
  String get healthDashboardOxygenSaturationTrend;

  /// No description provided for @healthDashboardRespiratoryRateTrend.
  ///
  /// In en, this message translates to:
  /// **'Respiratory Rate · last 7 days'**
  String get healthDashboardRespiratoryRateTrend;

  /// No description provided for @healthDashboardWeightBodyFatTrend.
  ///
  /// In en, this message translates to:
  /// **'Weight & Body Fat · last 7 days'**
  String get healthDashboardWeightBodyFatTrend;

  /// No description provided for @healthDashboardChartNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get healthDashboardChartNoData;

  /// No description provided for @healthDashboardLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get healthDashboardLoadMore;

  /// No description provided for @healthDashboardScrollToTop.
  ///
  /// In en, this message translates to:
  /// **'Scroll to top'**
  String get healthDashboardScrollToTop;

  /// No description provided for @healthDashboardShowMoreRecords.
  ///
  /// In en, this message translates to:
  /// **'Show 100 more ({count} remaining)'**
  String healthDashboardShowMoreRecords(int count);

  /// No description provided for @healthDashboardLoadMoreRecords.
  ///
  /// In en, this message translates to:
  /// **'Load more records…'**
  String get healthDashboardLoadMoreRecords;

  /// No description provided for @healthDashboardHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get healthDashboardHeight;

  /// No description provided for @healthDashboardHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get healthDashboardHydration;

  /// No description provided for @healthDashboardBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI'**
  String get healthDashboardBmi;

  /// No description provided for @healthDashboardNoMetricDataInWeek.
  ///
  /// In en, this message translates to:
  /// **'No {metric} in these 7 days'**
  String healthDashboardNoMetricDataInWeek(String metric);

  /// No description provided for @healthDashboardNoMetricDataInWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Pick another day, or check that the type and its source are switched on.'**
  String get healthDashboardNoMetricDataInWeekHint;

  /// No description provided for @healthDashboardBackToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get healthDashboardBackToToday;

  /// No description provided for @healthDashboardNoMetricHistory.
  ///
  /// In en, this message translates to:
  /// **'Nothing stored for {metric}'**
  String healthDashboardNoMetricHistory(String metric);

  /// No description provided for @healthDashboardNoMetricHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Import this type from Health Connect to fill the history.'**
  String get healthDashboardNoMetricHistoryHint;

  /// No description provided for @healthDashboardNoWorkoutsOnDay.
  ///
  /// In en, this message translates to:
  /// **'No workouts on this day'**
  String get healthDashboardNoWorkoutsOnDay;

  /// No description provided for @healthDashboardNoSleepOnDay.
  ///
  /// In en, this message translates to:
  /// **'No sleep recorded for this day'**
  String get healthDashboardNoSleepOnDay;

  /// No description provided for @healthDashboardSleepQuality.
  ///
  /// In en, this message translates to:
  /// **'Sleep quality'**
  String get healthDashboardSleepQuality;

  /// No description provided for @healthDashboardSleepQualityDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Compared against general adult sleep-study ranges. Not a medical assessment.'**
  String get healthDashboardSleepQualityDisclaimer;

  /// No description provided for @healthDashboardSleepRatingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get healthDashboardSleepRatingGood;

  /// No description provided for @healthDashboardSleepRatingFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get healthDashboardSleepRatingFair;

  /// No description provided for @healthDashboardSleepRatingPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get healthDashboardSleepRatingPoor;

  /// No description provided for @healthDashboardSleepScore.
  ///
  /// In en, this message translates to:
  /// **'{score} of 100'**
  String healthDashboardSleepScore(int score);

  /// No description provided for @healthDashboardSleepAsleep.
  ///
  /// In en, this message translates to:
  /// **'Asleep'**
  String get healthDashboardSleepAsleep;

  /// No description provided for @healthDashboardSleepTimeInBed.
  ///
  /// In en, this message translates to:
  /// **'In bed'**
  String get healthDashboardSleepTimeInBed;

  /// No description provided for @healthDashboardSleepEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get healthDashboardSleepEfficiency;

  /// No description provided for @healthDashboardSleepAwakenings.
  ///
  /// In en, this message translates to:
  /// **'Awake'**
  String get healthDashboardSleepAwakenings;

  /// No description provided for @healthDashboardSleepFindingAllInRange.
  ///
  /// In en, this message translates to:
  /// **'Duration, efficiency and stage shares are all in their usual ranges.'**
  String get healthDashboardSleepFindingAllInRange;

  /// No description provided for @healthDashboardSleepFindingDurationShort.
  ///
  /// In en, this message translates to:
  /// **'Less than 7 h asleep. Adults usually need 7-9 h.'**
  String get healthDashboardSleepFindingDurationShort;

  /// No description provided for @healthDashboardSleepFindingDurationLong.
  ///
  /// In en, this message translates to:
  /// **'More than 10 h asleep, well above the usual 7-9 h.'**
  String get healthDashboardSleepFindingDurationLong;

  /// No description provided for @healthDashboardSleepFindingEfficiencyLow.
  ///
  /// In en, this message translates to:
  /// **'Sleep efficiency below 85 %: a lot of the time in bed was spent awake.'**
  String get healthDashboardSleepFindingEfficiencyLow;

  /// No description provided for @healthDashboardSleepFindingDeepLow.
  ///
  /// In en, this message translates to:
  /// **'Deep sleep below 13 % of the night (usual range 13-23 %).'**
  String get healthDashboardSleepFindingDeepLow;

  /// No description provided for @healthDashboardSleepFindingDeepHigh.
  ///
  /// In en, this message translates to:
  /// **'Deep sleep above 23 % of the night (usual range 13-23 %).'**
  String get healthDashboardSleepFindingDeepHigh;

  /// No description provided for @healthDashboardSleepFindingRemLow.
  ///
  /// In en, this message translates to:
  /// **'REM below 20 % of the night (usual range 20-25 %).'**
  String get healthDashboardSleepFindingRemLow;

  /// No description provided for @healthDashboardSleepFindingRemHigh.
  ///
  /// In en, this message translates to:
  /// **'REM above 25 % of the night (usual range 20-25 %).'**
  String get healthDashboardSleepFindingRemHigh;

  /// No description provided for @healthDashboardSleepFindingAwakeHigh.
  ///
  /// In en, this message translates to:
  /// **'More than 30 minutes awake after falling asleep.'**
  String get healthDashboardSleepFindingAwakeHigh;

  /// No description provided for @healthDashboardSectionMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get healthDashboardSectionMaintenance;

  /// No description provided for @healthDashboardSectionMaintenanceHint.
  ///
  /// In en, this message translates to:
  /// **'Reclaims space. These actions delete stored rows.'**
  String get healthDashboardSectionMaintenanceHint;

  /// No description provided for @healthDashboardPruneUnused.
  ///
  /// In en, this message translates to:
  /// **'Clean up and shrink database'**
  String get healthDashboardPruneUnused;

  /// No description provided for @healthDashboardPruneUnusedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deletes rows nothing reads any more, then rewrites the file'**
  String get healthDashboardPruneUnusedSubtitle;

  /// No description provided for @healthDashboardPruneUnusedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Deletes every row written by switched-off apps ({apps}), plus orphaned rows and unused labels, then rewrites the database file. Switching those apps back on will not bring the data back - only a fresh import will. This cannot be undone.'**
  String healthDashboardPruneUnusedConfirm(String apps);

  /// No description provided for @healthDashboardPruneUnusedConfirmNoApps.
  ///
  /// In en, this message translates to:
  /// **'No app is switched off, so only orphaned rows and unused labels are removed before the database file is rewritten. This cannot be undone.'**
  String get healthDashboardPruneUnusedConfirmNoApps;

  /// No description provided for @healthDashboardPruneUnusedConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Clean up'**
  String get healthDashboardPruneUnusedConfirmAction;

  /// No description provided for @healthDashboardPruneUnusedDone.
  ///
  /// In en, this message translates to:
  /// **'{rows} rows removed, database rewritten'**
  String healthDashboardPruneUnusedDone(int rows);

  /// No description provided for @healthDashboardPruneUnusedFailed.
  ///
  /// In en, this message translates to:
  /// **'Cleaning up the health database failed'**
  String get healthDashboardPruneUnusedFailed;

  /// No description provided for @healthDashboardManageFellBack.
  ///
  /// In en, this message translates to:
  /// **'Health Connect has no settings screen on this device, so app info opened instead.'**
  String get healthDashboardManageFellBack;

  /// No description provided for @healthDashboardPermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Health Connect access needed'**
  String get healthDashboardPermissionNeeded;

  /// No description provided for @healthDashboardPermissionNeededBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing was granted, so there is nothing to read. Grant read access in Health Connect, then start the import again.'**
  String get healthDashboardPermissionNeededBody;

  /// No description provided for @healthDashboardOpenHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Open Health Connect'**
  String get healthDashboardOpenHealthConnect;

  /// No description provided for @healthDashboardMetaApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get healthDashboardMetaApp;

  /// No description provided for @healthDashboardMetaPackage.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get healthDashboardMetaPackage;

  /// No description provided for @healthDashboardMetaOurType.
  ///
  /// In en, this message translates to:
  /// **'Our type'**
  String get healthDashboardMetaOurType;

  /// No description provided for @healthDashboardMetaMetricKey.
  ///
  /// In en, this message translates to:
  /// **'Metric key'**
  String get healthDashboardMetaMetricKey;

  /// No description provided for @healthDashboardMetaRecordType.
  ///
  /// In en, this message translates to:
  /// **'Health Connect type'**
  String get healthDashboardMetaRecordType;

  /// No description provided for @healthDashboardMetaActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get healthDashboardMetaActivity;

  /// No description provided for @healthDashboardMetaUnit.
  ///
  /// In en, this message translates to:
  /// **'Stored unit'**
  String get healthDashboardMetaUnit;

  /// No description provided for @healthDashboardMetaAggregation.
  ///
  /// In en, this message translates to:
  /// **'Daily aggregation'**
  String get healthDashboardMetaAggregation;

  /// No description provided for @healthDashboardMetaShape.
  ///
  /// In en, this message translates to:
  /// **'Storage shape'**
  String get healthDashboardMetaShape;

  /// No description provided for @healthDashboardMetaSource.
  ///
  /// In en, this message translates to:
  /// **'Ingested via'**
  String get healthDashboardMetaSource;

  /// No description provided for @healthDashboardMetaRowId.
  ///
  /// In en, this message translates to:
  /// **'Row id'**
  String get healthDashboardMetaRowId;

  /// No description provided for @healthDashboardMetaOrigin.
  ///
  /// In en, this message translates to:
  /// **'Health Connect record id'**
  String get healthDashboardMetaOrigin;

  /// No description provided for @healthDashboardMetaClientId.
  ///
  /// In en, this message translates to:
  /// **'Client record id'**
  String get healthDashboardMetaClientId;

  /// No description provided for @healthDashboardMetaDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get healthDashboardMetaDevice;

  /// No description provided for @healthDashboardMetaDuplicateOf.
  ///
  /// In en, this message translates to:
  /// **'Duplicate of'**
  String get healthDashboardMetaDuplicateOf;

  /// No description provided for @healthDashboardMetaStart.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get healthDashboardMetaStart;

  /// No description provided for @healthDashboardMetaEnd.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get healthDashboardMetaEnd;

  /// No description provided for @healthDashboardMetaDuration.
  ///
  /// In en, this message translates to:
  /// **'Spans'**
  String get healthDashboardMetaDuration;

  /// No description provided for @healthDashboardMetaAggregateIncluded.
  ///
  /// In en, this message translates to:
  /// **'Counts in totals'**
  String get healthDashboardMetaAggregateIncluded;

  /// No description provided for @healthDashboardMetaSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced to backend'**
  String get healthDashboardMetaSynced;

  /// No description provided for @healthDashboardMetaDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get healthDashboardMetaDeleted;

  /// No description provided for @healthDashboardMetaRawValues.
  ///
  /// In en, this message translates to:
  /// **'Stored values'**
  String get healthDashboardMetaRawValues;

  /// No description provided for @healthDashboardSectionDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get healthDashboardSectionDebug;

  /// No description provided for @healthDebugSourceGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated test data'**
  String get healthDebugSourceGenerated;

  /// No description provided for @healthDebugSeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Generated test data'**
  String get healthDebugSeedTitle;

  /// No description provided for @healthDebugSeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill Health Connect with a synthetic history'**
  String get healthDebugSeedSubtitle;

  /// No description provided for @healthDebugSeedWarning.
  ///
  /// In en, this message translates to:
  /// **'Debug builds only. Records are written into Health Connect as this app, marked as generated, and can be removed again below.'**
  String get healthDebugSeedWarning;

  /// No description provided for @healthDebugSeedRange.
  ///
  /// In en, this message translates to:
  /// **'Time range'**
  String get healthDebugSeedRange;

  /// No description provided for @healthDebugSeedDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String healthDebugSeedDays(int count);

  /// No description provided for @healthDebugSeedPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get healthDebugSeedPresets;

  /// No description provided for @healthDebugSeedPresetsHint.
  ///
  /// In en, this message translates to:
  /// **'A preset only picks a set of groups — adjust them below.'**
  String get healthDebugSeedPresetsHint;

  /// No description provided for @healthDebugSeedGroups.
  ///
  /// In en, this message translates to:
  /// **'Data groups'**
  String get healthDebugSeedGroups;

  /// No description provided for @healthDebugSeedActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get healthDebugSeedActions;

  /// No description provided for @healthDebugSeedGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate data'**
  String get healthDebugSeedGenerate;

  /// No description provided for @healthDebugSeedGenerateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Writes day by day and replaces days already generated'**
  String get healthDebugSeedGenerateSubtitle;

  /// No description provided for @healthDebugSeedGenerateConfirm.
  ///
  /// In en, this message translates to:
  /// **'Write {days} day(s) of generated data across {groups} group(s) into Health Connect?'**
  String healthDebugSeedGenerateConfirm(int days, int groups);

  /// No description provided for @healthDebugSeedGenerateAction.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get healthDebugSeedGenerateAction;

  /// No description provided for @healthDebugSeedProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} record(s)...'**
  String healthDebugSeedProgress(int count);

  /// No description provided for @healthDebugSeedDone.
  ///
  /// In en, this message translates to:
  /// **'Wrote {count} record(s)'**
  String healthDebugSeedDone(int count);

  /// No description provided for @healthDebugSeedPartial.
  ///
  /// In en, this message translates to:
  /// **'Wrote {written} record(s), {failed} failed'**
  String healthDebugSeedPartial(int written, int failed);

  /// No description provided for @healthDebugSeedClear.
  ///
  /// In en, this message translates to:
  /// **'Remove generated data'**
  String get healthDebugSeedClear;

  /// No description provided for @healthDebugSeedClearSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deletes only records this generator wrote'**
  String get healthDebugSeedClearSubtitle;

  /// No description provided for @healthDebugSeedClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete every generated record from Health Connect and drop its rows from the store? Real data stays.'**
  String get healthDebugSeedClearConfirm;

  /// No description provided for @healthDebugSeedClearAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get healthDebugSeedClearAction;

  /// No description provided for @healthDebugSeedClearDone.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} record(s)'**
  String healthDebugSeedClearDone(int count);

  /// No description provided for @healthDebugSeedNoGroups.
  ///
  /// In en, this message translates to:
  /// **'Select at least one data group'**
  String get healthDebugSeedNoGroups;

  /// No description provided for @healthDebugSeedNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Health Connect access was declined'**
  String get healthDebugSeedNoPermission;

  /// No description provided for @healthDebugSeedFailed.
  ///
  /// In en, this message translates to:
  /// **'Health Connect refused the run — check the log'**
  String get healthDebugSeedFailed;

  /// No description provided for @healthDebugSeedUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is only available on Android'**
  String get healthDebugSeedUnsupported;

  /// No description provided for @healthDebugSeedImportHint.
  ///
  /// In en, this message translates to:
  /// **'Generated data lands in Health Connect, not in the dashboard. Run Scan sources, then Restart import, to pull it in.'**
  String get healthDebugSeedImportHint;

  /// No description provided for @healthDebugPresetEveryday.
  ///
  /// In en, this message translates to:
  /// **'Everyday'**
  String get healthDebugPresetEveryday;

  /// No description provided for @healthDebugPresetAthlete.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get healthDebugPresetAthlete;

  /// No description provided for @healthDebugPresetClinical.
  ///
  /// In en, this message translates to:
  /// **'Clinical'**
  String get healthDebugPresetClinical;

  /// No description provided for @healthDebugPresetEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get healthDebugPresetEverything;

  /// No description provided for @healthDebugGroupActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity — steps, distance, energy, floors'**
  String get healthDebugGroupActivity;

  /// No description provided for @healthDebugGroupHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart — rate series, resting rate, HRV'**
  String get healthDebugGroupHeart;

  /// No description provided for @healthDebugGroupSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep — one night per day with stages'**
  String get healthDebugGroupSleep;

  /// No description provided for @healthDebugGroupWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts — three sessions a week'**
  String get healthDebugGroupWorkouts;

  /// No description provided for @healthDebugGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Body — weight, body fat, lean mass, height'**
  String get healthDebugGroupBody;

  /// No description provided for @healthDebugGroupVitals.
  ///
  /// In en, this message translates to:
  /// **'Vitals — oxygen, breathing, pressure, glucose'**
  String get healthDebugGroupVitals;

  /// No description provided for @healthDebugGroupHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration — drinks spread over the day'**
  String get healthDebugGroupHydration;

  /// No description provided for @toolNameSqliteViewer.
  ///
  /// In en, this message translates to:
  /// **'SQLite Viewer'**
  String get toolNameSqliteViewer;

  /// No description provided for @toolDescSqliteViewer.
  ///
  /// In en, this message translates to:
  /// **'Inspect SQLite databases: schema, tables and free SQL'**
  String get toolDescSqliteViewer;

  /// No description provided for @sqliteViewerOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a SQLite database'**
  String get sqliteViewerOpenTitle;

  /// No description provided for @sqliteViewerDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop a .db file here or browse for one'**
  String get sqliteViewerDropSubtitle;

  /// No description provided for @sqliteViewerTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'SQLite database'**
  String get sqliteViewerTypeLabel;

  /// No description provided for @sqliteViewerInternalTitle.
  ///
  /// In en, this message translates to:
  /// **'ToolLab databases'**
  String get sqliteViewerInternalTitle;

  /// No description provided for @sqliteViewerInternalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Opened as a read-only copy so the running app is not disturbed'**
  String get sqliteViewerInternalSubtitle;

  /// No description provided for @sqliteViewerNoInternal.
  ///
  /// In en, this message translates to:
  /// **'No ToolLab databases found'**
  String get sqliteViewerNoInternal;

  /// No description provided for @sqliteViewerAppDatabase.
  ///
  /// In en, this message translates to:
  /// **'app database'**
  String get sqliteViewerAppDatabase;

  /// No description provided for @sqliteViewerErrorMissing.
  ///
  /// In en, this message translates to:
  /// **'The file no longer exists.'**
  String get sqliteViewerErrorMissing;

  /// No description provided for @sqliteViewerErrorNotSqlite.
  ///
  /// In en, this message translates to:
  /// **'This file is not a SQLite database.'**
  String get sqliteViewerErrorNotSqlite;

  /// No description provided for @sqliteViewerErrorLocked.
  ///
  /// In en, this message translates to:
  /// **'The database is locked or cannot be read.'**
  String get sqliteViewerErrorLocked;

  /// No description provided for @sqliteViewerErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'The database could not be opened: {detail}'**
  String sqliteViewerErrorUnknown(String detail);

  /// No description provided for @sqliteViewerTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get sqliteViewerTabOverview;

  /// No description provided for @sqliteViewerTabData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get sqliteViewerTabData;

  /// No description provided for @sqliteViewerTabSql.
  ///
  /// In en, this message translates to:
  /// **'SQL'**
  String get sqliteViewerTabSql;

  /// No description provided for @sqliteViewerSectionFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get sqliteViewerSectionFile;

  /// No description provided for @sqliteViewerSectionPragmas.
  ///
  /// In en, this message translates to:
  /// **'Database parameters'**
  String get sqliteViewerSectionPragmas;

  /// No description provided for @sqliteViewerFileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sqliteViewerFileName;

  /// No description provided for @sqliteViewerFileSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sqliteViewerFileSize;

  /// No description provided for @sqliteViewerFilePath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get sqliteViewerFilePath;

  /// No description provided for @sqliteViewerSqliteVersion.
  ///
  /// In en, this message translates to:
  /// **'SQLite version'**
  String get sqliteViewerSqliteVersion;

  /// No description provided for @sqliteViewerPageSize.
  ///
  /// In en, this message translates to:
  /// **'Page size'**
  String get sqliteViewerPageSize;

  /// No description provided for @sqliteViewerPageCount.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get sqliteViewerPageCount;

  /// No description provided for @sqliteViewerFreelistPages.
  ///
  /// In en, this message translates to:
  /// **'Free pages'**
  String get sqliteViewerFreelistPages;

  /// No description provided for @sqliteViewerEncoding.
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get sqliteViewerEncoding;

  /// No description provided for @sqliteViewerJournalMode.
  ///
  /// In en, this message translates to:
  /// **'Journal mode'**
  String get sqliteViewerJournalMode;

  /// No description provided for @sqliteViewerAutoVacuum.
  ///
  /// In en, this message translates to:
  /// **'Auto vacuum'**
  String get sqliteViewerAutoVacuum;

  /// No description provided for @sqliteViewerUserVersion.
  ///
  /// In en, this message translates to:
  /// **'User version'**
  String get sqliteViewerUserVersion;

  /// No description provided for @sqliteViewerApplicationId.
  ///
  /// In en, this message translates to:
  /// **'Application ID'**
  String get sqliteViewerApplicationId;

  /// No description provided for @sqliteViewerObjects.
  ///
  /// In en, this message translates to:
  /// **'Objects'**
  String get sqliteViewerObjects;

  /// No description provided for @sqliteViewerTables.
  ///
  /// In en, this message translates to:
  /// **'Tables'**
  String get sqliteViewerTables;

  /// No description provided for @sqliteViewerViews.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get sqliteViewerViews;

  /// No description provided for @sqliteViewerIndexes.
  ///
  /// In en, this message translates to:
  /// **'Indexes'**
  String get sqliteViewerIndexes;

  /// No description provided for @sqliteViewerTriggers.
  ///
  /// In en, this message translates to:
  /// **'Triggers'**
  String get sqliteViewerTriggers;

  /// No description provided for @sqliteViewerNoObjects.
  ///
  /// In en, this message translates to:
  /// **'This database has no tables or views.'**
  String get sqliteViewerNoObjects;

  /// No description provided for @sqliteViewerSelectObject.
  ///
  /// In en, this message translates to:
  /// **'Select a table or view.'**
  String get sqliteViewerSelectObject;

  /// No description provided for @sqliteViewerIntegrityTitle.
  ///
  /// In en, this message translates to:
  /// **'Integrity'**
  String get sqliteViewerIntegrityTitle;

  /// No description provided for @sqliteViewerRunIntegrityCheck.
  ///
  /// In en, this message translates to:
  /// **'Run integrity check'**
  String get sqliteViewerRunIntegrityCheck;

  /// No description provided for @sqliteViewerIntegrityOk.
  ///
  /// In en, this message translates to:
  /// **'Intact'**
  String get sqliteViewerIntegrityOk;

  /// No description provided for @sqliteViewerIntegrityFailed.
  ///
  /// In en, this message translates to:
  /// **'Problems found'**
  String get sqliteViewerIntegrityFailed;

  /// No description provided for @sqliteViewerIntegrityEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not checked yet'**
  String get sqliteViewerIntegrityEmpty;

  /// No description provided for @sqliteViewerSchema.
  ///
  /// In en, this message translates to:
  /// **'Schema'**
  String get sqliteViewerSchema;

  /// No description provided for @sqliteViewerDdl.
  ///
  /// In en, this message translates to:
  /// **'Definition (DDL)'**
  String get sqliteViewerDdl;

  /// No description provided for @sqliteViewerForeignKeys.
  ///
  /// In en, this message translates to:
  /// **'Foreign keys'**
  String get sqliteViewerForeignKeys;

  /// No description provided for @sqliteViewerPrimaryKey.
  ///
  /// In en, this message translates to:
  /// **'PK'**
  String get sqliteViewerPrimaryKey;

  /// No description provided for @sqliteViewerNotNull.
  ///
  /// In en, this message translates to:
  /// **'NOT NULL'**
  String get sqliteViewerNotNull;

  /// No description provided for @sqliteViewerUnique.
  ///
  /// In en, this message translates to:
  /// **'UNIQUE'**
  String get sqliteViewerUnique;

  /// No description provided for @sqliteViewerDefaultValue.
  ///
  /// In en, this message translates to:
  /// **'default {value}'**
  String sqliteViewerDefaultValue(String value);

  /// No description provided for @sqliteViewerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Filter rows…'**
  String get sqliteViewerSearchHint;

  /// No description provided for @sqliteViewerRowRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} of {total}'**
  String sqliteViewerRowRange(String start, String end, String total);

  /// No description provided for @sqliteViewerPreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get sqliteViewerPreviousPage;

  /// No description provided for @sqliteViewerNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get sqliteViewerNextPage;

  /// No description provided for @sqliteViewerNoRows.
  ///
  /// In en, this message translates to:
  /// **'No rows'**
  String get sqliteViewerNoRows;

  /// No description provided for @sqliteViewerAddRow.
  ///
  /// In en, this message translates to:
  /// **'Insert row'**
  String get sqliteViewerAddRow;

  /// No description provided for @sqliteViewerDeleteRow.
  ///
  /// In en, this message translates to:
  /// **'Delete row'**
  String get sqliteViewerDeleteRow;

  /// No description provided for @sqliteViewerDeleteRowConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this row? This cannot be undone.'**
  String get sqliteViewerDeleteRowConfirm;

  /// No description provided for @sqliteViewerWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'The change could not be written.'**
  String get sqliteViewerWriteFailed;

  /// No description provided for @sqliteViewerNull.
  ///
  /// In en, this message translates to:
  /// **'NULL'**
  String get sqliteViewerNull;

  /// No description provided for @sqliteViewerSetNull.
  ///
  /// In en, this message translates to:
  /// **'Set NULL'**
  String get sqliteViewerSetNull;

  /// No description provided for @sqliteViewerEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'Empty value'**
  String get sqliteViewerEmptyValue;

  /// No description provided for @sqliteViewerShowImage.
  ///
  /// In en, this message translates to:
  /// **'Open image'**
  String get sqliteViewerShowImage;

  /// No description provided for @sqliteViewerEditModeOn.
  ///
  /// In en, this message translates to:
  /// **'Edit mode on'**
  String get sqliteViewerEditModeOn;

  /// No description provided for @sqliteViewerEditModeOff.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get sqliteViewerEditModeOff;

  /// No description provided for @sqliteViewerEditModeBanner.
  ///
  /// In en, this message translates to:
  /// **'Edit mode: changes are written immediately and cannot be undone.'**
  String get sqliteViewerEditModeBanner;

  /// No description provided for @sqliteViewerReadOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Read-only. Enable edit mode to change data.'**
  String get sqliteViewerReadOnlyNotice;

  /// No description provided for @sqliteViewerSnapshotNotice.
  ///
  /// In en, this message translates to:
  /// **'Working on a copy — changes do not reach the original file.'**
  String get sqliteViewerSnapshotNotice;

  /// No description provided for @sqliteViewerInternalNotice.
  ///
  /// In en, this message translates to:
  /// **'A ToolLab database, opened read-only as a copy.'**
  String get sqliteViewerInternalNotice;

  /// No description provided for @sqliteViewerEnableEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable edit mode?'**
  String get sqliteViewerEnableEditTitle;

  /// No description provided for @sqliteViewerEnableEditMessage.
  ///
  /// In en, this message translates to:
  /// **'Writes go straight into the database file and cannot be undone.'**
  String get sqliteViewerEnableEditMessage;

  /// No description provided for @sqliteViewerEnableEditMessageCopy.
  ///
  /// In en, this message translates to:
  /// **'Writes go into the working copy, not the original file. Save a copy afterwards to keep the changes.'**
  String get sqliteViewerEnableEditMessageCopy;

  /// No description provided for @sqliteViewerEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get sqliteViewerEnable;

  /// No description provided for @sqliteViewerEditNotPossible.
  ///
  /// In en, this message translates to:
  /// **'This database cannot be opened for writing.'**
  String get sqliteViewerEditNotPossible;

  /// No description provided for @sqliteViewerEditNotAllowedInternal.
  ///
  /// In en, this message translates to:
  /// **'ToolLab\'s own databases stay read-only here.'**
  String get sqliteViewerEditNotAllowedInternal;

  /// No description provided for @sqliteViewerSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save modified copy'**
  String get sqliteViewerSaveCopy;

  /// No description provided for @sqliteViewerSaveCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'The working copy is no longer available.'**
  String get sqliteViewerSaveCopyFailed;

  /// No description provided for @sqliteViewerSqlHint.
  ///
  /// In en, this message translates to:
  /// **'SELECT * FROM ...'**
  String get sqliteViewerSqlHint;

  /// No description provided for @sqliteViewerSqlIdle.
  ///
  /// In en, this message translates to:
  /// **'Run a statement to see its result.'**
  String get sqliteViewerSqlIdle;

  /// No description provided for @sqliteViewerRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get sqliteViewerRun;

  /// No description provided for @sqliteViewerQueryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a statement first.'**
  String get sqliteViewerQueryEmpty;

  /// No description provided for @sqliteViewerReadOnlyRefusal.
  ///
  /// In en, this message translates to:
  /// **'Read-only: only SELECT, EXPLAIN and reading PRAGMA statements run.'**
  String get sqliteViewerReadOnlyRefusal;

  /// No description provided for @sqliteViewerConfirmWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Run this statement?'**
  String get sqliteViewerConfirmWriteTitle;

  /// No description provided for @sqliteViewerConfirmWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'It modifies the database and cannot be undone.'**
  String get sqliteViewerConfirmWriteMessage;

  /// No description provided for @sqliteViewerRowsReturned.
  ///
  /// In en, this message translates to:
  /// **'{count} rows in {ms} ms'**
  String sqliteViewerRowsReturned(String count, String ms);

  /// No description provided for @sqliteViewerRowsAffected.
  ///
  /// In en, this message translates to:
  /// **'{count} rows affected in {ms} ms'**
  String sqliteViewerRowsAffected(String count, String ms);

  /// No description provided for @sqliteViewerStatementDone.
  ///
  /// In en, this message translates to:
  /// **'Statement executed in {ms} ms'**
  String sqliteViewerStatementDone(String ms);

  /// No description provided for @sqliteViewerTruncated.
  ///
  /// In en, this message translates to:
  /// **'Only the first {count} rows are shown.'**
  String sqliteViewerTruncated(String count);

  /// No description provided for @sqliteViewerSqlError.
  ///
  /// In en, this message translates to:
  /// **'SQL error'**
  String get sqliteViewerSqlError;

  /// No description provided for @toolNameRenphoScale.
  ///
  /// In en, this message translates to:
  /// **'Renpho Scale'**
  String get toolNameRenphoScale;

  /// No description provided for @toolDescRenphoScale.
  ///
  /// In en, this message translates to:
  /// **'Local MorphoScan Nova body-composition scans, stored on this device'**
  String get toolDescRenphoScale;

  /// No description provided for @renphoStartScan.
  ///
  /// In en, this message translates to:
  /// **'Scan for the scale'**
  String get renphoStartScan;

  /// No description provided for @renphoStopScan.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get renphoStopScan;

  /// No description provided for @renphoGuestScan.
  ///
  /// In en, this message translates to:
  /// **'Guest scan'**
  String get renphoGuestScan;

  /// No description provided for @renphoGuestBadge.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get renphoGuestBadge;

  /// No description provided for @renphoGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest scan'**
  String get renphoGuestTitle;

  /// No description provided for @renphoGuestHint.
  ///
  /// In en, this message translates to:
  /// **'The scale is asked to measure as \"Guest\". Nothing from this scan is saved — no history, no Health Connect, no sync.'**
  String get renphoGuestHint;

  /// No description provided for @renphoGuestAge.
  ///
  /// In en, this message translates to:
  /// **'Age (years)'**
  String get renphoGuestAge;

  /// No description provided for @renphoGuestStart.
  ///
  /// In en, this message translates to:
  /// **'Start scan'**
  String get renphoGuestStart;

  /// No description provided for @renphoGuestResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest result'**
  String get renphoGuestResultTitle;

  /// No description provided for @renphoGuestNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This reading exists only on this screen. Export it as JSON to keep it — leaving the page discards it.'**
  String get renphoGuestNotSaved;

  /// No description provided for @renphoGuestMeasuredAt.
  ///
  /// In en, this message translates to:
  /// **'Measured at'**
  String get renphoGuestMeasuredAt;

  /// No description provided for @renphoGuestExport.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get renphoGuestExport;

  /// No description provided for @renphoStatusIdle.
  ///
  /// In en, this message translates to:
  /// **'Step on the scale to wake it, then start the scan.'**
  String get renphoStatusIdle;

  /// No description provided for @renphoStatusDiscovering.
  ///
  /// In en, this message translates to:
  /// **'Looking for the scale...'**
  String get renphoStatusDiscovering;

  /// No description provided for @renphoStatusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get renphoStatusConnecting;

  /// No description provided for @renphoStatusPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing the measurement...'**
  String get renphoStatusPreparing;

  /// No description provided for @renphoStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Stand barefoot on the scale, then hold both handles until the result appears.'**
  String get renphoStatusReady;

  /// No description provided for @renphoStatusSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving the measurement...'**
  String get renphoStatusSaving;

  /// No description provided for @renphoStatusRetrying.
  ///
  /// In en, this message translates to:
  /// **'The scale did not answer. Retrying setup...'**
  String get renphoStatusRetrying;

  /// No description provided for @renphoErrorBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is unavailable or permission was refused.'**
  String get renphoErrorBluetooth;

  /// No description provided for @renphoErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'No scale found. Step on it to wake it, then scan again.'**
  String get renphoErrorNotFound;

  /// No description provided for @renphoErrorScan.
  ///
  /// In en, this message translates to:
  /// **'The Bluetooth scan failed.'**
  String get renphoErrorScan;

  /// No description provided for @renphoErrorConnect.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the scale. Step on it to wake it, then try again.'**
  String get renphoErrorConnect;

  /// No description provided for @renphoErrorSetup.
  ///
  /// In en, this message translates to:
  /// **'The scale stopped responding during setup. Step on it to wake it, then scan again.'**
  String get renphoErrorSetup;

  /// No description provided for @renphoErrorSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save the measurement.'**
  String get renphoErrorSave;

  /// No description provided for @renphoErrorSessionLost.
  ///
  /// In en, this message translates to:
  /// **'The connection to the scale ended before the measurement finished.'**
  String get renphoErrorSessionLost;

  /// No description provided for @renphoPhaseComplete.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get renphoPhaseComplete;

  /// No description provided for @renphoStatusComplete.
  ///
  /// In en, this message translates to:
  /// **'Measurement complete and saved.'**
  String get renphoStatusComplete;

  /// No description provided for @renphoStepWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get renphoStepWeight;

  /// No description provided for @renphoStepImpedance.
  ///
  /// In en, this message translates to:
  /// **'Handles'**
  String get renphoStepImpedance;

  /// No description provided for @renphoStepResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get renphoStepResult;

  /// No description provided for @renphoStepHintWeight.
  ///
  /// In en, this message translates to:
  /// **'Stand barefoot on the scale and keep still.'**
  String get renphoStepHintWeight;

  /// No description provided for @renphoStepHintImpedance.
  ///
  /// In en, this message translates to:
  /// **'Grab both handles, arms straight, and hold still.'**
  String get renphoStepHintImpedance;

  /// No description provided for @renphoStepHintComputing.
  ///
  /// In en, this message translates to:
  /// **'Calculating the body composition...'**
  String get renphoStepHintComputing;

  /// No description provided for @renphoImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import old data'**
  String get renphoImportTitle;

  /// No description provided for @renphoImportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read a Renpho JSON export into the local history'**
  String get renphoImportSubtitle;

  /// No description provided for @renphoImportNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to import from that file.'**
  String get renphoImportNothing;

  /// No description provided for @renphoImportDone.
  ///
  /// In en, this message translates to:
  /// **'Imported {added}, skipped {duplicates} already present and {skipped} unusable.'**
  String renphoImportDone(int added, int duplicates, int skipped);

  /// No description provided for @renphoSourceImported.
  ///
  /// In en, this message translates to:
  /// **'Imported from an export'**
  String get renphoSourceImported;

  /// No description provided for @renphoPhaseIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get renphoPhaseIdle;

  /// No description provided for @renphoPhaseDiscovering.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get renphoPhaseDiscovering;

  /// No description provided for @renphoPhaseConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get renphoPhaseConnecting;

  /// No description provided for @renphoPhasePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get renphoPhasePreparing;

  /// No description provided for @renphoPhaseReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get renphoPhaseReady;

  /// No description provided for @renphoPhaseSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get renphoPhaseSaving;

  /// No description provided for @renphoImportedStored.
  ///
  /// In en, this message translates to:
  /// **'Also imported {count} earlier measurement(s) from the scale memory'**
  String renphoImportedStored(int count);

  /// No description provided for @renphoSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get renphoSyncNow;

  /// No description provided for @renphoSectionLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest measurement'**
  String get renphoSectionLatest;

  /// No description provided for @renphoSectionHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get renphoSectionHistory;

  /// No description provided for @renphoDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get renphoDevicesTitle;

  /// No description provided for @renphoAutoConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect automatically'**
  String get renphoAutoConnect;

  /// No description provided for @renphoAutoConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to the known scale as soon as it is found'**
  String get renphoAutoConnectSubtitle;

  /// No description provided for @renphoNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No scale found yet. Step on it to wake it.'**
  String get renphoNoDevices;

  /// No description provided for @renphoConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get renphoConnect;

  /// No description provided for @renphoConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get renphoConnected;

  /// No description provided for @renphoForgetDevice.
  ///
  /// In en, this message translates to:
  /// **'Forget this scale'**
  String get renphoForgetDevice;

  /// No description provided for @renphoNoRememberedDevice.
  ///
  /// In en, this message translates to:
  /// **'No scale paired yet'**
  String get renphoNoRememberedDevice;

  /// No description provided for @renphoProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Measurement profile'**
  String get renphoProfileTitle;

  /// No description provided for @renphoProfileFirstRunHint.
  ///
  /// In en, this message translates to:
  /// **'Sex, height and birth date drive every calculated value. Enter them before the first scan.'**
  String get renphoProfileFirstRunHint;

  /// No description provided for @renphoProfileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get renphoProfileName;

  /// No description provided for @renphoProfileNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Sent to the scale to select the user slot'**
  String get renphoProfileNameHelper;

  /// No description provided for @renphoProfileSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get renphoProfileSex;

  /// No description provided for @renphoProfileHeight.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get renphoProfileHeight;

  /// No description provided for @renphoProfileHeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a height between 80 and 250 cm'**
  String get renphoProfileHeightInvalid;

  /// No description provided for @renphoProfileBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get renphoProfileBirthDate;

  /// No description provided for @renphoSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get renphoSexMale;

  /// No description provided for @renphoSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get renphoSexFemale;

  /// No description provided for @renphoSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scale settings'**
  String get renphoSettingsTitle;

  /// No description provided for @renphoSyncToHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Write to Health Connect'**
  String get renphoSyncToHealthConnect;

  /// No description provided for @renphoSyncToHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weight, body fat, lean mass, bone mass, body water and BMR'**
  String get renphoSyncToHealthConnectSubtitle;

  /// No description provided for @renphoBackendSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Backend sync follows the global sync switch in the app settings.'**
  String get renphoBackendSyncHint;

  /// No description provided for @renphoPublishNow.
  ///
  /// In en, this message translates to:
  /// **'Publish now'**
  String get renphoPublishNow;

  /// No description provided for @renphoPublishNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write every unpublished measurement to Health Connect'**
  String get renphoPublishNowSubtitle;

  /// No description provided for @renphoRemoveFromHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Remove from Health Connect'**
  String get renphoRemoveFromHealthConnect;

  /// No description provided for @renphoRemoveFromHealthConnectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete every scale record this app wrote'**
  String get renphoRemoveFromHealthConnectSubtitle;

  /// No description provided for @renphoRemoveFromHealthConnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete every body-composition record this app wrote to Health Connect? The local history is kept and can be published again.'**
  String get renphoRemoveFromHealthConnectConfirm;

  /// No description provided for @renphoRemoveFromHealthConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the Health Connect records'**
  String get renphoRemoveFromHealthConnectFailed;

  /// No description provided for @renphoRemoveFromHealthConnectDone.
  ///
  /// In en, this message translates to:
  /// **'Removed the records; {count} measurement(s) can be published again'**
  String renphoRemoveFromHealthConnectDone(int count);

  /// No description provided for @renphoPublishNothing.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is already up to date'**
  String get renphoPublishNothing;

  /// No description provided for @renphoPublishUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is only available on Android'**
  String get renphoPublishUnsupported;

  /// No description provided for @renphoPublishDisabled.
  ///
  /// In en, this message translates to:
  /// **'Writing to Health Connect is switched off'**
  String get renphoPublishDisabled;

  /// No description provided for @renphoPublishNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Health Connect write permission was not granted'**
  String get renphoPublishNoPermission;

  /// No description provided for @renphoPublishThrottled.
  ///
  /// In en, this message translates to:
  /// **'Already published a moment ago'**
  String get renphoPublishThrottled;

  /// No description provided for @renphoPublishFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} measurement(s) could not be published'**
  String renphoPublishFailed(int count);

  /// No description provided for @renphoPublishDone.
  ///
  /// In en, this message translates to:
  /// **'Published {count} measurement(s) to Health Connect'**
  String renphoPublishDone(int count);

  /// No description provided for @renphoMetricWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get renphoMetricWeight;

  /// No description provided for @renphoMetricBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get renphoMetricBodyFat;

  /// No description provided for @renphoMetricMuscle.
  ///
  /// In en, this message translates to:
  /// **'Muscle'**
  String get renphoMetricMuscle;

  /// No description provided for @renphoMetricBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI'**
  String get renphoMetricBmi;

  /// No description provided for @renphoMetricBmiOnScale.
  ///
  /// In en, this message translates to:
  /// **'BMI reported by the scale'**
  String get renphoMetricBmiOnScale;

  /// No description provided for @renphoMetricFatMass.
  ///
  /// In en, this message translates to:
  /// **'Fat mass'**
  String get renphoMetricFatMass;

  /// No description provided for @renphoMetricFatFreeMass.
  ///
  /// In en, this message translates to:
  /// **'Fat-free mass'**
  String get renphoMetricFatFreeMass;

  /// No description provided for @renphoMetricBodyWater.
  ///
  /// In en, this message translates to:
  /// **'Body water'**
  String get renphoMetricBodyWater;

  /// No description provided for @renphoMetricVisceralFat.
  ///
  /// In en, this message translates to:
  /// **'Visceral score'**
  String get renphoMetricVisceralFat;

  /// No description provided for @renphoMetricSkeletalMuscleMass.
  ///
  /// In en, this message translates to:
  /// **'Skeletal muscle mass'**
  String get renphoMetricSkeletalMuscleMass;

  /// No description provided for @renphoMetricProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get renphoMetricProtein;

  /// No description provided for @renphoMetricLeanSoftTissue.
  ///
  /// In en, this message translates to:
  /// **'Lean soft tissue'**
  String get renphoMetricLeanSoftTissue;

  /// No description provided for @renphoMetricSubcutaneousFat.
  ///
  /// In en, this message translates to:
  /// **'Subcutaneous fat'**
  String get renphoMetricSubcutaneousFat;

  /// No description provided for @renphoMetricBoneMass.
  ///
  /// In en, this message translates to:
  /// **'Bone mass'**
  String get renphoMetricBoneMass;

  /// No description provided for @renphoMetricBmr.
  ///
  /// In en, this message translates to:
  /// **'Basal metabolic rate'**
  String get renphoMetricBmr;

  /// No description provided for @renphoMetricBodyScore.
  ///
  /// In en, this message translates to:
  /// **'Body score'**
  String get renphoMetricBodyScore;

  /// No description provided for @renphoMetricBodyType.
  ///
  /// In en, this message translates to:
  /// **'Body type'**
  String get renphoMetricBodyType;

  /// No description provided for @renphoMetricObesityDegree.
  ///
  /// In en, this message translates to:
  /// **'Obesity degree'**
  String get renphoMetricObesityDegree;

  /// No description provided for @renphoMetricWeightControl.
  ///
  /// In en, this message translates to:
  /// **'Weight control'**
  String get renphoMetricWeightControl;

  /// No description provided for @renphoMetricTargetWeight.
  ///
  /// In en, this message translates to:
  /// **'Target weight'**
  String get renphoMetricTargetWeight;

  /// No description provided for @renphoMetricSmi.
  ///
  /// In en, this message translates to:
  /// **'Skeletal muscle index'**
  String get renphoMetricSmi;

  /// No description provided for @renphoTrendWeightBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Weight and body fat, last 7 days'**
  String get renphoTrendWeightBodyFat;

  /// No description provided for @renphoTrendMuscleWater.
  ///
  /// In en, this message translates to:
  /// **'Muscle and body water, last 7 days'**
  String get renphoTrendMuscleWater;

  /// No description provided for @renphoHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet. Everything you scan stays on this device.'**
  String get renphoHistoryEmpty;

  /// No description provided for @renphoDeleteMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Delete measurement'**
  String get renphoDeleteMeasurement;

  /// No description provided for @renphoDeleteMeasurementConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this measurement? It is removed from the backend and from Health Connect on the next sync.'**
  String get renphoDeleteMeasurementConfirm;

  /// No description provided for @renphoSectionReported.
  ///
  /// In en, this message translates to:
  /// **'Reported by the scale'**
  String get renphoSectionReported;

  /// No description provided for @renphoSectionReportedHint.
  ///
  /// In en, this message translates to:
  /// **'These five values plus the ten segment impedances are the whole measurement. The visceral figure is a device score, not a fat mass.'**
  String get renphoSectionReportedHint;

  /// No description provided for @renphoSectionExact.
  ///
  /// In en, this message translates to:
  /// **'Exact calculations'**
  String get renphoSectionExact;

  /// No description provided for @renphoSectionModel.
  ///
  /// In en, this message translates to:
  /// **'Renpho model'**
  String get renphoSectionModel;

  /// No description provided for @renphoModelUncalibrated.
  ///
  /// In en, this message translates to:
  /// **'These coefficients were fitted against one profile (male, 173 cm). For a different body they are indicative, not measured.'**
  String get renphoModelUncalibrated;

  /// No description provided for @renphoSectionSegments.
  ///
  /// In en, this message translates to:
  /// **'Segment composition'**
  String get renphoSectionSegments;

  /// No description provided for @renphoSectionImpedance.
  ///
  /// In en, this message translates to:
  /// **'Impedance'**
  String get renphoSectionImpedance;

  /// No description provided for @renphoSectionEnergy.
  ///
  /// In en, this message translates to:
  /// **'Resting energy estimates'**
  String get renphoSectionEnergy;

  /// No description provided for @renphoEnergyHint.
  ///
  /// In en, this message translates to:
  /// **'Resting-energy estimates, not measured metabolism.'**
  String get renphoEnergyHint;

  /// No description provided for @renphoSectionPublished.
  ///
  /// In en, this message translates to:
  /// **'Independent published equations'**
  String get renphoSectionPublished;

  /// No description provided for @renphoPublishedHint.
  ///
  /// In en, this message translates to:
  /// **'Peer-reviewed equations, as a cross-check. They are specified for 50 kHz resistance, which this scale does not measure; the 50 kHz column reconstructs {ohms} ohm along the Cole dispersion and is the weakest assumption here.'**
  String renphoPublishedHint(String ohms);

  /// No description provided for @renphoSectionRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get renphoSectionRecord;

  /// No description provided for @renphoWholeBody20.
  ///
  /// In en, this message translates to:
  /// **'Whole body at 20 kHz'**
  String get renphoWholeBody20;

  /// No description provided for @renphoWholeBody100.
  ///
  /// In en, this message translates to:
  /// **'Whole body at 100 kHz'**
  String get renphoWholeBody100;

  /// No description provided for @renphoImpedanceRatio.
  ///
  /// In en, this message translates to:
  /// **'100/20 kHz ratio'**
  String get renphoImpedanceRatio;

  /// No description provided for @renphoArmDifference.
  ///
  /// In en, this message translates to:
  /// **'Left/right arm difference'**
  String get renphoArmDifference;

  /// No description provided for @renphoLegDifference.
  ///
  /// In en, this message translates to:
  /// **'Left/right leg difference'**
  String get renphoLegDifference;

  /// No description provided for @renphoImpedanceHint.
  ///
  /// In en, this message translates to:
  /// **'The whole-body value is an arm + torso + leg path approximation. The 100/20 kHz ratio is an extracellular-water and cell-integrity proxy.'**
  String get renphoImpedanceHint;

  /// No description provided for @renphoEquation.
  ///
  /// In en, this message translates to:
  /// **'Equation'**
  String get renphoEquation;

  /// No description provided for @renphoAgeAtScan.
  ///
  /// In en, this message translates to:
  /// **'Age at measurement'**
  String get renphoAgeAtScan;

  /// No description provided for @renphoSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get renphoSource;

  /// No description provided for @renphoSourceStored.
  ///
  /// In en, this message translates to:
  /// **'From the scale memory'**
  String get renphoSourceStored;

  /// No description provided for @renphoSourceLive.
  ///
  /// In en, this message translates to:
  /// **'Live scan'**
  String get renphoSourceLive;

  /// No description provided for @renphoRawPacket.
  ///
  /// In en, this message translates to:
  /// **'Raw packet'**
  String get renphoRawPacket;

  /// No description provided for @renphoCopyPacket.
  ///
  /// In en, this message translates to:
  /// **'Copy packet'**
  String get renphoCopyPacket;

  /// No description provided for @renphoPacketCopied.
  ///
  /// In en, this message translates to:
  /// **'Packet copied'**
  String get renphoPacketCopied;

  /// No description provided for @renphoSegment.
  ///
  /// In en, this message translates to:
  /// **'Segment'**
  String get renphoSegment;

  /// No description provided for @renphoSegmentMuscle.
  ///
  /// In en, this message translates to:
  /// **'Muscle'**
  String get renphoSegmentMuscle;

  /// No description provided for @renphoSegmentOfStandard.
  ///
  /// In en, this message translates to:
  /// **'Of standard'**
  String get renphoSegmentOfStandard;

  /// No description provided for @renphoSegmentFat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get renphoSegmentFat;

  /// No description provided for @renphoSegmentLeftArm.
  ///
  /// In en, this message translates to:
  /// **'Left arm'**
  String get renphoSegmentLeftArm;

  /// No description provided for @renphoSegmentRightArm.
  ///
  /// In en, this message translates to:
  /// **'Right arm'**
  String get renphoSegmentRightArm;

  /// No description provided for @renphoSegmentLeftLeg.
  ///
  /// In en, this message translates to:
  /// **'Left leg'**
  String get renphoSegmentLeftLeg;

  /// No description provided for @renphoSegmentRightLeg.
  ///
  /// In en, this message translates to:
  /// **'Right leg'**
  String get renphoSegmentRightLeg;

  /// No description provided for @renphoSegmentTrunk.
  ///
  /// In en, this message translates to:
  /// **'Trunk'**
  String get renphoSegmentTrunk;

  /// No description provided for @renphoSegmentMuscleOfStandard.
  ///
  /// In en, this message translates to:
  /// **'Muscle of standard'**
  String get renphoSegmentMuscleOfStandard;

  /// No description provided for @renphoSegmentFatOfStandard.
  ///
  /// In en, this message translates to:
  /// **'Fat of standard'**
  String get renphoSegmentFatOfStandard;

  /// No description provided for @renphoSegmentMapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a body part or its label for the full breakdown of that segment.'**
  String get renphoSegmentMapHint;

  /// No description provided for @renphoSegmentTable.
  ///
  /// In en, this message translates to:
  /// **'All segments as a table'**
  String get renphoSegmentTable;

  /// No description provided for @renphoReportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create PDF report'**
  String get renphoReportTooltip;

  /// No description provided for @renphoReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Body composition report'**
  String get renphoReportTitle;

  /// No description provided for @renphoReportGenerated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get renphoReportGenerated;

  /// No description provided for @renphoReportMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured'**
  String get renphoReportMeasured;

  /// No description provided for @renphoReportYears.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get renphoReportYears;

  /// No description provided for @renphoReportAssessment.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get renphoReportAssessment;

  /// No description provided for @renphoReportMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get renphoReportMetric;

  /// No description provided for @renphoReportValue.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get renphoReportValue;

  /// No description provided for @renphoReportReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get renphoReportReference;

  /// No description provided for @renphoReportRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get renphoReportRating;

  /// No description provided for @renphoReportTrends.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get renphoReportTrends;

  /// No description provided for @renphoReportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Bioimpedance estimates from a consumer scale, not a clinical measurement. The reference ranges follow population data (WHO for BMI, ACE for body fat, EWGSOP2 for the muscle index) and do not replace a medical diagnosis.'**
  String get renphoReportDisclaimer;

  /// No description provided for @renphoReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the report'**
  String get renphoReportFailed;

  /// No description provided for @renphoReportNoMeasurement.
  ///
  /// In en, this message translates to:
  /// **'No measurement to report yet'**
  String get renphoReportNoMeasurement;

  /// No description provided for @renphoAssessmentSegmentMuscle.
  ///
  /// In en, this message translates to:
  /// **'Weakest segment vs standard'**
  String get renphoAssessmentSegmentMuscle;

  /// No description provided for @renphoAssessmentSymmetry.
  ///
  /// In en, this message translates to:
  /// **'Left/right difference'**
  String get renphoAssessmentSymmetry;

  /// No description provided for @renphoRatingLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get renphoRatingLow;

  /// No description provided for @renphoRatingOptimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get renphoRatingOptimal;

  /// No description provided for @renphoRatingElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get renphoRatingElevated;

  /// No description provided for @renphoRatingHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get renphoRatingHigh;

  /// No description provided for @renphoAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Independent analysis'**
  String get renphoAnalysisTitle;

  /// No description provided for @renphoAnalysisAction.
  ///
  /// In en, this message translates to:
  /// **'Recalculate from raw impedance'**
  String get renphoAnalysisAction;

  /// No description provided for @renphoAnalysisActionHint.
  ///
  /// In en, this message translates to:
  /// **'Rebuild this measurement from the ten raw segment impedances with published equations, then compare it against what the scale reported.'**
  String get renphoAnalysisActionHint;

  /// No description provided for @renphoAnalysisUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This measurement carries no segment impedance, so there is nothing to recalculate.'**
  String get renphoAnalysisUnavailable;

  /// No description provided for @renphoAnalysisOverall.
  ///
  /// In en, this message translates to:
  /// **'Overall health status'**
  String get renphoAnalysisOverall;

  /// No description provided for @renphoAnalysisScore.
  ///
  /// In en, this message translates to:
  /// **'Composite score'**
  String get renphoAnalysisScore;

  /// No description provided for @renphoAnalysisScoreHint.
  ///
  /// In en, this message translates to:
  /// **'Not a published index: a roll-up of how many values below sit inside their reference range, weighted by how far outside the rest are.'**
  String get renphoAnalysisScoreHint;

  /// No description provided for @renphoAnalysisSummary.
  ///
  /// In en, this message translates to:
  /// **'{inRange} of {total} values are inside their reference range.'**
  String renphoAnalysisSummary(int inRange, int total);

  /// No description provided for @renphoAnalysisFindings.
  ///
  /// In en, this message translates to:
  /// **'Values against reference ranges'**
  String get renphoAnalysisFindings;

  /// No description provided for @renphoAnalysisWholeBody.
  ///
  /// In en, this message translates to:
  /// **'Whole body, recalculated'**
  String get renphoAnalysisWholeBody;

  /// No description provided for @renphoAnalysisSegments.
  ///
  /// In en, this message translates to:
  /// **'Arms, legs and trunk, recalculated'**
  String get renphoAnalysisSegments;

  /// No description provided for @renphoAnalysisSegmentsHint.
  ///
  /// In en, this message translates to:
  /// **'Absolute mass comes from the whole-body equation; the split between segments follows the volume-conductor model, in which a segment\'s conducting volume goes with its path length squared over its impedance.'**
  String get renphoAnalysisSegmentsHint;

  /// No description provided for @renphoAnalysisComparison.
  ///
  /// In en, this message translates to:
  /// **'Where the scale differs'**
  String get renphoAnalysisComparison;

  /// No description provided for @renphoAnalysisComparisonHint.
  ///
  /// In en, this message translates to:
  /// **'The scale reports skeletal muscle where this analysis reports lean tissue, so a positive difference there is expected. Fat and water differences are a genuine disagreement between two models of the same body.'**
  String get renphoAnalysisComparisonHint;

  /// No description provided for @renphoAnalysisFrequency.
  ///
  /// In en, this message translates to:
  /// **'50 kHz reconstruction'**
  String get renphoAnalysisFrequency;

  /// No description provided for @renphoAnalysisFrequencyHint.
  ///
  /// In en, this message translates to:
  /// **'Validated bioimpedance equations are specified for 50 kHz resistance, which this scale never measures. Between 20 and 100 kHz the magnitude falls along the Cole dispersion, close to linear in log frequency, so the value used is interpolated there.'**
  String get renphoAnalysisFrequencyHint;

  /// No description provided for @renphoAnalysisZ50Cole.
  ///
  /// In en, this message translates to:
  /// **'Cole reconstruction (used)'**
  String get renphoAnalysisZ50Cole;

  /// No description provided for @renphoAnalysisZ50Linear.
  ///
  /// In en, this message translates to:
  /// **'Linear in frequency'**
  String get renphoAnalysisZ50Linear;

  /// No description provided for @renphoAnalysisMethod.
  ///
  /// In en, this message translates to:
  /// **'Method and sources'**
  String get renphoAnalysisMethod;

  /// No description provided for @renphoAnalysisMethodText.
  ///
  /// In en, this message translates to:
  /// **'Every figure here comes from a published, profile-independent equation applied to the reconstructed 50 kHz impedance. Two limits carry through all of them: the scale reports magnitude and no reactance, so there is no phase angle and no true extracellular/intracellular split, and magnitude runs a few percent above resistance, which biases lean estimates slightly low.'**
  String get renphoAnalysisMethodText;

  /// No description provided for @renphoAnalysisScaleColumn.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get renphoAnalysisScaleColumn;

  /// No description provided for @renphoAnalysisOwnColumn.
  ///
  /// In en, this message translates to:
  /// **'Recalculated'**
  String get renphoAnalysisOwnColumn;

  /// No description provided for @renphoAnalysisDeltaColumn.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get renphoAnalysisDeltaColumn;

  /// No description provided for @renphoAnalysisSegmentLean.
  ///
  /// In en, this message translates to:
  /// **'Lean mass'**
  String get renphoAnalysisSegmentLean;

  /// No description provided for @renphoAnalysisSegmentFat.
  ///
  /// In en, this message translates to:
  /// **'Fat mass'**
  String get renphoAnalysisSegmentFat;

  /// No description provided for @renphoAnalysisSegmentLength.
  ///
  /// In en, this message translates to:
  /// **'Path length'**
  String get renphoAnalysisSegmentLength;

  /// No description provided for @renphoAnalysisZ50.
  ///
  /// In en, this message translates to:
  /// **'Z at 50 kHz'**
  String get renphoAnalysisZ50;

  /// No description provided for @renphoAnalysisRatio.
  ///
  /// In en, this message translates to:
  /// **'100/20 kHz'**
  String get renphoAnalysisRatio;

  /// No description provided for @renphoAnalysisVsScaleMuscle.
  ///
  /// In en, this message translates to:
  /// **'vs. scale muscle'**
  String get renphoAnalysisVsScaleMuscle;

  /// No description provided for @renphoMetricTotalBodyWater.
  ///
  /// In en, this message translates to:
  /// **'Total body water'**
  String get renphoMetricTotalBodyWater;

  /// No description provided for @renphoMetricAppendicularLeanMass.
  ///
  /// In en, this message translates to:
  /// **'Appendicular lean mass'**
  String get renphoMetricAppendicularLeanMass;

  /// No description provided for @renphoMetricVisceralArea.
  ///
  /// In en, this message translates to:
  /// **'Visceral fat area (estimated)'**
  String get renphoMetricVisceralArea;

  /// No description provided for @renphoMetricVisceralRatingOwn.
  ///
  /// In en, this message translates to:
  /// **'Visceral rating (own estimate, 1–30)'**
  String get renphoMetricVisceralRatingOwn;

  /// No description provided for @renphoAnalysisVisceralHint.
  ///
  /// In en, this message translates to:
  /// **'No consumer scale measures visceral fat: the current crosses the trunk as one conductor and cannot tell fat around the organs from fat under the skin. This estimate is an anthropometric regression on age, BMI and trunk fat mass, where only trunk fat carries any impedance signal, and its 1–30 index is not the scale\'s own 1–59 rating. Read the trend, not the number, and never as a diagnosis. 100 cm² is the threshold the cardiometabolic literature is written around.'**
  String get renphoAnalysisVisceralHint;

  /// No description provided for @renphoAnalysisFluidModel.
  ///
  /// In en, this message translates to:
  /// **'Dual-frequency fluid model (20/100 kHz)'**
  String get renphoAnalysisFluidModel;

  /// No description provided for @renphoAnalysisFluidModelHint.
  ///
  /// In en, this message translates to:
  /// **'Read straight from both measured frequencies: the 20/100 kHz pair fixes a Cole dispersion, its endpoints R₀ and R∞ feed the Hanai mixture model, and fat-free mass follows from the 73.2 % hydration of lean tissue instead of a population regression. The characteristic frequency and dispersion exponent are assumed, not measured — R₀ and extracellular water barely move with them, intracellular water does. The extracellular ratio is shown but not rated: |Z| standing in for resistance biases its level a few points high, so its trend carries more than its value.'**
  String get renphoAnalysisFluidModelHint;

  /// No description provided for @renphoAnalysisDualFrequency.
  ///
  /// In en, this message translates to:
  /// **'20/100 kHz direct'**
  String get renphoAnalysisDualFrequency;

  /// No description provided for @renphoAnalysisSingleFrequency.
  ///
  /// In en, this message translates to:
  /// **'50 kHz reconstructed'**
  String get renphoAnalysisSingleFrequency;

  /// No description provided for @renphoMetricExtracellularWater.
  ///
  /// In en, this message translates to:
  /// **'Extracellular water (ECW)'**
  String get renphoMetricExtracellularWater;

  /// No description provided for @renphoMetricIntracellularWater.
  ///
  /// In en, this message translates to:
  /// **'Intracellular water (ICW)'**
  String get renphoMetricIntracellularWater;

  /// No description provided for @renphoMetricEcwRatio.
  ///
  /// In en, this message translates to:
  /// **'ECW / TBW'**
  String get renphoMetricEcwRatio;

  /// No description provided for @renphoMetricResistanceZero.
  ///
  /// In en, this message translates to:
  /// **'Resistance at 0 Hz (R₀)'**
  String get renphoMetricResistanceZero;

  /// No description provided for @renphoMetricResistanceInfinity.
  ///
  /// In en, this message translates to:
  /// **'Resistance at ∞ (R∞)'**
  String get renphoMetricResistanceInfinity;

  /// No description provided for @renphoMetricAppendicularMuscleMass.
  ///
  /// In en, this message translates to:
  /// **'Appendicular skeletal muscle mass'**
  String get renphoMetricAppendicularMuscleMass;

  /// No description provided for @renphoMetricAppendicularMuscleIndex.
  ///
  /// In en, this message translates to:
  /// **'Appendicular skeletal muscle index'**
  String get renphoMetricAppendicularMuscleIndex;

  /// No description provided for @renphoMetricSkeletalMuscleFromLimbs.
  ///
  /// In en, this message translates to:
  /// **'Skeletal muscle mass (from limbs)'**
  String get renphoMetricSkeletalMuscleFromLimbs;

  /// No description provided for @renphoMetricFatFreeMassIndex.
  ///
  /// In en, this message translates to:
  /// **'Fat-free mass index'**
  String get renphoMetricFatFreeMassIndex;

  /// No description provided for @renphoMetricFatMassIndex.
  ///
  /// In en, this message translates to:
  /// **'Fat mass index'**
  String get renphoMetricFatMassIndex;

  /// No description provided for @renphoMetricHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration of lean mass'**
  String get renphoMetricHydration;

  /// No description provided for @renphoFindingSegmentBalance.
  ///
  /// In en, this message translates to:
  /// **'Left/right lean balance'**
  String get renphoFindingSegmentBalance;

  /// No description provided for @renphoFindingConductionSpread.
  ///
  /// In en, this message translates to:
  /// **'Segment conduction spread'**
  String get renphoFindingConductionSpread;

  /// No description provided for @renphoFindingAgreement.
  ///
  /// In en, this message translates to:
  /// **'Agreement with the scale'**
  String get renphoFindingAgreement;

  /// No description provided for @renphoOverallExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get renphoOverallExcellent;

  /// No description provided for @renphoOverallGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get renphoOverallGood;

  /// No description provided for @renphoOverallFair.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get renphoOverallFair;

  /// No description provided for @renphoOverallAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get renphoOverallAttention;

  /// No description provided for @renphoGuidanceBmi.
  ///
  /// In en, this message translates to:
  /// **'Weight against height, and nothing else. It says nothing about what the weight is made of, which is why a muscular body reads high and the fat figures below matter more.'**
  String get renphoGuidanceBmi;

  /// No description provided for @renphoGuidanceBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Fat as a share of body weight. Below the range costs hormone and immune function; above it is the figure most tied to metabolic risk.'**
  String get renphoGuidanceBodyFat;

  /// No description provided for @renphoGuidanceFatMassIndex.
  ///
  /// In en, this message translates to:
  /// **'Fat mass normalised by height, the way BMI normalises weight. It separates a heavy, lean body from a heavy, fat one, which BMI cannot.'**
  String get renphoGuidanceFatMassIndex;

  /// No description provided for @renphoGuidanceFatFreeMassIndex.
  ///
  /// In en, this message translates to:
  /// **'Everything that is not fat, normalised by height. It shows whether a change in weight moved muscle or fat, and is the figure to watch during a diet.'**
  String get renphoGuidanceFatFreeMassIndex;

  /// No description provided for @renphoGuidanceMuscleIndex.
  ///
  /// In en, this message translates to:
  /// **'Muscle in the arms and legs over height squared, the index sarcopenia is defined on. Falling below the cut-off is linked to weakness, falls and slower recovery.'**
  String get renphoGuidanceMuscleIndex;

  /// No description provided for @renphoGuidanceVisceralFat.
  ///
  /// In en, this message translates to:
  /// **'The scale\'s own score for fat around the organs. It is the fat depot most tied to blood pressure, blood sugar and cardiovascular risk, and it responds well to activity.'**
  String get renphoGuidanceVisceralFat;

  /// No description provided for @renphoGuidanceHydration.
  ///
  /// In en, this message translates to:
  /// **'Water as a share of fat-free mass sits near a biological constant. Far off it usually means the day was unusual — a hard session, a salty meal, too little to drink — rather than the body changing.'**
  String get renphoGuidanceHydration;

  /// No description provided for @renphoGuidanceSegmentBalance.
  ///
  /// In en, this message translates to:
  /// **'How far the two sides differ in lean mass. A persistent gap points at a training imbalance or an old injury; a one-off gap is often just how the handles were held.'**
  String get renphoGuidanceSegmentBalance;

  /// No description provided for @renphoGuidanceConductionSpread.
  ///
  /// In en, this message translates to:
  /// **'How differently one segment conducts compared to the rest of the same body. A standing-out segment can mean local fluid retention, or simply poor contact with that electrode.'**
  String get renphoGuidanceConductionSpread;

  /// No description provided for @renphoReportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bioelectrical impedance analysis'**
  String get renphoReportSubtitle;

  /// No description provided for @renphoReportPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get renphoReportPerson;

  /// No description provided for @renphoReportPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String renphoReportPage(int page, int pages);

  /// No description provided for @renphoReportSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get renphoReportSummary;

  /// No description provided for @renphoReportKeyValues.
  ///
  /// In en, this message translates to:
  /// **'Key values'**
  String get renphoReportKeyValues;

  /// No description provided for @renphoReportGuidance.
  ///
  /// In en, this message translates to:
  /// **'How to read these values'**
  String get renphoReportGuidance;

  /// No description provided for @renphoReportRangePosition.
  ///
  /// In en, this message translates to:
  /// **'Position in range'**
  String get renphoReportRangePosition;

  /// No description provided for @renphoReportMethodology.
  ///
  /// In en, this message translates to:
  /// **'Method and sources'**
  String get renphoReportMethodology;

  /// No description provided for @renphoReportMethodologyText.
  ///
  /// In en, this message translates to:
  /// **'The scale measures weight and ten impedance magnitudes — five body segments at 20 and 100 kHz — and derives its own body composition from them. This report repeats that derivation independently, from the same raw impedances, with published equations, and prints both. Where the two disagree, neither is a reference measurement: bioimpedance estimates composition, it does not measure it.'**
  String get renphoReportMethodologyText;

  /// No description provided for @renphoReportReferences.
  ///
  /// In en, this message translates to:
  /// **'References'**
  String get renphoReportReferences;

  /// No description provided for @renphoReportNoImpedance.
  ///
  /// In en, this message translates to:
  /// **'This measurement carries no segment impedance, so the recalculated sections are omitted.'**
  String get renphoReportNoImpedance;

  /// No description provided for @renphoReportScaleModel.
  ///
  /// In en, this message translates to:
  /// **'Reported by the scale'**
  String get renphoReportScaleModel;

  /// No description provided for @treadmillHistoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Workout?'**
  String get treadmillHistoryDeleteTitle;

  /// No description provided for @treadmillHistoryDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this workout session permanently?'**
  String get treadmillHistoryDeleteMessage;

  /// No description provided for @treadmillHistoryExportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions to export'**
  String get treadmillHistoryExportEmpty;

  /// No description provided for @treadmillHistoryExportSaved.
  ///
  /// In en, this message translates to:
  /// **'Workouts backup saved to Downloads'**
  String get treadmillHistoryExportSaved;

  /// No description provided for @treadmillHistoryExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String treadmillHistoryExportFailed(String error);

  /// No description provided for @treadmillHistoryImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String treadmillHistoryImportFailed(String error);

  /// No description provided for @treadmillHistoryJsonLabel.
  ///
  /// In en, this message translates to:
  /// **'JSON Backup'**
  String get treadmillHistoryJsonLabel;

  /// No description provided for @treadmillSimulateDevice.
  ///
  /// In en, this message translates to:
  /// **'Simulate Device'**
  String get treadmillSimulateDevice;

  /// No description provided for @treadmillConnectedDevices.
  ///
  /// In en, this message translates to:
  /// **'Connected Devices'**
  String get treadmillConnectedDevices;

  /// No description provided for @treadmillFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Treadmill'**
  String get treadmillFallbackName;

  /// No description provided for @treadmillHrmFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate Monitor'**
  String get treadmillHrmFallbackName;

  /// No description provided for @treadmillConnectedStatus.
  ///
  /// In en, this message translates to:
  /// **'Connected | {id}'**
  String treadmillConnectedStatus(String id);

  /// No description provided for @treadmillDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get treadmillDisconnect;

  /// No description provided for @treadmillConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get treadmillConnect;

  /// No description provided for @treadmillScanTreadmills.
  ///
  /// In en, this message translates to:
  /// **'Treadmills'**
  String get treadmillScanTreadmills;

  /// No description provided for @treadmillScanNoTreadmills.
  ///
  /// In en, this message translates to:
  /// **'No treadmills found'**
  String get treadmillScanNoTreadmills;

  /// No description provided for @treadmillScanHrms.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate Monitors'**
  String get treadmillScanHrms;

  /// No description provided for @treadmillScanNoHrms.
  ///
  /// In en, this message translates to:
  /// **'No heart rate monitors found'**
  String get treadmillScanNoHrms;

  /// No description provided for @treadmillHrHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate History'**
  String get treadmillHrHistoryTitle;

  /// No description provided for @treadmillHrHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No heart rate data recorded yet.'**
  String get treadmillHrHistoryEmpty;

  /// No description provided for @treadmillHrCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get treadmillHrCurrent;

  /// No description provided for @treadmillHrMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get treadmillHrMax;

  /// No description provided for @treadmillHrMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get treadmillHrMin;

  /// No description provided for @treadmillHrAccumulating.
  ///
  /// In en, this message translates to:
  /// **'Accumulating data for chart...'**
  String get treadmillHrAccumulating;

  /// No description provided for @treadmillLabel.
  ///
  /// In en, this message translates to:
  /// **'Treadmill'**
  String get treadmillLabel;

  /// No description provided for @codeHighlightCreateBlankFile.
  ///
  /// In en, this message translates to:
  /// **'Create Blank File'**
  String get codeHighlightCreateBlankFile;

  /// No description provided for @imageViewerFormatPng.
  ///
  /// In en, this message translates to:
  /// **'PNG (.png)'**
  String get imageViewerFormatPng;

  /// No description provided for @imageViewerFormatJpeg.
  ///
  /// In en, this message translates to:
  /// **'JPEG (.jpg)'**
  String get imageViewerFormatJpeg;

  /// No description provided for @imageViewerFormatBmp.
  ///
  /// In en, this message translates to:
  /// **'BMP (.bmp)'**
  String get imageViewerFormatBmp;

  /// No description provided for @imageViewerFormatWebp.
  ///
  /// In en, this message translates to:
  /// **'WebP (.webp)'**
  String get imageViewerFormatWebp;

  /// No description provided for @noteFailedToProcessImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to process image: {error}'**
  String noteFailedToProcessImage(String error);

  /// No description provided for @fastDropNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast Drop transfer'**
  String get fastDropNotificationTitle;

  /// No description provided for @fastDropUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get fastDropUploading;

  /// No description provided for @fastDropDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get fastDropDownloading;

  /// No description provided for @sfMorseLiveTranslate.
  ///
  /// In en, this message translates to:
  /// **'Live Translate'**
  String get sfMorseLiveTranslate;

  /// No description provided for @sfMorseDecodingAudioFile.
  ///
  /// In en, this message translates to:
  /// **'Decoding audio file...'**
  String get sfMorseDecodingAudioFile;

  /// No description provided for @toolNameTextEditor.
  ///
  /// In en, this message translates to:
  /// **'Text Editor'**
  String get toolNameTextEditor;

  /// No description provided for @toolDescTextEditor.
  ///
  /// In en, this message translates to:
  /// **'Edit text files, local or from network shares'**
  String get toolDescTextEditor;

  /// No description provided for @textEditorOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open text file'**
  String get textEditorOpenTitle;

  /// No description provided for @textEditorDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop file here or click to choose'**
  String get textEditorDropSubtitle;

  /// No description provided for @textEditorTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Text and source code files'**
  String get textEditorTypeLabel;

  /// No description provided for @textEditorNewBlank.
  ///
  /// In en, this message translates to:
  /// **'New file'**
  String get textEditorNewBlank;

  /// No description provided for @textEditorPasteClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste text'**
  String get textEditorPasteClipboard;

  /// No description provided for @textEditorClipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty or contains no text'**
  String get textEditorClipboardEmpty;

  /// No description provided for @textEditorRecentFiles.
  ///
  /// In en, this message translates to:
  /// **'Recent files'**
  String get textEditorRecentFiles;

  /// No description provided for @textEditorNoRecentFiles.
  ///
  /// In en, this message translates to:
  /// **'No recent files yet'**
  String get textEditorNoRecentFiles;

  /// No description provided for @textEditorReopenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reopen file'**
  String get textEditorReopenFailed;

  /// No description provided for @textEditorUnsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get textEditorUnsavedTitle;

  /// No description provided for @textEditorUnsavedMessage.
  ///
  /// In en, this message translates to:
  /// **'The document has unsaved changes. Save before closing?'**
  String get textEditorUnsavedMessage;

  /// No description provided for @textEditorDiscardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get textEditorDiscardChanges;

  /// No description provided for @textEditorSaveAndClose.
  ///
  /// In en, this message translates to:
  /// **'Save & close'**
  String get textEditorSaveAndClose;

  /// No description provided for @textEditorFileNameTitle.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get textEditorFileNameTitle;

  /// No description provided for @textEditorSaveAs.
  ///
  /// In en, this message translates to:
  /// **'Save as…'**
  String get textEditorSaveAs;

  /// No description provided for @textEditorSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String textEditorSavedTo(Object path);

  /// No description provided for @textEditorFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get textEditorFind;

  /// No description provided for @textEditorFindHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get textEditorFindHint;

  /// No description provided for @textEditorReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'Replace with'**
  String get textEditorReplaceHint;

  /// No description provided for @textEditorFindNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get textEditorFindNoResults;

  /// No description provided for @textEditorFindSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get textEditorFindSearching;

  /// No description provided for @textEditorFindPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get textEditorFindPrevious;

  /// No description provided for @textEditorFindNext.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get textEditorFindNext;

  /// No description provided for @textEditorReplaceOne.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get textEditorReplaceOne;

  /// No description provided for @textEditorReplaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get textEditorReplaceAll;

  /// No description provided for @textEditorFindMode.
  ///
  /// In en, this message translates to:
  /// **'Find mode'**
  String get textEditorFindMode;

  /// No description provided for @textEditorReplaceMode.
  ///
  /// In en, this message translates to:
  /// **'Replace mode'**
  String get textEditorReplaceMode;

  /// No description provided for @textEditorUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get textEditorUndo;

  /// No description provided for @textEditorRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get textEditorRedo;

  /// No description provided for @textEditorFontSmaller.
  ///
  /// In en, this message translates to:
  /// **'Smaller font'**
  String get textEditorFontSmaller;

  /// No description provided for @textEditorFontLarger.
  ///
  /// In en, this message translates to:
  /// **'Larger font'**
  String get textEditorFontLarger;

  /// No description provided for @textEditorWordWrap.
  ///
  /// In en, this message translates to:
  /// **'Wrap'**
  String get textEditorWordWrap;

  /// No description provided for @textEditorSyntaxHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlighting'**
  String get textEditorSyntaxHighlight;

  /// No description provided for @textEditorUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get textEditorUnsavedChanges;

  /// No description provided for @textEditorRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get textEditorRemote;

  /// No description provided for @textEditorTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get textEditorTools;

  /// No description provided for @textEditorSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get textEditorSettings;

  /// No description provided for @textEditorDefaultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Defaults applied when opening a file'**
  String get textEditorDefaultsSubtitle;

  /// No description provided for @textEditorFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get textEditorFontSize;

  /// No description provided for @commonCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get commonCut;

  /// No description provided for @commonPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get commonPaste;

  /// No description provided for @textEditorSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get textEditorSelectAll;

  /// No description provided for @fileManagerChooseDestination.
  ///
  /// In en, this message translates to:
  /// **'Choose destination folder'**
  String get fileManagerChooseDestination;

  /// No description provided for @fileManagerSelectFolder.
  ///
  /// In en, this message translates to:
  /// **'Select folder'**
  String get fileManagerSelectFolder;

  /// No description provided for @fileManagerMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move selected files?'**
  String get fileManagerMoveTitle;

  /// No description provided for @fileManagerMoveMessage.
  ///
  /// In en, this message translates to:
  /// **'Move {count} selected item(s) to \"{folder}\"?'**
  String fileManagerMoveMessage(int count, String folder);

  /// No description provided for @fileManagerDateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get fileManagerDateToday;

  /// No description provided for @fileManagerDateYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get fileManagerDateYesterday;

  /// No description provided for @fileManagerZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Larger previews'**
  String get fileManagerZoomIn;

  /// No description provided for @fileManagerZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Smaller previews'**
  String get fileManagerZoomOut;

  /// No description provided for @fileManagerUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get fileManagerUnknownDate;

  /// No description provided for @fileManagerDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get fileManagerDeselectAll;

  /// No description provided for @fileManagerImagePreviews.
  ///
  /// In en, this message translates to:
  /// **'Image previews'**
  String get fileManagerImagePreviews;

  /// No description provided for @fileManagerCropPreviews.
  ///
  /// In en, this message translates to:
  /// **'Fill the tile'**
  String get fileManagerCropPreviews;

  /// No description provided for @fileManagerCropPreviewsHint.
  ///
  /// In en, this message translates to:
  /// **'Crop previews to a square. Off shows the whole image, which also uses less memory.'**
  String get fileManagerCropPreviewsHint;

  /// No description provided for @sectionTitleGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get sectionTitleGames;

  /// No description provided for @toolNameRicochet.
  ///
  /// In en, this message translates to:
  /// **'Ricochet'**
  String get toolNameRicochet;

  /// No description provided for @toolDescRicochet.
  ///
  /// In en, this message translates to:
  /// **'Aim bouncing balls and destroy numbered bricks.'**
  String get toolDescRicochet;

  /// No description provided for @ricochetScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get ricochetScore;

  /// No description provided for @ricochetBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get ricochetBest;

  /// No description provided for @ricochetLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get ricochetLevel;

  /// No description provided for @ricochetBalls.
  ///
  /// In en, this message translates to:
  /// **'Balls'**
  String get ricochetBalls;

  /// No description provided for @ricochetPowerMenu.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get ricochetPowerMenu;

  /// No description provided for @ricochetRestartLevel.
  ///
  /// In en, this message translates to:
  /// **'Replay this level'**
  String get ricochetRestartLevel;

  /// No description provided for @ricochetRecall.
  ///
  /// In en, this message translates to:
  /// **'Recall'**
  String get ricochetRecall;

  /// No description provided for @ricochetSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get ricochetSpeed;

  /// No description provided for @ricochetSpeedActive.
  ///
  /// In en, this message translates to:
  /// **'Speed x{multiplier}'**
  String ricochetSpeedActive(int multiplier);

  /// No description provided for @ricochetGameOver.
  ///
  /// In en, this message translates to:
  /// **'GAME OVER'**
  String get ricochetGameOver;

  /// No description provided for @ricochetNewBest.
  ///
  /// In en, this message translates to:
  /// **'New best score!'**
  String get ricochetNewBest;

  /// No description provided for @ricochetBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best: {best}'**
  String ricochetBestScore(int best);

  /// No description provided for @ricochetReachedLevel.
  ///
  /// In en, this message translates to:
  /// **'Reached level {level}'**
  String ricochetReachedLevel(int level);

  /// No description provided for @ricochetRetryLevel.
  ///
  /// In en, this message translates to:
  /// **'Retry level'**
  String get ricochetRetryLevel;

  /// No description provided for @ricochetStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get ricochetStartOver;

  /// No description provided for @ricochetPowerBalls.
  ///
  /// In en, this message translates to:
  /// **'+10 Balls'**
  String get ricochetPowerBalls;

  /// No description provided for @ricochetPowerBallsDesc.
  ///
  /// In en, this message translates to:
  /// **'Adds 10 balls to your stash'**
  String get ricochetPowerBallsDesc;

  /// No description provided for @ricochetPowerPierce.
  ///
  /// In en, this message translates to:
  /// **'Pierce volley'**
  String get ricochetPowerPierce;

  /// No description provided for @ricochetPowerPierceDesc.
  ///
  /// In en, this message translates to:
  /// **'One ball drills straight through bricks'**
  String get ricochetPowerPierceDesc;

  /// No description provided for @ricochetPowerBomb.
  ///
  /// In en, this message translates to:
  /// **'Bomb volley'**
  String get ricochetPowerBomb;

  /// No description provided for @ricochetPowerBombDesc.
  ///
  /// In en, this message translates to:
  /// **'One ball explodes on every impact'**
  String get ricochetPowerBombDesc;

  /// No description provided for @ricochetPowerClearRow.
  ///
  /// In en, this message translates to:
  /// **'Clear row'**
  String get ricochetPowerClearRow;

  /// No description provided for @ricochetPowerClearRowDesc.
  ///
  /// In en, this message translates to:
  /// **'Wipes the lowest brick row'**
  String get ricochetPowerClearRowDesc;

  /// No description provided for @ricochetToastPierceArmed.
  ///
  /// In en, this message translates to:
  /// **'PIERCE ARMED'**
  String get ricochetToastPierceArmed;

  /// No description provided for @ricochetToastBombArmed.
  ///
  /// In en, this message translates to:
  /// **'BOMB ARMED'**
  String get ricochetToastBombArmed;

  /// No description provided for @ricochetToastRecalled.
  ///
  /// In en, this message translates to:
  /// **'RECALLED'**
  String get ricochetToastRecalled;

  /// No description provided for @ricochetToastRowCleared.
  ///
  /// In en, this message translates to:
  /// **'ROW CLEARED'**
  String get ricochetToastRowCleared;

  /// No description provided for @ricochetToastPlusOneBall.
  ///
  /// In en, this message translates to:
  /// **'+1 BALL'**
  String get ricochetToastPlusOneBall;

  /// No description provided for @ricochetHintDragToAim.
  ///
  /// In en, this message translates to:
  /// **'Drag anywhere to aim'**
  String get ricochetHintDragToAim;

  /// No description provided for @ricochetChipPierce.
  ///
  /// In en, this message translates to:
  /// **'PIERCE'**
  String get ricochetChipPierce;

  /// No description provided for @ricochetChipBomb.
  ///
  /// In en, this message translates to:
  /// **'BOMB'**
  String get ricochetChipBomb;

  /// No description provided for @ricochetToastPlusBalls.
  ///
  /// In en, this message translates to:
  /// **'+{count} BALLS'**
  String ricochetToastPlusBalls(int count);

  /// No description provided for @ricochetToastSpeed.
  ///
  /// In en, this message translates to:
  /// **'SPEED x{multiplier}'**
  String ricochetToastSpeed(int multiplier);

  /// No description provided for @ricochetToastAutoSpeed.
  ///
  /// In en, this message translates to:
  /// **'AUTO SPEED x{multiplier}'**
  String ricochetToastAutoSpeed(int multiplier);

  /// No description provided for @ricochetBannerLevel.
  ///
  /// In en, this message translates to:
  /// **'LEVEL {level}'**
  String ricochetBannerLevel(int level);

  /// No description provided for @ricochetPopupDoubled.
  ///
  /// In en, this message translates to:
  /// **'+{points} x2!'**
  String ricochetPopupDoubled(int points);

  /// No description provided for @ricochetSoundOn.
  ///
  /// In en, this message translates to:
  /// **'Sound on'**
  String get ricochetSoundOn;

  /// No description provided for @ricochetSoundOff.
  ///
  /// In en, this message translates to:
  /// **'Sound off'**
  String get ricochetSoundOff;

  /// No description provided for @ricochetHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get ricochetHowToPlay;

  /// No description provided for @ricochetHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play Ricochet'**
  String get ricochetHelpTitle;

  /// No description provided for @ricochetHelpText.
  ///
  /// In en, this message translates to:
  /// **'Drag on the board and release to aim and fire. Each volley moves the bricks down one row. Clear every brick before one reaches the red line.\n\nCollect green (+) pickups for permanent extra balls. Pink split tiles create one temporary angled ball when broken. Power-ups can add balls, arm a piercing ball, arm an explosive ball, or clear the lowest row.\n\nKeyboard: Left/Right or A/D aim, Space or Enter fires, R recalls balls, and F speeds up a volley.'**
  String get ricochetHelpText;

  /// No description provided for @toolName2048.
  ///
  /// In en, this message translates to:
  /// **'2048'**
  String get toolName2048;

  /// No description provided for @toolDesc2048.
  ///
  /// In en, this message translates to:
  /// **'Swipe to slide the board, merge equal tiles, and chase a single 2048 out of a grid that keeps filling up.'**
  String get toolDesc2048;

  /// No description provided for @twenty48Score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get twenty48Score;

  /// No description provided for @twenty48Best.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get twenty48Best;

  /// No description provided for @twenty48Moves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get twenty48Moves;

  /// No description provided for @twenty48Highest.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get twenty48Highest;

  /// No description provided for @twenty48Undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get twenty48Undo;

  /// No description provided for @twenty48NewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get twenty48NewGame;

  /// No description provided for @twenty48NoMovesLeft.
  ///
  /// In en, this message translates to:
  /// **'NO MOVES LEFT'**
  String get twenty48NoMovesLeft;

  /// No description provided for @twenty48ReachedTile.
  ///
  /// In en, this message translates to:
  /// **'Reached {value}'**
  String twenty48ReachedTile(int value);

  /// No description provided for @twenty48NewBest.
  ///
  /// In en, this message translates to:
  /// **'New best score!'**
  String get twenty48NewBest;

  /// No description provided for @twenty48BestScore.
  ///
  /// In en, this message translates to:
  /// **'Best: {best}'**
  String twenty48BestScore(int best);

  /// No description provided for @twenty48YouWin.
  ///
  /// In en, this message translates to:
  /// **'YOU WIN!'**
  String get twenty48YouWin;

  /// No description provided for @twenty48WinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Score: {score}'**
  String twenty48WinSubtitle(int score);

  /// No description provided for @twenty48KeepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get twenty48KeepPlaying;

  /// No description provided for @twenty48SettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'2048 Settings'**
  String get twenty48SettingsTitle;

  /// No description provided for @twenty48Sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get twenty48Sound;

  /// No description provided for @twenty48SoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play sound effects'**
  String get twenty48SoundSubtitle;

  /// No description provided for @twenty48Haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get twenty48Haptics;

  /// No description provided for @twenty48HapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on merges'**
  String get twenty48HapticsSubtitle;

  /// No description provided for @toolNameChainDrop.
  ///
  /// In en, this message translates to:
  /// **'Chain Drop'**
  String get toolNameChainDrop;

  /// No description provided for @toolDescChainDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop numbered discs into a 7x7 well, clear runs that match their value, and chase the chain reactions before the rising cracked discs bury you.'**
  String get toolDescChainDrop;

  /// No description provided for @chaindropScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get chaindropScore;

  /// No description provided for @chaindropBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get chaindropBest;

  /// No description provided for @chaindropLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get chaindropLevel;

  /// No description provided for @chaindropNewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get chaindropNewGame;

  /// No description provided for @chaindropGameOver.
  ///
  /// In en, this message translates to:
  /// **'GAME OVER'**
  String get chaindropGameOver;

  /// No description provided for @chaindropNewBest.
  ///
  /// In en, this message translates to:
  /// **'New best score!'**
  String get chaindropNewBest;

  /// No description provided for @chaindropBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best: {best}'**
  String chaindropBestScore(int best);

  /// No description provided for @chaindropLevelReached.
  ///
  /// In en, this message translates to:
  /// **'Reached level {level}'**
  String chaindropLevelReached(int level);

  /// No description provided for @chaindropSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chain Drop Settings'**
  String get chaindropSettingsTitle;

  /// No description provided for @chaindropSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get chaindropSound;

  /// No description provided for @chaindropSoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play sound effects'**
  String get chaindropSoundSubtitle;

  /// No description provided for @chaindropHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get chaindropHaptics;

  /// No description provided for @chaindropHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on pops and breaks'**
  String get chaindropHapticsSubtitle;

  /// No description provided for @chaindropFaithfulRules.
  ///
  /// In en, this message translates to:
  /// **'Classic rules'**
  String get chaindropFaithfulRules;

  /// No description provided for @chaindropFaithfulRulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Raise a full bottom row; second hits reveal numbers'**
  String get chaindropFaithfulRulesSubtitle;

  /// No description provided for @chaindropUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo last drop'**
  String get chaindropUndo;

  /// No description provided for @chaindropPowerMenu.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get chaindropPowerMenu;

  /// No description provided for @chaindropPowerClearColumn.
  ///
  /// In en, this message translates to:
  /// **'Clear column'**
  String get chaindropPowerClearColumn;

  /// No description provided for @chaindropPowerClearColumnDesc.
  ///
  /// In en, this message translates to:
  /// **'Empties the tallest column on the board'**
  String get chaindropPowerClearColumnDesc;

  /// No description provided for @chaindropPowerDefuse.
  ///
  /// In en, this message translates to:
  /// **'Defuse'**
  String get chaindropPowerDefuse;

  /// No description provided for @chaindropPowerDefuseDesc.
  ///
  /// In en, this message translates to:
  /// **'Removes the most-damaged cracked disc'**
  String get chaindropPowerDefuseDesc;

  /// No description provided for @chaindropPowerReroll.
  ///
  /// In en, this message translates to:
  /// **'Reroll queue'**
  String get chaindropPowerReroll;

  /// No description provided for @chaindropPowerRerollDesc.
  ///
  /// In en, this message translates to:
  /// **'Rerolls all 3 upcoming discs'**
  String get chaindropPowerRerollDesc;

  /// No description provided for @chaindropPowerWildDisc.
  ///
  /// In en, this message translates to:
  /// **'Wild disc'**
  String get chaindropPowerWildDisc;

  /// No description provided for @chaindropPowerWildDiscDesc.
  ///
  /// In en, this message translates to:
  /// **'Your next disc copies a neighbor\'s number'**
  String get chaindropPowerWildDiscDesc;

  /// No description provided for @toolNameLumaWell.
  ///
  /// In en, this message translates to:
  /// **'Luma Well'**
  String get toolNameLumaWell;

  /// No description provided for @toolDescLumaWell.
  ///
  /// In en, this message translates to:
  /// **'Place glowing orbs around a turning well and combine equals into brighter forms.'**
  String get toolDescLumaWell;

  /// No description provided for @toolNameDriftBloom.
  ///
  /// In en, this message translates to:
  /// **'Drift Bloom'**
  String get toolNameDriftBloom;

  /// No description provided for @toolDescDriftBloom.
  ///
  /// In en, this message translates to:
  /// **'Steer a drifting seed through wind rings and bloom petals.'**
  String get toolDescDriftBloom;

  /// No description provided for @driftBloomScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get driftBloomScore;

  /// No description provided for @driftBloomBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get driftBloomBest;

  /// No description provided for @driftBloomPetals.
  ///
  /// In en, this message translates to:
  /// **'Petals'**
  String get driftBloomPetals;

  /// No description provided for @driftBloomNewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get driftBloomNewGame;

  /// No description provided for @driftBloomCombo.
  ///
  /// In en, this message translates to:
  /// **'Combo x{combo}'**
  String driftBloomCombo(int combo);

  /// No description provided for @driftBloomCoachHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to steer the seed through the rings'**
  String get driftBloomCoachHint;

  /// No description provided for @driftBloomSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Drift Bloom Settings'**
  String get driftBloomSettingsTitle;

  /// No description provided for @driftBloomHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get driftBloomHaptics;

  /// No description provided for @driftBloomHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate when a petal blooms'**
  String get driftBloomHapticsSubtitle;

  /// No description provided for @driftBloomSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get driftBloomSound;

  /// No description provided for @driftBloomSoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bloom chimes and ambient breeze'**
  String get driftBloomSoundSubtitle;

  /// No description provided for @driftBloomEasyMode.
  ///
  /// In en, this message translates to:
  /// **'Gentle breeze'**
  String get driftBloomEasyMode;

  /// No description provided for @driftBloomEasyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Slower drift and fewer wind rings'**
  String get driftBloomEasyModeSubtitle;

  /// No description provided for @driftBloomRingLife.
  ///
  /// In en, this message translates to:
  /// **'Ring lifetime'**
  String get driftBloomRingLife;

  /// No description provided for @driftBloomRingLifeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How long wind rings stay open'**
  String get driftBloomRingLifeSubtitle;

  /// No description provided for @driftBloomRingLifeOptionSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String driftBloomRingLifeOptionSeconds(String seconds);

  /// No description provided for @driftBloomHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get driftBloomHelpTitle;

  /// No description provided for @driftBloomHelpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Steer, bloom, and chain'**
  String get driftBloomHelpSubtitle;

  /// No description provided for @driftBloomGoal.
  ///
  /// In en, this message translates to:
  /// **'Guide the seed through rings and bloom a full flower'**
  String get driftBloomGoal;

  /// No description provided for @driftBloomHelpSteer.
  ///
  /// In en, this message translates to:
  /// **'Steer the seed'**
  String get driftBloomHelpSteer;

  /// No description provided for @driftBloomHelpSteerText.
  ///
  /// In en, this message translates to:
  /// **'Touch and drag anywhere. The seed drifts with the breeze and follows your finger with a soft pull.'**
  String get driftBloomHelpSteerText;

  /// No description provided for @driftBloomHelpRings.
  ///
  /// In en, this message translates to:
  /// **'Wind rings'**
  String get driftBloomHelpRings;

  /// No description provided for @driftBloomHelpRingsText.
  ///
  /// In en, this message translates to:
  /// **'Rings fade after a while. The outer circle only grazes; the small gold center blooms.'**
  String get driftBloomHelpRingsText;

  /// No description provided for @driftBloomHelpBloom.
  ///
  /// In en, this message translates to:
  /// **'Bloom petals'**
  String get driftBloomHelpBloom;

  /// No description provided for @driftBloomHelpBloomText.
  ///
  /// In en, this message translates to:
  /// **'Fly through a gold center to bloom a petal. Bloomed petals orbit your seed.'**
  String get driftBloomHelpBloomText;

  /// No description provided for @driftBloomHelpGolden.
  ///
  /// In en, this message translates to:
  /// **'Golden rings'**
  String get driftBloomHelpGolden;

  /// No description provided for @driftBloomHelpGoldenText.
  ///
  /// In en, this message translates to:
  /// **'Some rings glow gold all over. Their centers are worth double points and burst more sparks.'**
  String get driftBloomHelpGoldenText;

  /// No description provided for @driftBloomHelpCombo.
  ///
  /// In en, this message translates to:
  /// **'Chain blooms'**
  String get driftBloomHelpCombo;

  /// No description provided for @driftBloomHelpComboText.
  ///
  /// In en, this message translates to:
  /// **'Blooms within 5 seconds chain a combo worth up to 5x points. Letting a fresh ring expire resets it.'**
  String get driftBloomHelpComboText;

  /// No description provided for @lumaWellScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get lumaWellScore;

  /// No description provided for @lumaWellBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get lumaWellBest;

  /// No description provided for @lumaWellMerges.
  ///
  /// In en, this message translates to:
  /// **'Merges'**
  String get lumaWellMerges;

  /// No description provided for @lumaWellStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get lumaWellStage;

  /// No description provided for @lumaWellNewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get lumaWellNewGame;

  /// No description provided for @lumaWellNewGameConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new game?'**
  String get lumaWellNewGameConfirmTitle;

  /// No description provided for @lumaWellNewGameConfirmText.
  ///
  /// In en, this message translates to:
  /// **'Your current planet and score will be replaced.'**
  String get lumaWellNewGameConfirmText;

  /// No description provided for @lumaWellGameOver.
  ///
  /// In en, this message translates to:
  /// **'WELL FULL'**
  String get lumaWellGameOver;

  /// No description provided for @lumaWellNewBest.
  ///
  /// In en, this message translates to:
  /// **'New best score!'**
  String get lumaWellNewBest;

  /// No description provided for @lumaWellBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best: {best}'**
  String lumaWellBestScore(int best);

  /// No description provided for @lumaWellMergesMade.
  ///
  /// In en, this message translates to:
  /// **'{merges} merges made'**
  String lumaWellMergesMade(int merges);

  /// No description provided for @lumaWellPowerMenu.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get lumaWellPowerMenu;

  /// No description provided for @lumaWellPulse.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get lumaWellPulse;

  /// No description provided for @lumaWellPulseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Push loose matter away to clear a path'**
  String get lumaWellPulseSubtitle;

  /// No description provided for @lumaWellStabilize.
  ///
  /// In en, this message translates to:
  /// **'Stabilize'**
  String get lumaWellStabilize;

  /// No description provided for @lumaWellStabilizeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Slow drifting matter for a short time'**
  String get lumaWellStabilizeSubtitle;

  /// No description provided for @lumaWellGrow.
  ///
  /// In en, this message translates to:
  /// **'Focus field'**
  String get lumaWellGrow;

  /// No description provided for @lumaWellGrowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make the next 3 capture rings smaller'**
  String get lumaWellGrowSubtitle;

  /// No description provided for @lumaWellPowerMenuCharges.
  ///
  /// In en, this message translates to:
  /// **'Power-ups ({charges})'**
  String lumaWellPowerMenuCharges(int charges);

  /// No description provided for @lumaWellSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Luma Well Settings'**
  String get lumaWellSettingsTitle;

  /// No description provided for @lumaWellSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get lumaWellSound;

  /// No description provided for @lumaWellSoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play sound effects'**
  String get lumaWellSoundSubtitle;

  /// No description provided for @lumaWellHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get lumaWellHaptics;

  /// No description provided for @lumaWellHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate when orbs combine'**
  String get lumaWellHapticsSubtitle;

  /// No description provided for @lumaWellEasyMode.
  ///
  /// In en, this message translates to:
  /// **'Gentle start'**
  String get lumaWellEasyMode;

  /// No description provided for @lumaWellEasyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Begin with fewer drifting orbs'**
  String get lumaWellEasyModeSubtitle;

  /// No description provided for @lumaWellUnlimitedPowers.
  ///
  /// In en, this message translates to:
  /// **'Unlimited power-ups'**
  String get lumaWellUnlimitedPowers;

  /// No description provided for @lumaWellUnlimitedPowersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use power-ups without spending charges'**
  String get lumaWellUnlimitedPowersSubtitle;

  /// No description provided for @lumaWellCaptureTime.
  ///
  /// In en, this message translates to:
  /// **'Capture time'**
  String get lumaWellCaptureTime;

  /// No description provided for @lumaWellCaptureTimeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How long to hold a valid ring'**
  String get lumaWellCaptureTimeSubtitle;

  /// No description provided for @lumaWellCaptureTimeOptionSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String lumaWellCaptureTimeOptionSeconds(String seconds);

  /// No description provided for @lumaWellTouchOffset.
  ///
  /// In en, this message translates to:
  /// **'Touch offset'**
  String get lumaWellTouchOffset;

  /// No description provided for @lumaWellTouchOffsetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shift the capture point away from your finger'**
  String get lumaWellTouchOffsetSubtitle;

  /// No description provided for @lumaWellTouchOffsetDirectionNone.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get lumaWellTouchOffsetDirectionNone;

  /// No description provided for @lumaWellTouchOffsetDirectionNorth.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get lumaWellTouchOffsetDirectionNorth;

  /// No description provided for @lumaWellTouchOffsetDirectionNorthEast.
  ///
  /// In en, this message translates to:
  /// **'Up-right'**
  String get lumaWellTouchOffsetDirectionNorthEast;

  /// No description provided for @lumaWellTouchOffsetDirectionEast.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get lumaWellTouchOffsetDirectionEast;

  /// No description provided for @lumaWellTouchOffsetDirectionSouthEast.
  ///
  /// In en, this message translates to:
  /// **'Down-right'**
  String get lumaWellTouchOffsetDirectionSouthEast;

  /// No description provided for @lumaWellTouchOffsetDirectionSouth.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get lumaWellTouchOffsetDirectionSouth;

  /// No description provided for @lumaWellTouchOffsetDirectionSouthWest.
  ///
  /// In en, this message translates to:
  /// **'Down-left'**
  String get lumaWellTouchOffsetDirectionSouthWest;

  /// No description provided for @lumaWellTouchOffsetDirectionWest.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get lumaWellTouchOffsetDirectionWest;

  /// No description provided for @lumaWellTouchOffsetDirectionNorthWest.
  ///
  /// In en, this message translates to:
  /// **'Up-left'**
  String get lumaWellTouchOffsetDirectionNorthWest;

  /// No description provided for @lumaWellTouchOffsetDistance.
  ///
  /// In en, this message translates to:
  /// **'Offset distance'**
  String get lumaWellTouchOffsetDistance;

  /// No description provided for @lumaWellTouchOffsetDistancePixels.
  ///
  /// In en, this message translates to:
  /// **'{pixels}px'**
  String lumaWellTouchOffsetDistancePixels(int pixels);

  /// No description provided for @lumaWellExpandField.
  ///
  /// In en, this message translates to:
  /// **'Expand field'**
  String get lumaWellExpandField;

  /// No description provided for @lumaWellExpandFieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Next 3 rings are wider but slower'**
  String get lumaWellExpandFieldSubtitle;

  /// No description provided for @lumaWellFocusField.
  ///
  /// In en, this message translates to:
  /// **'Focus field'**
  String get lumaWellFocusField;

  /// No description provided for @lumaWellFocusFieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Next 3 rings are smaller but faster'**
  String get lumaWellFocusFieldSubtitle;

  /// No description provided for @lumaWellThinField.
  ///
  /// In en, this message translates to:
  /// **'Thin field'**
  String get lumaWellThinField;

  /// No description provided for @lumaWellThinFieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the outermost 25% of floating orbs'**
  String get lumaWellThinFieldSubtitle;

  /// No description provided for @lumaWellGoal.
  ///
  /// In en, this message translates to:
  /// **'Merge compatible matter and feed the growing planet'**
  String get lumaWellGoal;

  /// No description provided for @lumaWellHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get lumaWellHelpTitle;

  /// No description provided for @lumaWellHelpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture, merge, and grow'**
  String get lumaWellHelpSubtitle;

  /// No description provided for @lumaWellHelpCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture a group'**
  String get lumaWellHelpCapture;

  /// No description provided for @lumaWellHelpCaptureText.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold around two or more nearby orbs. Values may differ by one at most: 1 and 2 work; 1 and 3 do not.'**
  String get lumaWellHelpCaptureText;

  /// No description provided for @lumaWellHelpHold.
  ///
  /// In en, this message translates to:
  /// **'Hold for 1.5 seconds'**
  String get lumaWellHelpHold;

  /// No description provided for @lumaWellHelpHoldText.
  ///
  /// In en, this message translates to:
  /// **'Keep the ring still for 1.5 seconds. If the highest and lowest values differ by more than one, the merge fails.'**
  String get lumaWellHelpHoldText;

  /// No description provided for @lumaWellHelpGrow.
  ///
  /// In en, this message translates to:
  /// **'Grow the planet'**
  String get lumaWellHelpGrow;

  /// No description provided for @lumaWellHelpGrowText.
  ///
  /// In en, this message translates to:
  /// **'Merged matter flies into the planet. Reach each mass target to advance a stage and earn a power charge.'**
  String get lumaWellHelpGrowText;

  /// No description provided for @lumaWellHelpChallenge.
  ///
  /// In en, this message translates to:
  /// **'Manage the field'**
  String get lumaWellHelpChallenge;

  /// No description provided for @lumaWellHelpChallengeText.
  ///
  /// In en, this message translates to:
  /// **'New orb values and faster spawning make compatible groups harder to find. Use power charges when the field gets crowded.'**
  String get lumaWellHelpChallengeText;

  /// No description provided for @lumaWellHelpValues.
  ///
  /// In en, this message translates to:
  /// **'Value releases'**
  String get lumaWellHelpValues;

  /// No description provided for @lumaWellHelpValuesText.
  ///
  /// In en, this message translates to:
  /// **'Stage 1 starts with 1 and 2. Stages 2, 3, 4, and 5 add 3, 4, 5, and 6. Values stop at 6.'**
  String get lumaWellHelpValuesText;

  /// No description provided for @lumaWellHelpPowerOrb.
  ///
  /// In en, this message translates to:
  /// **'Power orb'**
  String get lumaWellHelpPowerOrb;

  /// No description provided for @lumaWellHelpPowerOrbText.
  ///
  /// In en, this message translates to:
  /// **'Star orbs fit any value range, but need at least two normal orbs in the ring. Gold grants a charge, cyan expands the next 3 rings, and violet focuses the next 3 rings.'**
  String get lumaWellHelpPowerOrbText;

  /// No description provided for @lumaWellPowerOrbCollected.
  ///
  /// In en, this message translates to:
  /// **'Power orb collected: +1 power-up charge'**
  String get lumaWellPowerOrbCollected;

  /// No description provided for @lumaWellExpandOrbCollected.
  ///
  /// In en, this message translates to:
  /// **'Expand orb collected: next 3 rings are wider and slower'**
  String get lumaWellExpandOrbCollected;

  /// No description provided for @lumaWellFocusOrbCollected.
  ///
  /// In en, this message translates to:
  /// **'Focus orb collected: next 3 rings are smaller and faster'**
  String get lumaWellFocusOrbCollected;

  /// No description provided for @lumaWellStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Run stats'**
  String get lumaWellStatsTitle;

  /// No description provided for @lumaWellBestCombo.
  ///
  /// In en, this message translates to:
  /// **'Best combo'**
  String get lumaWellBestCombo;

  /// No description provided for @lumaWellAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Capture accuracy'**
  String get lumaWellAccuracy;

  /// No description provided for @lumaWellAttempts.
  ///
  /// In en, this message translates to:
  /// **'Capture attempts'**
  String get lumaWellAttempts;

  /// No description provided for @lumaWellVolatileDrained.
  ///
  /// In en, this message translates to:
  /// **'Volatile matter drained the merge and broke the combo'**
  String get lumaWellVolatileDrained;

  /// No description provided for @lumaWellHelpVolatile.
  ///
  /// In en, this message translates to:
  /// **'Volatile matter'**
  String get lumaWellHelpVolatile;

  /// No description provided for @lumaWellHelpVolatileText.
  ///
  /// In en, this message translates to:
  /// **'Dark ✕ orbs fit any value range but add no planet mass, shrink the payout, and break your combo. Merge quickly before they drift into your ring.'**
  String get lumaWellHelpVolatileText;

  /// No description provided for @lumaWellHelpCombo.
  ///
  /// In en, this message translates to:
  /// **'Combo streak'**
  String get lumaWellHelpCombo;

  /// No description provided for @lumaWellHelpComboText.
  ///
  /// In en, this message translates to:
  /// **'Merges within 6 seconds chain a combo that multiplies score up to 5x. A volatile orb or a long pause resets it.'**
  String get lumaWellHelpComboText;

  /// No description provided for @lumaWellCoachHint.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold a group of orbs'**
  String get lumaWellCoachHint;

  /// No description provided for @toolNameVoiceDistorter.
  ///
  /// In en, this message translates to:
  /// **'Voice Distorter'**
  String get toolNameVoiceDistorter;

  /// No description provided for @toolDescVoiceDistorter.
  ///
  /// In en, this message translates to:
  /// **'Record a voice clip and remix it with fun voice effects'**
  String get toolDescVoiceDistorter;

  /// No description provided for @voiceDistorterModeClip.
  ///
  /// In en, this message translates to:
  /// **'Clip'**
  String get voiceDistorterModeClip;

  /// No description provided for @voiceDistorterModeLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get voiceDistorterModeLive;

  /// No description provided for @voiceDistorterTapToRecord.
  ///
  /// In en, this message translates to:
  /// **'Tap to record'**
  String get voiceDistorterTapToRecord;

  /// No description provided for @voiceDistorterTapToStop.
  ///
  /// In en, this message translates to:
  /// **'Tap to stop'**
  String get voiceDistorterTapToStop;

  /// No description provided for @voiceDistorterHoldToTalk.
  ///
  /// In en, this message translates to:
  /// **'Hold to talk'**
  String get voiceDistorterHoldToTalk;

  /// No description provided for @voiceDistorterRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get voiceDistorterRecording;

  /// No description provided for @voiceDistorterNoClipHint.
  ///
  /// In en, this message translates to:
  /// **'Record a short clip, then try an effect below'**
  String get voiceDistorterNoClipHint;

  /// No description provided for @voiceDistorterPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get voiceDistorterPlay;

  /// No description provided for @voiceDistorterStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get voiceDistorterStop;

  /// No description provided for @voiceDistorterReRecord.
  ///
  /// In en, this message translates to:
  /// **'Re-record'**
  String get voiceDistorterReRecord;

  /// No description provided for @voiceDistorterClipTooShort.
  ///
  /// In en, this message translates to:
  /// **'Too short — hold the button while you talk'**
  String get voiceDistorterClipTooShort;

  /// No description provided for @voiceDistorterClipFailed.
  ///
  /// In en, this message translates to:
  /// **'The recording could not be loaded'**
  String get voiceDistorterClipFailed;

  /// No description provided for @voiceDistorterSaveClip.
  ///
  /// In en, this message translates to:
  /// **'Save clip'**
  String get voiceDistorterSaveClip;

  /// No description provided for @voiceDistorterExportFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Save as'**
  String get voiceDistorterExportFormatTitle;

  /// No description provided for @voiceDistorterFormatUncompressed.
  ///
  /// In en, this message translates to:
  /// **'Uncompressed, largest file'**
  String get voiceDistorterFormatUncompressed;

  /// No description provided for @voiceDistorterFormatCompressed.
  ///
  /// In en, this message translates to:
  /// **'Compressed, small file'**
  String get voiceDistorterFormatCompressed;

  /// No description provided for @voiceDistorterFormatLossless.
  ///
  /// In en, this message translates to:
  /// **'Lossless, compressed'**
  String get voiceDistorterFormatLossless;

  /// No description provided for @voiceDistorterExporting.
  ///
  /// In en, this message translates to:
  /// **'Rendering…'**
  String get voiceDistorterExporting;

  /// No description provided for @voiceDistorterExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not render the clip'**
  String get voiceDistorterExportFailed;

  /// No description provided for @voiceDistorterPresetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get voiceDistorterPresetsTitle;

  /// No description provided for @voiceDistorterCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get voiceDistorterCustomTitle;

  /// No description provided for @voiceDistorterPitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch'**
  String get voiceDistorterPitch;

  /// No description provided for @voiceDistorterFormant.
  ///
  /// In en, this message translates to:
  /// **'Formant'**
  String get voiceDistorterFormant;

  /// No description provided for @voiceDistorterRobot.
  ///
  /// In en, this message translates to:
  /// **'Robot'**
  String get voiceDistorterRobot;

  /// No description provided for @voiceDistorterEcho.
  ///
  /// In en, this message translates to:
  /// **'Echo'**
  String get voiceDistorterEcho;

  /// No description provided for @voiceDistorterReverb.
  ///
  /// In en, this message translates to:
  /// **'Reverb'**
  String get voiceDistorterReverb;

  /// No description provided for @voiceDistorterLofi.
  ///
  /// In en, this message translates to:
  /// **'Lo-Fi'**
  String get voiceDistorterLofi;

  /// No description provided for @voiceDistorterDistortion.
  ///
  /// In en, this message translates to:
  /// **'Distortion'**
  String get voiceDistorterDistortion;

  /// No description provided for @voiceDistorterSaveAsPreset.
  ///
  /// In en, this message translates to:
  /// **'Save as preset'**
  String get voiceDistorterSaveAsPreset;

  /// No description provided for @voiceDistorterSavePresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Save preset'**
  String get voiceDistorterSavePresetTitle;

  /// No description provided for @voiceDistorterPresetNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Preset name'**
  String get voiceDistorterPresetNameLabel;

  /// No description provided for @voiceDistorterDeletePresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete preset?'**
  String get voiceDistorterDeletePresetTitle;

  /// No description provided for @voiceDistorterDeletePresetMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This can\'t be undone.'**
  String voiceDistorterDeletePresetMessage(String name);

  /// No description provided for @voiceDistorterMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission denied'**
  String get voiceDistorterMicDenied;

  /// No description provided for @voiceDistorterMicUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Microphone unavailable'**
  String get voiceDistorterMicUnavailable;

  /// No description provided for @voiceDistorterPresetChipmunk.
  ///
  /// In en, this message translates to:
  /// **'Chipmunk'**
  String get voiceDistorterPresetChipmunk;

  /// No description provided for @voiceDistorterPresetHelium.
  ///
  /// In en, this message translates to:
  /// **'Helium'**
  String get voiceDistorterPresetHelium;

  /// No description provided for @voiceDistorterPresetDeepVoice.
  ///
  /// In en, this message translates to:
  /// **'Deep Voice'**
  String get voiceDistorterPresetDeepVoice;

  /// No description provided for @voiceDistorterPresetGiant.
  ///
  /// In en, this message translates to:
  /// **'Giant'**
  String get voiceDistorterPresetGiant;

  /// No description provided for @voiceDistorterPresetRobot.
  ///
  /// In en, this message translates to:
  /// **'Robot'**
  String get voiceDistorterPresetRobot;

  /// No description provided for @voiceDistorterPresetCyborg.
  ///
  /// In en, this message translates to:
  /// **'Cyborg'**
  String get voiceDistorterPresetCyborg;

  /// No description provided for @voiceDistorterPresetAlien.
  ///
  /// In en, this message translates to:
  /// **'Alien'**
  String get voiceDistorterPresetAlien;

  /// No description provided for @voiceDistorterPresetTelephone.
  ///
  /// In en, this message translates to:
  /// **'Telephone'**
  String get voiceDistorterPresetTelephone;

  /// No description provided for @voiceDistorterPresetRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get voiceDistorterPresetRadio;

  /// No description provided for @voiceDistorterPresetGhost.
  ///
  /// In en, this message translates to:
  /// **'Ghost'**
  String get voiceDistorterPresetGhost;

  /// No description provided for @voiceDistorterPresetMonster.
  ///
  /// In en, this message translates to:
  /// **'Monster'**
  String get voiceDistorterPresetMonster;

  /// No description provided for @voiceDistorterPresetDarkLord.
  ///
  /// In en, this message translates to:
  /// **'Dark Lord'**
  String get voiceDistorterPresetDarkLord;

  /// No description provided for @toolNameDepot.
  ///
  /// In en, this message translates to:
  /// **'Depot'**
  String get toolNameDepot;

  /// No description provided for @toolDescDepot.
  ///
  /// In en, this message translates to:
  /// **'Portfolio overview and broker PDF import for Parqet'**
  String get toolDescDepot;

  /// No description provided for @depotTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get depotTabOverview;

  /// No description provided for @depotTabAllocation.
  ///
  /// In en, this message translates to:
  /// **'Allocation'**
  String get depotTabAllocation;

  /// No description provided for @depotTabImport.
  ///
  /// In en, this message translates to:
  /// **'PDF Import'**
  String get depotTabImport;

  /// No description provided for @depotTabActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get depotTabActivities;

  /// No description provided for @depotTabWishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get depotTabWishlist;

  /// No description provided for @depotWishlistAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to wishlist'**
  String get depotWishlistAddTitle;

  /// No description provided for @depotWishlistAdd.
  ///
  /// In en, this message translates to:
  /// **'Add security'**
  String get depotWishlistAdd;

  /// No description provided for @depotWishlistRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh quotes'**
  String get depotWishlistRefresh;

  /// No description provided for @depotWishlistCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy wishlist as image'**
  String get depotWishlistCopy;

  /// No description provided for @depotWishlistCopied.
  ///
  /// In en, this message translates to:
  /// **'Wishlist copied to clipboard'**
  String get depotWishlistCopied;

  /// No description provided for @depotWishlistCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy wishlist to clipboard'**
  String get depotWishlistCopyFailed;

  /// No description provided for @depotWishlistSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, ticker or ISIN'**
  String get depotWishlistSearchHint;

  /// No description provided for @depotWishlistShowEuro.
  ///
  /// In en, this message translates to:
  /// **'Show prices in euros'**
  String get depotWishlistShowEuro;

  /// No description provided for @depotWishlistEuroSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Converted prices are estimates (≈).'**
  String get depotWishlistEuroSwitchHint;

  /// No description provided for @depotWishlistLinkIsin.
  ///
  /// In en, this message translates to:
  /// **'Add ISIN to existing entry'**
  String get depotWishlistLinkIsin;

  /// No description provided for @depotWishlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty'**
  String get depotWishlistEmpty;

  /// No description provided for @depotWishlistEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Follow stocks, ETFs and crypto without adding them to your portfolio.'**
  String get depotWishlistEmptyHint;

  /// No description provided for @depotWishlistNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching securities.'**
  String get depotWishlistNoResults;

  /// No description provided for @depotWishlistSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search failed. Check your connection.'**
  String get depotWishlistSearchFailed;

  /// No description provided for @depotWishlistLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the wishlist. Reopen the app to try again.'**
  String get depotWishlistLoadFailed;

  /// No description provided for @depotWishlistAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not add this security. Check your connection and try again.'**
  String get depotWishlistAddFailed;

  /// No description provided for @depotWishlistAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'On wishlist'**
  String get depotWishlistAlreadyAdded;

  /// No description provided for @depotWishlistRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist'**
  String get depotWishlistRemove;

  /// No description provided for @depotWishlistRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove this security.'**
  String get depotWishlistRemoveFailed;

  /// No description provided for @depotWishlistQuoteFailed.
  ///
  /// In en, this message translates to:
  /// **'Quote unavailable'**
  String get depotWishlistQuoteFailed;

  /// No description provided for @depotWishlistPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get depotWishlistPrice;

  /// No description provided for @depotWishlistOriginalPrice.
  ///
  /// In en, this message translates to:
  /// **'Listing price'**
  String get depotWishlistOriginalPrice;

  /// No description provided for @depotWishlistEuroPrice.
  ///
  /// In en, this message translates to:
  /// **'Approx. price in EUR'**
  String get depotWishlistEuroPrice;

  /// No description provided for @depotWishlistNativeHistory.
  ///
  /// In en, this message translates to:
  /// **'Chart and returns use the listing currency'**
  String get depotWishlistNativeHistory;

  /// No description provided for @depotWishlistHistoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading price history…'**
  String get depotWishlistHistoryLoading;

  /// No description provided for @depotWishlistHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price history unavailable.'**
  String get depotWishlistHistoryUnavailable;

  /// No description provided for @depotHoldingDayTrend.
  ///
  /// In en, this message translates to:
  /// **'Last 24 hours · Yahoo {symbol} · {currency}'**
  String depotHoldingDayTrend(String symbol, String currency);

  /// No description provided for @depotWishlistFxNote.
  ///
  /// In en, this message translates to:
  /// **'EUR price uses the latest exchange rate. Historical prices and returns are in the listing currency.'**
  String get depotWishlistFxNote;

  /// No description provided for @depotWishlistFxUnavailable.
  ///
  /// In en, this message translates to:
  /// **'EUR exchange rate unavailable; showing the listing currency.'**
  String get depotWishlistFxUnavailable;

  /// No description provided for @depotWishlistToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get depotWishlistToday;

  /// No description provided for @depotWishlistAddedPrice.
  ///
  /// In en, this message translates to:
  /// **'Price when added'**
  String get depotWishlistAddedPrice;

  /// No description provided for @depotWishlistAddedOn.
  ///
  /// In en, this message translates to:
  /// **'Added on'**
  String get depotWishlistAddedOn;

  /// No description provided for @depotWishlistSinceAdded.
  ///
  /// In en, this message translates to:
  /// **'Since added'**
  String get depotWishlistSinceAdded;

  /// No description provided for @depotWishlistDayRange.
  ///
  /// In en, this message translates to:
  /// **'Day range'**
  String get depotWishlistDayRange;

  /// No description provided for @depotWishlistYearRange.
  ///
  /// In en, this message translates to:
  /// **'52-week range'**
  String get depotWishlistYearRange;

  /// No description provided for @depotWishlistChart.
  ///
  /// In en, this message translates to:
  /// **'Price, last 12 months'**
  String get depotWishlistChart;

  /// No description provided for @depotWishlistRange1m.
  ///
  /// In en, this message translates to:
  /// **'1 month'**
  String get depotWishlistRange1m;

  /// No description provided for @depotWishlistRange6m.
  ///
  /// In en, this message translates to:
  /// **'6 months'**
  String get depotWishlistRange6m;

  /// No description provided for @depotWishlistRange1y.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get depotWishlistRange1y;

  /// No description provided for @depotConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Parqet'**
  String get depotConnectTitle;

  /// No description provided for @depotConnectBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Parqet account to mirror your portfolios, holdings and activities on this device.'**
  String get depotConnectBody;

  /// No description provided for @depotConnectAction.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get depotConnectAction;

  /// No description provided for @depotNoDataYet.
  ///
  /// In en, this message translates to:
  /// **'No data synced yet'**
  String get depotNoDataYet;

  /// No description provided for @depotAllPortfolios.
  ///
  /// In en, this message translates to:
  /// **'All portfolios'**
  String get depotAllPortfolios;

  /// No description provided for @depotLastSync.
  ///
  /// In en, this message translates to:
  /// **'Synced {time}'**
  String depotLastSync(String time);

  /// No description provided for @depotNeverSynced.
  ///
  /// In en, this message translates to:
  /// **'Never synced'**
  String get depotNeverSynced;

  /// No description provided for @depotSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get depotSyncNow;

  /// No description provided for @depotWorkSyncText.
  ///
  /// In en, this message translates to:
  /// **'Syncing with Parqet…'**
  String get depotWorkSyncText;

  /// No description provided for @depotWorkAllocationText.
  ///
  /// In en, this message translates to:
  /// **'Loading allocation data…'**
  String get depotWorkAllocationText;

  /// No description provided for @depotSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Parqet connection'**
  String get depotSettingsTitle;

  /// No description provided for @depotSettingsSectionParqet.
  ///
  /// In en, this message translates to:
  /// **'Parqet integration'**
  String get depotSettingsSectionParqet;

  /// No description provided for @depotSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Create a private integration with read and write access in the Parqet developer console (write is used to upload imported PDFs), register the redirect URL below and paste its client ID here.'**
  String get depotSettingsIntro;

  /// No description provided for @depotSettingsOpenConsole.
  ///
  /// In en, this message translates to:
  /// **'Open developer console'**
  String get depotSettingsOpenConsole;

  /// No description provided for @depotSettingsClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get depotSettingsClientId;

  /// No description provided for @depotSettingsRedirectUri.
  ///
  /// In en, this message translates to:
  /// **'Redirect URL'**
  String get depotSettingsRedirectUri;

  /// No description provided for @depotSettingsCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get depotSettingsCopied;

  /// No description provided for @depotSettingsConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect with Parqet'**
  String get depotSettingsConnect;

  /// No description provided for @depotSettingsReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get depotSettingsReconnect;

  /// No description provided for @depotSettingsConnecting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the browser login…'**
  String get depotSettingsConnecting;

  /// No description provided for @depotSettingsDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get depotSettingsDisconnect;

  /// No description provided for @depotSettingsDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove the Parqet login? Synced data stays on this device as an offline copy.'**
  String get depotSettingsDisconnectConfirm;

  /// No description provided for @depotSettingsConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get depotSettingsConnected;

  /// No description provided for @depotSettingsNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get depotSettingsNotConnected;

  /// No description provided for @depotSettingsGrantedAccess.
  ///
  /// In en, this message translates to:
  /// **'Granted access'**
  String get depotSettingsGrantedAccess;

  /// No description provided for @depotSettingsAccessReadWrite.
  ///
  /// In en, this message translates to:
  /// **'Read and write'**
  String get depotSettingsAccessReadWrite;

  /// No description provided for @depotSettingsAccessReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read only - reconnect to allow uploads'**
  String get depotSettingsAccessReadOnly;

  /// No description provided for @depotSettingsSectionSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get depotSettingsSectionSync;

  /// No description provided for @depotExportSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get depotExportSection;

  /// No description provided for @depotExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export all data'**
  String get depotExportTitle;

  /// No description provided for @depotExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All synced tables as a SQLite database and CSV files in one ZIP, usable without Parqet'**
  String get depotExportSubtitle;

  /// No description provided for @depotExportDone.
  ///
  /// In en, this message translates to:
  /// **'Data exported'**
  String get depotExportDone;

  /// No description provided for @depotClearDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete local data'**
  String get depotClearDataTitle;

  /// No description provided for @depotClearDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes all synced depot data from this device. The wishlist and the Parqet login stay'**
  String get depotClearDataSubtitle;

  /// No description provided for @depotClearDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all depot data on this device, including positions, transactions, dividends, logos and allocation data? This cannot be undone. Export the data first if you want to keep a copy. While connected, the next sync downloads everything from Parqet again.'**
  String get depotClearDataConfirm;

  /// No description provided for @depotClearDataAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get depotClearDataAction;

  /// No description provided for @depotClearDataDone.
  ///
  /// In en, this message translates to:
  /// **'Local data deleted'**
  String get depotClearDataDone;

  /// No description provided for @depotReportPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF report'**
  String get depotReportPdf;

  /// No description provided for @depotReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the PDF report'**
  String get depotReportFailed;

  /// No description provided for @depotReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio report'**
  String get depotReportTitle;

  /// No description provided for @depotReportCreated.
  ///
  /// In en, this message translates to:
  /// **'Created {time}'**
  String depotReportCreated(String time);

  /// No description provided for @depotReportWithSold.
  ///
  /// In en, this message translates to:
  /// **'incl. sold'**
  String get depotReportWithSold;

  /// No description provided for @depotReportSorted.
  ///
  /// In en, this message translates to:
  /// **'sorted by {sort}'**
  String depotReportSorted(String sort);

  /// No description provided for @depotMoversTitle.
  ///
  /// In en, this message translates to:
  /// **'Biggest movers ({period})'**
  String depotMoversTitle(String period);

  /// No description provided for @depotMoversCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy as image'**
  String get depotMoversCopy;

  /// No description provided for @depotMoversCopied.
  ///
  /// In en, this message translates to:
  /// **'Movers copied to clipboard'**
  String get depotMoversCopied;

  /// No description provided for @depotMoversCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy movers to clipboard'**
  String get depotMoversCopyFailed;

  /// No description provided for @depotReportHoldings.
  ///
  /// In en, this message translates to:
  /// **'Holdings ({count}) · {period}'**
  String depotReportHoldings(int count, String period);

  /// No description provided for @depotReportDetails.
  ///
  /// In en, this message translates to:
  /// **'All-time figures per holding'**
  String get depotReportDetails;

  /// No description provided for @depotReportColHolding.
  ///
  /// In en, this message translates to:
  /// **'Holding'**
  String get depotReportColHolding;

  /// No description provided for @depotReportColPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get depotReportColPrice;

  /// No description provided for @depotReportColUnrealized.
  ///
  /// In en, this message translates to:
  /// **'Unrealized'**
  String get depotReportColUnrealized;

  /// No description provided for @depotReportColRealized.
  ///
  /// In en, this message translates to:
  /// **'Realized'**
  String get depotReportColRealized;

  /// No description provided for @depotReportColSince.
  ///
  /// In en, this message translates to:
  /// **'Since'**
  String get depotReportColSince;

  /// No description provided for @depotReportTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get depotReportTotal;

  /// No description provided for @depotReportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Figures from Parqet as of the last sync, in the portfolio currency. Gain and return per holding cover the selected period; the all-time table covers the whole history. Not investment advice.'**
  String get depotReportDisclaimer;

  /// No description provided for @depotReportPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String depotReportPage(int page, int pages);

  /// No description provided for @depotLogosTitle.
  ///
  /// In en, this message translates to:
  /// **'Holding logos'**
  String get depotLogosTitle;

  /// No description provided for @depotLogosDescription.
  ///
  /// In en, this message translates to:
  /// **'Download Parqet logos for offline use. Scrolling never fetches images; sync does so only with automatic download on.'**
  String get depotLogosDescription;

  /// No description provided for @depotLogosDownload.
  ///
  /// In en, this message translates to:
  /// **'Download missing logos'**
  String get depotLogosDownload;

  /// No description provided for @depotLogosAuto.
  ///
  /// In en, this message translates to:
  /// **'Download new logos automatically'**
  String get depotLogosAuto;

  /// No description provided for @depotLogosAutoDescription.
  ///
  /// In en, this message translates to:
  /// **'After each sync, fetch the logos of positions that have none yet.'**
  String get depotLogosAutoDescription;

  /// No description provided for @depotLogosCached.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 logo saved on this device} other{{count} logos saved on this device}}'**
  String depotLogosCached(int count);

  /// No description provided for @depotLogosProgress.
  ///
  /// In en, this message translates to:
  /// **'Processed {completed} of {total}'**
  String depotLogosProgress(int completed, int total);

  /// No description provided for @depotLogosFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} logos could not be downloaded. Tap to retry missing logos.'**
  String depotLogosFailed(int count);

  /// No description provided for @depotLogosCacheError.
  ///
  /// In en, this message translates to:
  /// **'Could not read or save the logo cache. Tap to retry.'**
  String get depotLogosCacheError;

  /// No description provided for @depotSyncAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync all data again'**
  String get depotSyncAllTitle;

  /// No description provided for @depotSyncAllSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Re-read every activity from Parqet, for example after deleting bookings there'**
  String get depotSyncAllSubtitle;

  /// No description provided for @depotSettingsBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background sync'**
  String get depotSettingsBackgroundTitle;

  /// No description provided for @depotSettingsBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pull portfolio values from Parqet while the app is closed'**
  String get depotSettingsBackgroundSubtitle;

  /// No description provided for @depotLoginBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'Parqet connected'**
  String get depotLoginBrowserTitle;

  /// No description provided for @depotLoginInAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect with Parqet'**
  String get depotLoginInAppTitle;

  /// No description provided for @depotLoginBrowserBody.
  ///
  /// In en, this message translates to:
  /// **'You can close this tab and return to ToolLab.'**
  String get depotLoginBrowserBody;

  /// No description provided for @depotSettingsClientIdRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the integration\'s client ID first.'**
  String get depotSettingsClientIdRequired;

  /// No description provided for @depotParqetPairClientTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your Parqet client ID'**
  String get depotParqetPairClientTitle;

  /// No description provided for @depotParqetPairReceive.
  ///
  /// In en, this message translates to:
  /// **'Log in from your phone'**
  String get depotParqetPairReceive;

  /// No description provided for @depotParqetPairReceiveHint.
  ///
  /// In en, this message translates to:
  /// **'On your phone, open ToolLab › Depot › Parqet connection › Send login to a TV, then scan this code. Both devices must be on the same network.'**
  String get depotParqetPairReceiveHint;

  /// No description provided for @depotParqetPairNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'This device has no network address to receive the login on.'**
  String get depotParqetPairNoNetwork;

  /// No description provided for @depotParqetPairFailed.
  ///
  /// In en, this message translates to:
  /// **'The phone\'s login could not be completed. Close this and try again.'**
  String get depotParqetPairFailed;

  /// No description provided for @depotParqetPairSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send login to a TV'**
  String get depotParqetPairSendTitle;

  /// No description provided for @depotParqetPairSendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the code a TV shows under Log in from your phone'**
  String get depotParqetPairSendSubtitle;

  /// No description provided for @depotParqetPairSendHint.
  ///
  /// In en, this message translates to:
  /// **'Scan the code on the TV, then enter your Parqet integration\'s client ID and sign in. The response is encrypted over your local network.'**
  String get depotParqetPairSendHint;

  /// No description provided for @depotParqetPairInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'This is not a Parqet login code.'**
  String get depotParqetPairInvalidCode;

  /// No description provided for @depotParqetPairSent.
  ///
  /// In en, this message translates to:
  /// **'Login sent to the TV'**
  String get depotParqetPairSent;

  /// No description provided for @depotParqetPairSendFailed.
  ///
  /// In en, this message translates to:
  /// **'The TV could not be reached. Check that both devices are on the same network.'**
  String get depotParqetPairSendFailed;

  /// No description provided for @depotKpiValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get depotKpiValue;

  /// No description provided for @depotKpiNetInvested.
  ///
  /// In en, this message translates to:
  /// **'Net invested'**
  String get depotKpiNetInvested;

  /// No description provided for @depotKpiOnNetInvested.
  ///
  /// In en, this message translates to:
  /// **'{percent} on net invested'**
  String depotKpiOnNetInvested(String percent);

  /// No description provided for @depotKpiCostBasis.
  ///
  /// In en, this message translates to:
  /// **'Cost basis {amount}'**
  String depotKpiCostBasis(String amount);

  /// No description provided for @depotKpiInvestedInfo.
  ///
  /// In en, this message translates to:
  /// **'Net invested: everything bought minus all sale proceeds, so the money of your own still in the depot. Realized gains are already taken out.\n\nCost basis: purchase cost of the positions held now, as Parqet shows it. It still contains gains from sales that were reinvested.'**
  String get depotKpiInvestedInfo;

  /// No description provided for @depotKpiTotalGain.
  ///
  /// In en, this message translates to:
  /// **'Total gain'**
  String get depotKpiTotalGain;

  /// No description provided for @depotKpiUnrealized.
  ///
  /// In en, this message translates to:
  /// **'Unrealized return'**
  String get depotKpiUnrealized;

  /// No description provided for @depotKpiRealized.
  ///
  /// In en, this message translates to:
  /// **'Realized gains'**
  String get depotKpiRealized;

  /// No description provided for @depotKpiDividends.
  ///
  /// In en, this message translates to:
  /// **'Dividends'**
  String get depotKpiDividends;

  /// No description provided for @depotKpiXirr.
  ///
  /// In en, this message translates to:
  /// **'IRR (p.a.)'**
  String get depotKpiXirr;

  /// No description provided for @depotKpiTtwror.
  ///
  /// In en, this message translates to:
  /// **'TTWROR'**
  String get depotKpiTtwror;

  /// No description provided for @depotKpiCosts.
  ///
  /// In en, this message translates to:
  /// **'Fees & taxes'**
  String get depotKpiCosts;

  /// No description provided for @depotKpiTtwrorDetail.
  ///
  /// In en, this message translates to:
  /// **'TTWROR {percent}'**
  String depotKpiTtwrorDetail(String percent);

  /// No description provided for @depotKpiValueInfo.
  ///
  /// In en, this message translates to:
  /// **'Market value of all open positions at the end of the selected period.'**
  String get depotKpiValueInfo;

  /// No description provided for @depotKpiTotalGainInfo.
  ///
  /// In en, this message translates to:
  /// **'Price gains of the open positions, realized gains from sales and dividends in the selected period, after fees and taxes. The line below relates it to the net invested money.'**
  String get depotKpiTotalGainInfo;

  /// No description provided for @depotKpiUnrealizedInfo.
  ///
  /// In en, this message translates to:
  /// **'Price gain of the positions you still hold in the selected period, as percent and in money below. It only becomes realized when you sell.'**
  String get depotKpiUnrealizedInfo;

  /// No description provided for @depotKpiReturnInfo.
  ///
  /// In en, this message translates to:
  /// **'IRR (internal rate of return, p.a.): your personal yearly return. It counts when and how much money you paid in or took out, like the interest rate of a savings account would.\n\nTTWROR (true time-weighted rate of return): the return of the selected period with all deposits and withdrawals taken out. It only measures how well the holdings did and compares with funds and indices.'**
  String get depotKpiReturnInfo;

  /// No description provided for @depotKpiRealizedInfo.
  ///
  /// In en, this message translates to:
  /// **'Gains and losses from sales in the selected period, after fees and taxes.'**
  String get depotKpiRealizedInfo;

  /// No description provided for @depotKpiDividendsInfo.
  ///
  /// In en, this message translates to:
  /// **'Dividends and interest paid out in the selected period, after taxes.'**
  String get depotKpiDividendsInfo;

  /// No description provided for @depotKpiCostsInfo.
  ///
  /// In en, this message translates to:
  /// **'Order fees and taxes paid in the selected period.'**
  String get depotKpiCostsInfo;

  /// No description provided for @depotChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio value'**
  String get depotChartTitle;

  /// No description provided for @depotChartValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get depotChartValue;

  /// No description provided for @depotChartInvested.
  ///
  /// In en, this message translates to:
  /// **'Net invested'**
  String get depotChartInvested;

  /// No description provided for @depotChartChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get depotChartChange;

  /// No description provided for @depotChartGain.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get depotChartGain;

  /// No description provided for @depotDetailSector.
  ///
  /// In en, this message translates to:
  /// **'Sector'**
  String get depotDetailSector;

  /// No description provided for @depotDetailIndustry.
  ///
  /// In en, this message translates to:
  /// **'Industry'**
  String get depotDetailIndustry;

  /// No description provided for @depotDetailCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get depotDetailCountry;

  /// No description provided for @depotDetailDividendYield.
  ///
  /// In en, this message translates to:
  /// **'Expected dividend yield'**
  String get depotDetailDividendYield;

  /// No description provided for @depotDetailDividendFrequency.
  ///
  /// In en, this message translates to:
  /// **'Payout frequency'**
  String get depotDetailDividendFrequency;

  /// No description provided for @depotDetailNextExDate.
  ///
  /// In en, this message translates to:
  /// **'Next ex-date'**
  String get depotDetailNextExDate;

  /// No description provided for @depotDetailNextPayDate.
  ///
  /// In en, this message translates to:
  /// **'Next pay date'**
  String get depotDetailNextPayDate;

  /// No description provided for @depotRangeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get depotRangeToday;

  /// No description provided for @depotRange7d.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get depotRange7d;

  /// No description provided for @depotRange1m.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get depotRange1m;

  /// No description provided for @depotRange3m.
  ///
  /// In en, this message translates to:
  /// **'3M'**
  String get depotRange3m;

  /// No description provided for @depotRangeYtd.
  ///
  /// In en, this message translates to:
  /// **'YTD'**
  String get depotRangeYtd;

  /// No description provided for @depotRange1y.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get depotRange1y;

  /// No description provided for @depotRange3y.
  ///
  /// In en, this message translates to:
  /// **'3Y'**
  String get depotRange3y;

  /// No description provided for @depotRangeMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get depotRangeMax;

  /// No description provided for @depotAllocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Allocation'**
  String get depotAllocationTitle;

  /// No description provided for @depotAllocationRefresh.
  ///
  /// In en, this message translates to:
  /// **'Update missing allocation data'**
  String get depotAllocationRefresh;

  /// No description provided for @depotAllocationByRegion.
  ///
  /// In en, this message translates to:
  /// **'By region'**
  String get depotAllocationByRegion;

  /// No description provided for @depotAllocationUsdExposure.
  ///
  /// In en, this message translates to:
  /// **'≈ {share} in USD · a 10 % weaker dollar ≈ {loss}'**
  String depotAllocationUsdExposure(String share, String loss);

  /// No description provided for @depotAllocationBySector.
  ///
  /// In en, this message translates to:
  /// **'By sector'**
  String get depotAllocationBySector;

  /// No description provided for @depotAllocationByIndustry.
  ///
  /// In en, this message translates to:
  /// **'By industry'**
  String get depotAllocationByIndustry;

  /// No description provided for @depotAllocationPositions.
  ///
  /// In en, this message translates to:
  /// **'Weight by position'**
  String get depotAllocationPositions;

  /// No description provided for @depotAllocationUnclassified.
  ///
  /// In en, this message translates to:
  /// **'Unclassified'**
  String get depotAllocationUnclassified;

  /// No description provided for @depotAllocationOtherIndustries.
  ///
  /// In en, this message translates to:
  /// **'Other industries'**
  String get depotAllocationOtherIndustries;

  /// No description provided for @depotAllocationFundRest.
  ///
  /// In en, this message translates to:
  /// **'ETFs & funds (other holdings)'**
  String get depotAllocationFundRest;

  /// No description provided for @depotAllocationEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no open positions to break down.'**
  String get depotAllocationEmpty;

  /// No description provided for @depotRegionNorthAmerica.
  ///
  /// In en, this message translates to:
  /// **'North America'**
  String get depotRegionNorthAmerica;

  /// No description provided for @depotRegionSouthAmerica.
  ///
  /// In en, this message translates to:
  /// **'South America'**
  String get depotRegionSouthAmerica;

  /// No description provided for @depotRegionEurope.
  ///
  /// In en, this message translates to:
  /// **'Europe'**
  String get depotRegionEurope;

  /// No description provided for @depotRegionAsia.
  ///
  /// In en, this message translates to:
  /// **'Asia'**
  String get depotRegionAsia;

  /// No description provided for @depotRegionOceania.
  ///
  /// In en, this message translates to:
  /// **'Oceania'**
  String get depotRegionOceania;

  /// No description provided for @depotRegionAfrica.
  ///
  /// In en, this message translates to:
  /// **'Africa'**
  String get depotRegionAfrica;

  /// No description provided for @depotRegionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get depotRegionOther;

  /// No description provided for @depotSectorTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get depotSectorTechnology;

  /// No description provided for @depotSectorFinancialServices.
  ///
  /// In en, this message translates to:
  /// **'Financial Services'**
  String get depotSectorFinancialServices;

  /// No description provided for @depotSectorConsumerCyclical.
  ///
  /// In en, this message translates to:
  /// **'Consumer Cyclical'**
  String get depotSectorConsumerCyclical;

  /// No description provided for @depotSectorConsumerDefensive.
  ///
  /// In en, this message translates to:
  /// **'Consumer Defensive'**
  String get depotSectorConsumerDefensive;

  /// No description provided for @depotSectorHealthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get depotSectorHealthcare;

  /// No description provided for @depotSectorIndustrials.
  ///
  /// In en, this message translates to:
  /// **'Industrials'**
  String get depotSectorIndustrials;

  /// No description provided for @depotSectorEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get depotSectorEnergy;

  /// No description provided for @depotSectorBasicMaterials.
  ///
  /// In en, this message translates to:
  /// **'Basic Materials'**
  String get depotSectorBasicMaterials;

  /// No description provided for @depotSectorCommunicationServices.
  ///
  /// In en, this message translates to:
  /// **'Communication Services'**
  String get depotSectorCommunicationServices;

  /// No description provided for @depotSectorUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get depotSectorUtilities;

  /// No description provided for @depotSectorRealEstate.
  ///
  /// In en, this message translates to:
  /// **'Real Estate'**
  String get depotSectorRealEstate;

  /// No description provided for @depotSectorConsumerGoods.
  ///
  /// In en, this message translates to:
  /// **'Consumer Goods'**
  String get depotSectorConsumerGoods;

  /// No description provided for @depotXRayTitle.
  ///
  /// In en, this message translates to:
  /// **'X-Ray'**
  String get depotXRayTitle;

  /// No description provided for @depotXRayNote.
  ///
  /// In en, this message translates to:
  /// **'Direct stocks plus the top holdings of your ETFs and funds, weighted by position value.'**
  String get depotXRayNote;

  /// No description provided for @depotXRayDirect.
  ///
  /// In en, this message translates to:
  /// **'Held directly'**
  String get depotXRayDirect;

  /// No description provided for @depotXRayFundShare.
  ///
  /// In en, this message translates to:
  /// **'{percent} of fund'**
  String depotXRayFundShare(String percent);

  /// No description provided for @depotXRaySources.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{via 1 position} other{via {count} positions}}'**
  String depotXRaySources(int count);

  /// No description provided for @depotXRayUncovered.
  ///
  /// In en, this message translates to:
  /// **'Other fund holdings'**
  String get depotXRayUncovered;

  /// No description provided for @depotXRayShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String depotXRayShowAll(int count);

  /// No description provided for @depotXRayShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get depotXRayShowLess;

  /// No description provided for @depotFundCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Running costs'**
  String get depotFundCostTitle;

  /// No description provided for @depotFundCostNav.
  ///
  /// In en, this message translates to:
  /// **'Costs'**
  String get depotFundCostNav;

  /// No description provided for @depotFundCostFundRatio.
  ///
  /// In en, this message translates to:
  /// **'Avg. TER funds'**
  String get depotFundCostFundRatio;

  /// No description provided for @depotFundCostDepotRatio.
  ///
  /// In en, this message translates to:
  /// **'Avg. TER depot'**
  String get depotFundCostDepotRatio;

  /// No description provided for @depotFundCostYearly.
  ///
  /// In en, this message translates to:
  /// **'Costs per year'**
  String get depotFundCostYearly;

  /// No description provided for @depotFundCostMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 fund without a TER: {names}} other{{count} funds without a TER: {names}}}'**
  String depotFundCostMissing(int count, String names);

  /// No description provided for @depotDetailExpenseRatio.
  ///
  /// In en, this message translates to:
  /// **'TER'**
  String get depotDetailExpenseRatio;

  /// No description provided for @depotDetailExpenseRatioValue.
  ///
  /// In en, this message translates to:
  /// **'{ratio} · ≈ {cost} per year'**
  String depotDetailExpenseRatioValue(String ratio, String cost);

  /// No description provided for @depotOverlapTitle.
  ///
  /// In en, this message translates to:
  /// **'ETF overlap'**
  String get depotOverlapTitle;

  /// No description provided for @depotOverlapNote.
  ///
  /// In en, this message translates to:
  /// **'How much your ETFs and funds hold the same companies. Tap a pair for the shared holdings.'**
  String get depotOverlapNote;

  /// No description provided for @depotOverlapShared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No shared holdings} =1{1 shared holding} other{{count} shared holdings}}'**
  String depotOverlapShared(int count);

  /// No description provided for @depotOverlapLevelLow.
  ///
  /// In en, this message translates to:
  /// **'Low overlap'**
  String get depotOverlapLevelLow;

  /// No description provided for @depotOverlapLevelModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate overlap'**
  String get depotOverlapLevelModerate;

  /// No description provided for @depotOverlapLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High overlap'**
  String get depotOverlapLevelHigh;

  /// No description provided for @depotOverlapCoverage.
  ///
  /// In en, this message translates to:
  /// **'Top holdings cover {percent} of the fund'**
  String depotOverlapCoverage(String percent);

  /// No description provided for @depotOverlapLowerBound.
  ///
  /// In en, this message translates to:
  /// **'Only the published top holdings are compared, so the real overlap is usually higher.'**
  String get depotOverlapLowerBound;

  /// No description provided for @depotOverlapNone.
  ///
  /// In en, this message translates to:
  /// **'These funds share none of their published top holdings.'**
  String get depotOverlapNone;

  /// No description provided for @depotOverlapHeldDirectly.
  ///
  /// In en, this message translates to:
  /// **'Also held directly'**
  String get depotOverlapHeldDirectly;

  /// No description provided for @depotAllocationDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Allocation data'**
  String get depotAllocationDataTitle;

  /// No description provided for @depotAllocationDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Sector, region and ETF holdings are stored on this device. Refresh only fetches new or incomplete positions.'**
  String get depotAllocationDataDescription;

  /// No description provided for @depotAllocationDataReload.
  ///
  /// In en, this message translates to:
  /// **'Reload all allocation data'**
  String get depotAllocationDataReload;

  /// No description provided for @depotAllocationDataCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} positions classified'**
  String depotAllocationDataCount(int count, int total);

  /// No description provided for @depotAllocationDataFetching.
  ///
  /// In en, this message translates to:
  /// **'Fetching allocation data…'**
  String get depotAllocationDataFetching;

  /// No description provided for @depotIncomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividends & interest (12 months)'**
  String get depotIncomeTitle;

  /// No description provided for @depotIncomeTotal.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}'**
  String depotIncomeTotal(String amount);

  /// No description provided for @depotIncomeMedian.
  ///
  /// In en, this message translates to:
  /// **'Median {amount}'**
  String depotIncomeMedian(String amount);

  /// No description provided for @depotIncomeAverage.
  ///
  /// In en, this message translates to:
  /// **'Avg. {amount}'**
  String depotIncomeAverage(String amount);

  /// No description provided for @depotHoldingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Holdings ({count})'**
  String depotHoldingsTitle(int count);

  /// No description provided for @depotHoldingsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search name or ISIN'**
  String get depotHoldingsSearch;

  /// No description provided for @depotHoldingsShowSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get depotHoldingsShowSold;

  /// No description provided for @depotHoldingsSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get depotHoldingsSort;

  /// No description provided for @depotHoldingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No holdings match the filter'**
  String get depotHoldingsEmpty;

  /// No description provided for @depotHoldingShares.
  ///
  /// In en, this message translates to:
  /// **'{shares} shares'**
  String depotHoldingShares(String shares);

  /// No description provided for @depotHoldingSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get depotHoldingSold;

  /// No description provided for @depotHoldingMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get depotHoldingMoveUp;

  /// No description provided for @depotHoldingMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get depotHoldingMoveDown;

  /// No description provided for @depotSortValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get depotSortValue;

  /// No description provided for @depotSortGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get depotSortGain;

  /// No description provided for @depotSortGainPercent.
  ///
  /// In en, this message translates to:
  /// **'Return %'**
  String get depotSortGainPercent;

  /// No description provided for @depotSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get depotSortName;

  /// No description provided for @depotSortCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get depotSortCustom;

  /// No description provided for @depotKindStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get depotKindStock;

  /// No description provided for @depotKindStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get depotKindStocks;

  /// No description provided for @depotKindPartDividend.
  ///
  /// In en, this message translates to:
  /// **'With dividend'**
  String get depotKindPartDividend;

  /// No description provided for @depotKindPartNoDividend.
  ///
  /// In en, this message translates to:
  /// **'No dividend'**
  String get depotKindPartNoDividend;

  /// No description provided for @depotKindPartDistributing.
  ///
  /// In en, this message translates to:
  /// **'Distributing'**
  String get depotKindPartDistributing;

  /// No description provided for @depotKindPartAccumulating.
  ///
  /// In en, this message translates to:
  /// **'Accumulating'**
  String get depotKindPartAccumulating;

  /// No description provided for @depotKindEtf.
  ///
  /// In en, this message translates to:
  /// **'ETF'**
  String get depotKindEtf;

  /// No description provided for @depotKindEtfs.
  ///
  /// In en, this message translates to:
  /// **'ETFs'**
  String get depotKindEtfs;

  /// No description provided for @depotKindEtc.
  ///
  /// In en, this message translates to:
  /// **'ETC'**
  String get depotKindEtc;

  /// No description provided for @depotKindEtcs.
  ///
  /// In en, this message translates to:
  /// **'ETCs'**
  String get depotKindEtcs;

  /// No description provided for @depotKindFund.
  ///
  /// In en, this message translates to:
  /// **'Fund'**
  String get depotKindFund;

  /// No description provided for @depotKindFunds.
  ///
  /// In en, this message translates to:
  /// **'Funds'**
  String get depotKindFunds;

  /// No description provided for @depotKindBond.
  ///
  /// In en, this message translates to:
  /// **'Bond'**
  String get depotKindBond;

  /// No description provided for @depotKindBonds.
  ///
  /// In en, this message translates to:
  /// **'Bonds'**
  String get depotKindBonds;

  /// No description provided for @depotDetailNominal.
  ///
  /// In en, this message translates to:
  /// **'Nominal'**
  String get depotDetailNominal;

  /// No description provided for @depotDetailBondPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Ø purchase price per 100 nominal'**
  String get depotDetailBondPurchasePrice;

  /// No description provided for @depotDetailBondPrice.
  ///
  /// In en, this message translates to:
  /// **'Price per 100 nominal'**
  String get depotDetailBondPrice;

  /// No description provided for @depotDetailCoupon.
  ///
  /// In en, this message translates to:
  /// **'Coupon'**
  String get depotDetailCoupon;

  /// No description provided for @depotDetailMaturity.
  ///
  /// In en, this message translates to:
  /// **'Maturity'**
  String get depotDetailMaturity;

  /// No description provided for @depotDetailCoupons.
  ///
  /// In en, this message translates to:
  /// **'Coupons (total)'**
  String get depotDetailCoupons;

  /// No description provided for @depotDetailIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issuer'**
  String get depotDetailIssuer;

  /// No description provided for @depotDetailUnderlying.
  ///
  /// In en, this message translates to:
  /// **'Underlying'**
  String get depotDetailUnderlying;

  /// No description provided for @depotDetailSettlement.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get depotDetailSettlement;

  /// No description provided for @depotDetailSettlementPhysical.
  ///
  /// In en, this message translates to:
  /// **'Physical'**
  String get depotDetailSettlementPhysical;

  /// No description provided for @depotDetailSettlementCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get depotDetailSettlementCash;

  /// No description provided for @depotDetailTerm.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get depotDetailTerm;

  /// No description provided for @depotDetailOpenEnded.
  ///
  /// In en, this message translates to:
  /// **'Open-ended'**
  String get depotDetailOpenEnded;

  /// No description provided for @depotDetailSpread.
  ///
  /// In en, this message translates to:
  /// **'Spread'**
  String get depotDetailSpread;

  /// No description provided for @depotDetailNextCoupon.
  ///
  /// In en, this message translates to:
  /// **'Next coupon'**
  String get depotDetailNextCoupon;

  /// No description provided for @depotDetailMaturityCallable.
  ///
  /// In en, this message translates to:
  /// **'{date} (callable)'**
  String depotDetailMaturityCallable(String date);

  /// No description provided for @depotDetailYieldToMaturity.
  ///
  /// In en, this message translates to:
  /// **'Yield to maturity p.a.'**
  String get depotDetailYieldToMaturity;

  /// No description provided for @depotDetailCurrentYield.
  ///
  /// In en, this message translates to:
  /// **'Current yield'**
  String get depotDetailCurrentYield;

  /// No description provided for @depotDetailDuration.
  ///
  /// In en, this message translates to:
  /// **'Modified duration'**
  String get depotDetailDuration;

  /// No description provided for @depotDetailBondQuote.
  ///
  /// In en, this message translates to:
  /// **'Price in % (onvista)'**
  String get depotDetailBondQuote;

  /// No description provided for @depotDetailType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get depotDetailType;

  /// No description provided for @depotDetailIsin.
  ///
  /// In en, this message translates to:
  /// **'ISIN'**
  String get depotDetailIsin;

  /// No description provided for @depotDetailSymbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get depotDetailSymbol;

  /// No description provided for @depotDetailShares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get depotDetailShares;

  /// No description provided for @depotDetailPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Avg. buy price'**
  String get depotDetailPurchasePrice;

  /// No description provided for @depotDetailCurrentPrice.
  ///
  /// In en, this message translates to:
  /// **'Current price'**
  String get depotDetailCurrentPrice;

  /// No description provided for @depotDetailQuoteAt.
  ///
  /// In en, this message translates to:
  /// **'Quote from'**
  String get depotDetailQuoteAt;

  /// No description provided for @depotDetailPurchaseValue.
  ///
  /// In en, this message translates to:
  /// **'Cost basis'**
  String get depotDetailPurchaseValue;

  /// No description provided for @depotDetailCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get depotDetailCurrentValue;

  /// No description provided for @depotDetailWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get depotDetailWeight;

  /// No description provided for @depotDetailPeriodGain.
  ///
  /// In en, this message translates to:
  /// **'Gain ({period})'**
  String depotDetailPeriodGain(String period);

  /// No description provided for @depotDetailPeriodReturn.
  ///
  /// In en, this message translates to:
  /// **'Return ({period})'**
  String depotDetailPeriodReturn(String period);

  /// No description provided for @depotDetailUnrealized.
  ///
  /// In en, this message translates to:
  /// **'Unrealized (total)'**
  String get depotDetailUnrealized;

  /// No description provided for @depotDetailRealized.
  ///
  /// In en, this message translates to:
  /// **'Realized (total)'**
  String get depotDetailRealized;

  /// No description provided for @depotDetailDividends.
  ///
  /// In en, this message translates to:
  /// **'Dividends (total)'**
  String get depotDetailDividends;

  /// No description provided for @depotDetailFirstActivity.
  ///
  /// In en, this message translates to:
  /// **'First activity'**
  String get depotDetailFirstActivity;

  /// No description provided for @depotDetailExchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange'**
  String get depotDetailExchange;

  /// No description provided for @depotDetailPreviousClose.
  ///
  /// In en, this message translates to:
  /// **'Previous close'**
  String get depotDetailPreviousClose;

  /// No description provided for @depotDetailStartPrice.
  ///
  /// In en, this message translates to:
  /// **'Price at start ({period})'**
  String depotDetailStartPrice(String period);

  /// No description provided for @depotChartLive.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get depotChartLive;

  /// No description provided for @depotYearTitle.
  ///
  /// In en, this message translates to:
  /// **'Realized per year'**
  String get depotYearTitle;

  /// No description provided for @depotMoversPercent.
  ///
  /// In en, this message translates to:
  /// **'Return %'**
  String get depotMoversPercent;

  /// No description provided for @depotMoversAmount.
  ///
  /// In en, this message translates to:
  /// **'Contribution'**
  String get depotMoversAmount;

  /// No description provided for @depotHoldingTotalGain.
  ///
  /// In en, this message translates to:
  /// **'Total gain and income'**
  String get depotHoldingTotalGain;

  /// No description provided for @depotHoldingShowSales.
  ///
  /// In en, this message translates to:
  /// **'Show sales'**
  String get depotHoldingShowSales;

  /// No description provided for @depotHoldingAddToWishlist.
  ///
  /// In en, this message translates to:
  /// **'Add to wishlist'**
  String get depotHoldingAddToWishlist;

  /// No description provided for @depotHoldingInWishlist.
  ///
  /// In en, this message translates to:
  /// **'On wishlist'**
  String get depotHoldingInWishlist;

  /// No description provided for @depotHoldingOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get depotHoldingOpenDetails;

  /// No description provided for @depotHoldingDetailsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser'**
  String get depotHoldingDetailsOpenFailed;

  /// No description provided for @depotDetailsLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Details links'**
  String get depotDetailsLinkTitle;

  /// No description provided for @depotDetailsLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Web page opened from an expanded holding in the overview. Leave empty to hide the button. Placeholders: {placeholders}'**
  String depotDetailsLinkDescription(String placeholders);

  /// No description provided for @depotDetailsLinkEtf.
  ///
  /// In en, this message translates to:
  /// **'ETF URL'**
  String get depotDetailsLinkEtf;

  /// No description provided for @depotDetailsLinkEtc.
  ///
  /// In en, this message translates to:
  /// **'ETC URL'**
  String get depotDetailsLinkEtc;

  /// No description provided for @depotDetailsLinkFund.
  ///
  /// In en, this message translates to:
  /// **'Fund URL'**
  String get depotDetailsLinkFund;

  /// No description provided for @depotDetailsLinkStock.
  ///
  /// In en, this message translates to:
  /// **'Stock URL'**
  String get depotDetailsLinkStock;

  /// No description provided for @depotDetailsLinkBond.
  ///
  /// In en, this message translates to:
  /// **'Bond URL'**
  String get depotDetailsLinkBond;

  /// No description provided for @depotSalesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales details'**
  String get depotSalesTitle;

  /// No description provided for @depotSalesProceeds.
  ///
  /// In en, this message translates to:
  /// **'Net proceeds'**
  String get depotSalesProceeds;

  /// No description provided for @depotSalesKnownGain.
  ///
  /// In en, this message translates to:
  /// **'Known realized gains'**
  String get depotSalesKnownGain;

  /// No description provided for @depotSalesLargestGains.
  ///
  /// In en, this message translates to:
  /// **'Largest gains · up to 3 sales'**
  String get depotSalesLargestGains;

  /// No description provided for @depotSalesLargestLosses.
  ///
  /// In en, this message translates to:
  /// **'Largest losses · up to 3 sales'**
  String get depotSalesLargestLosses;

  /// No description provided for @depotSalesMissingGain.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sale has no reported gain.} other{{count} sales have no reported gain.}}'**
  String depotSalesMissingGain(int count);

  /// No description provided for @depotFeesTitle.
  ///
  /// In en, this message translates to:
  /// **'Fee details'**
  String get depotFeesTitle;

  /// No description provided for @depotFeesTotal.
  ///
  /// In en, this message translates to:
  /// **'Total fees'**
  String get depotFeesTotal;

  /// No description provided for @depotFeesTrades.
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get depotFeesTrades;

  /// No description provided for @depotFeesFree.
  ///
  /// In en, this message translates to:
  /// **'{count} free'**
  String depotFeesFree(int count);

  /// No description provided for @depotFeesAverage.
  ///
  /// In en, this message translates to:
  /// **'Avg. per trade'**
  String get depotFeesAverage;

  /// No description provided for @depotFeesRate.
  ///
  /// In en, this message translates to:
  /// **'Fee rate of trade volume'**
  String get depotFeesRate;

  /// No description provided for @depotFeesBuys.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 buy} other{{count} buys}}'**
  String depotFeesBuys(int count);

  /// No description provided for @depotFeesSells.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sale} other{{count} sales}}'**
  String depotFeesSells(int count);

  /// No description provided for @depotFeesOther.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other booking} other{{count} other bookings}}'**
  String depotFeesOther(int count);

  /// No description provided for @depotFeesByBroker.
  ///
  /// In en, this message translates to:
  /// **'By broker'**
  String get depotFeesByBroker;

  /// No description provided for @depotFeesUnknownBroker.
  ///
  /// In en, this message translates to:
  /// **'Unknown broker'**
  String get depotFeesUnknownBroker;

  /// No description provided for @depotFeesPriciest.
  ///
  /// In en, this message translates to:
  /// **'Most expensive trades · fee in % of volume'**
  String get depotFeesPriciest;

  /// No description provided for @depotFeesPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year: {total} ({change})'**
  String depotFeesPreviousYear(String total, String change);

  /// No description provided for @depotDividendHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Booked dividends by year'**
  String get depotDividendHistoryTitle;

  /// No description provided for @depotDividendHistoryChange.
  ///
  /// In en, this message translates to:
  /// **'vs previous year: {value}'**
  String depotDividendHistoryChange(String value);

  /// No description provided for @depotDividendHistoryShare.
  ///
  /// In en, this message translates to:
  /// **'share: {value}'**
  String depotDividendHistoryShare(String value);

  /// No description provided for @depotYearRealized.
  ///
  /// In en, this message translates to:
  /// **'Realized gains ({count, plural, =1{1 sale} other{{count} sales}})'**
  String depotYearRealized(int count);

  /// No description provided for @depotYearIncomeTotal.
  ///
  /// In en, this message translates to:
  /// **'Total gains and income'**
  String get depotYearIncomeTotal;

  /// No description provided for @depotYearNetLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} (net)'**
  String depotYearNetLabel(String label);

  /// No description provided for @depotYearTaxes.
  ///
  /// In en, this message translates to:
  /// **'Taxes paid'**
  String get depotYearTaxes;

  /// No description provided for @depotYearFees.
  ///
  /// In en, this message translates to:
  /// **'Fees paid'**
  String get depotYearFees;

  /// No description provided for @depotYearCostsSeparate.
  ///
  /// In en, this message translates to:
  /// **'Costs overview · do not subtract again'**
  String get depotYearCostsSeparate;

  /// No description provided for @depotYearUnknownCurrency.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 activity has an unknown currency} other{{count} activities have an unknown currency}} and cannot be included in the totals.'**
  String depotYearUnknownCurrency(int count);

  /// No description provided for @depotAssetSecurity.
  ///
  /// In en, this message translates to:
  /// **'Securities'**
  String get depotAssetSecurity;

  /// No description provided for @depotAssetCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get depotAssetCrypto;

  /// No description provided for @depotAssetCommodity.
  ///
  /// In en, this message translates to:
  /// **'Commodities'**
  String get depotAssetCommodity;

  /// No description provided for @depotAssetCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get depotAssetCash;

  /// No description provided for @depotAssetCustom.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get depotAssetCustom;

  /// No description provided for @depotAssetInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get depotAssetInsurance;

  /// No description provided for @depotAssetP2p.
  ///
  /// In en, this message translates to:
  /// **'P2P loans'**
  String get depotAssetP2p;

  /// No description provided for @depotAssetRealEstate.
  ///
  /// In en, this message translates to:
  /// **'Real estate'**
  String get depotAssetRealEstate;

  /// No description provided for @depotActivitiesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search holding or broker'**
  String get depotActivitiesSearch;

  /// No description provided for @depotActivitiesChooseRange.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get depotActivitiesChooseRange;

  /// No description provided for @depotActivitiesStartDate.
  ///
  /// In en, this message translates to:
  /// **'Choose start date'**
  String get depotActivitiesStartDate;

  /// No description provided for @depotActivitiesEndDate.
  ///
  /// In en, this message translates to:
  /// **'Choose end date'**
  String get depotActivitiesEndDate;

  /// No description provided for @depotActivitiesClearRange.
  ///
  /// In en, this message translates to:
  /// **'Clear date filter'**
  String get depotActivitiesClearRange;

  /// No description provided for @depotActivitiesRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String depotActivitiesRange(String start, String end);

  /// No description provided for @depotActivitiesExport.
  ///
  /// In en, this message translates to:
  /// **'Export filtered CSV'**
  String get depotActivitiesExport;

  /// No description provided for @depotActivitiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No activities match the filter'**
  String get depotActivitiesEmpty;

  /// No description provided for @depotActivitiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} activities'**
  String depotActivitiesCount(int count);

  /// No description provided for @depotTabDividends.
  ///
  /// In en, this message translates to:
  /// **'Dividends'**
  String get depotTabDividends;

  /// No description provided for @depotDividendSource.
  ///
  /// In en, this message translates to:
  /// **'Dividend data: Yahoo Finance · {date}'**
  String depotDividendSource(String date);

  /// No description provided for @depotDividendSourceNever.
  ///
  /// In en, this message translates to:
  /// **'Dividend data not loaded yet'**
  String get depotDividendSourceNever;

  /// No description provided for @depotDividendRefresh.
  ///
  /// In en, this message translates to:
  /// **'Reload dividend data'**
  String get depotDividendRefresh;

  /// No description provided for @depotDividendDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividend data'**
  String get depotDividendDataTitle;

  /// No description provided for @depotDividendDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Dividend history and upcoming dates from Yahoo Finance are stored on this device. A position is fetched again on its own once its data is a day old; reloading fetches every position.'**
  String get depotDividendDataDescription;

  /// No description provided for @depotDividendDataFetching.
  ///
  /// In en, this message translates to:
  /// **'Fetching dividend data…'**
  String get depotDividendDataFetching;

  /// No description provided for @depotDividendFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 position could not be loaded} other{{count} positions could not be loaded}}'**
  String depotDividendFailed(int count);

  /// No description provided for @depotDividendLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading dividend data…'**
  String get depotDividendLoading;

  /// No description provided for @depotDividendNone.
  ///
  /// In en, this message translates to:
  /// **'No dividends yet. Bookings come from Parqet, upcoming dates from Yahoo Finance.'**
  String get depotDividendNone;

  /// No description provided for @depotDividendReceived12m.
  ///
  /// In en, this message translates to:
  /// **'Received (12 mo.)'**
  String get depotDividendReceived12m;

  /// No description provided for @depotDividendReceivedYear.
  ///
  /// In en, this message translates to:
  /// **'Received {year}'**
  String depotDividendReceivedYear(String year);

  /// No description provided for @depotDividendExpected12m.
  ///
  /// In en, this message translates to:
  /// **'Expected (12 mo.)'**
  String get depotDividendExpected12m;

  /// No description provided for @depotDividendYield.
  ///
  /// In en, this message translates to:
  /// **'Forward yield'**
  String get depotDividendYield;

  /// No description provided for @depotDividendStatusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get depotDividendStatusBooked;

  /// No description provided for @depotDividendStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Not booked'**
  String get depotDividendStatusMissing;

  /// No description provided for @depotDividendStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Announced'**
  String get depotDividendStatusUpcoming;

  /// No description provided for @depotDividendStatusProjected.
  ///
  /// In en, this message translates to:
  /// **'Projected'**
  String get depotDividendStatusProjected;

  /// No description provided for @depotDividendMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid but not booked'**
  String get depotDividendMissingTitle;

  /// No description provided for @depotDividendMissingHint.
  ///
  /// In en, this message translates to:
  /// **'You held shares on the ex-date and the usual payment date has passed, but Parqet has no booking.'**
  String get depotDividendMissingHint;

  /// No description provided for @depotDividendCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividend calendar'**
  String get depotDividendCalendarTitle;

  /// No description provided for @depotDividendPrevYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get depotDividendPrevYear;

  /// No description provided for @depotDividendNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get depotDividendNextYear;

  /// No description provided for @depotDividendYearTotal.
  ///
  /// In en, this message translates to:
  /// **'Year total (net) {amount}'**
  String depotDividendYearTotal(String amount);

  /// No description provided for @depotDividendMonthEmpty.
  ///
  /// In en, this message translates to:
  /// **'No dividends this month'**
  String get depotDividendMonthEmpty;

  /// No description provided for @depotDividendYearsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividends per year (net)'**
  String get depotDividendYearsTitle;

  /// No description provided for @depotFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Growth per year'**
  String get depotFlowTitle;

  /// No description provided for @depotFlowNewMoney.
  ///
  /// In en, this message translates to:
  /// **'New money'**
  String get depotFlowNewMoney;

  /// No description provided for @depotFlowMarket.
  ///
  /// In en, this message translates to:
  /// **'Market gain'**
  String get depotFlowMarket;

  /// No description provided for @depotFlowValueChange.
  ///
  /// In en, this message translates to:
  /// **'Value change'**
  String get depotFlowValueChange;

  /// No description provided for @depotFlowDividends.
  ///
  /// In en, this message translates to:
  /// **'Dividends'**
  String get depotFlowDividends;

  /// No description provided for @depotFlowModeAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get depotFlowModeAmount;

  /// No description provided for @depotFlowModeReturn.
  ///
  /// In en, this message translates to:
  /// **'Return %'**
  String get depotFlowModeReturn;

  /// No description provided for @depotTaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Allowance & losses'**
  String get depotTaxTitle;

  /// No description provided for @depotTaxFree.
  ///
  /// In en, this message translates to:
  /// **'{free} of {allowance} still free'**
  String depotTaxFree(String free, String allowance);

  /// No description provided for @depotTaxUsedUp.
  ///
  /// In en, this message translates to:
  /// **'Allowance used up · {taxes} tax'**
  String depotTaxUsedUp(String taxes);

  /// No description provided for @depotTaxOffsettable.
  ///
  /// In en, this message translates to:
  /// **'{amount} open losses could offset gains'**
  String depotTaxOffsettable(String amount);

  /// No description provided for @depotTaxIncome.
  ///
  /// In en, this message translates to:
  /// **'Dividends & interest'**
  String get depotTaxIncome;

  /// No description provided for @depotTaxStockGains.
  ///
  /// In en, this message translates to:
  /// **'Gains on stocks'**
  String get depotTaxStockGains;

  /// No description provided for @depotTaxOtherGains.
  ///
  /// In en, this message translates to:
  /// **'Gains on other'**
  String get depotTaxOtherGains;

  /// No description provided for @depotTaxPaid.
  ///
  /// In en, this message translates to:
  /// **'Tax paid'**
  String get depotTaxPaid;

  /// No description provided for @depotTaxExempt.
  ///
  /// In en, this message translates to:
  /// **'Partial exemption of funds'**
  String get depotTaxExempt;

  /// No description provided for @depotTaxSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Taxes'**
  String get depotTaxSettingsTitle;

  /// No description provided for @depotTaxSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'For the allowance card in Activities. The BMF publishes the base rate of the advance lump sum each January.'**
  String get depotTaxSettingsDescription;

  /// No description provided for @depotTaxAllowance.
  ///
  /// In en, this message translates to:
  /// **'Saver\'s allowance'**
  String get depotTaxAllowance;

  /// No description provided for @depotTaxBaseRate.
  ///
  /// In en, this message translates to:
  /// **'Base rate {year}'**
  String depotTaxBaseRate(String year);

  /// No description provided for @depotTaxBaseRateFetch.
  ///
  /// In en, this message translates to:
  /// **'Load from Bundesbank'**
  String get depotTaxBaseRateFetch;

  /// No description provided for @depotTaxBaseRateFetched.
  ///
  /// In en, this message translates to:
  /// **'{date}: {rate}'**
  String depotTaxBaseRateFetched(String date, String rate);

  /// No description provided for @depotTaxBaseRateApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get depotTaxBaseRateApply;

  /// No description provided for @depotTaxBaseRateFetchFailed.
  ///
  /// In en, this message translates to:
  /// **'Bundesbank not reachable'**
  String get depotTaxBaseRateFetchFailed;

  /// No description provided for @depotTaxBaseRateNone.
  ///
  /// In en, this message translates to:
  /// **'No data for {year} yet'**
  String depotTaxBaseRateNone(String year);

  /// No description provided for @depotTaxAdvanceLumpSummary.
  ///
  /// In en, this message translates to:
  /// **'≈ {amount} advance lump sum in January · ≈ {tax} tax'**
  String depotTaxAdvanceLumpSummary(String amount, String tax);

  /// No description provided for @depotTaxAdvanceLumpTitle.
  ///
  /// In en, this message translates to:
  /// **'Advance lump sum January {year}'**
  String depotTaxAdvanceLumpTitle(String year);

  /// No description provided for @depotTaxLosers.
  ///
  /// In en, this message translates to:
  /// **'In the red'**
  String get depotTaxLosers;

  /// No description provided for @depotFlowYearSummary.
  ///
  /// In en, this message translates to:
  /// **'{year}: {newMoney} new money · {market} market gain · {dividends} dividends'**
  String depotFlowYearSummary(
    String year,
    String newMoney,
    String market,
    String dividends,
  );

  /// No description provided for @depotFlowTotalSummary.
  ///
  /// In en, this message translates to:
  /// **'In total: {capital} net invested ·{market} market gain · {dividends} dividends'**
  String depotFlowTotalSummary(String capital, String market, String dividends);

  /// No description provided for @depotNavMovers.
  ///
  /// In en, this message translates to:
  /// **'Movers'**
  String get depotNavMovers;

  /// No description provided for @depotNavGrowth.
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get depotNavGrowth;

  /// No description provided for @depotNavPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get depotNavPlans;

  /// No description provided for @depotPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Savings plans'**
  String get depotPlansTitle;

  /// No description provided for @depotPlansSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 plan} other{{count} plans}} · {amount} per month'**
  String depotPlansSummary(int count, String amount);

  /// No description provided for @depotPlansNext.
  ///
  /// In en, this message translates to:
  /// **'Next run around {date} · {count, plural, =1{1 plan} other{{count} plans}}, {amount}'**
  String depotPlansNext(String date, int count, String amount);

  /// No description provided for @depotPlansOverdue.
  ///
  /// In en, this message translates to:
  /// **'Run missing: {names}'**
  String depotPlansOverdue(String names);

  /// No description provided for @depotPlansMissedMonth.
  ///
  /// In en, this message translates to:
  /// **'No run in {month}'**
  String depotPlansMissedMonth(String month);

  /// No description provided for @depotPlansInvested.
  ///
  /// In en, this message translates to:
  /// **'Invested through plans'**
  String get depotPlansInvested;

  /// No description provided for @depotPlansOneOff.
  ///
  /// In en, this message translates to:
  /// **'One-off buys'**
  String get depotPlansOneOff;

  /// No description provided for @depotPlansPerYear.
  ///
  /// In en, this message translates to:
  /// **'Plans per year'**
  String get depotPlansPerYear;

  /// No description provided for @depotPlansAroundDay.
  ///
  /// In en, this message translates to:
  /// **'Around day {day}'**
  String depotPlansAroundDay(int day);

  /// No description provided for @depotPlansRun.
  ///
  /// In en, this message translates to:
  /// **'{amount} · since {since} · {runs, plural, =1{1 run} other{{runs} runs}}'**
  String depotPlansRun(String amount, String since, int runs);

  /// No description provided for @depotPlansFirstPlan.
  ///
  /// In en, this message translates to:
  /// **'first plan {date}'**
  String depotPlansFirstPlan(String date);

  /// No description provided for @depotPlansHint.
  ///
  /// In en, this message translates to:
  /// **'Detected from equal buys in consecutive months, not confirmed by the broker. Invested amounts include ended plans. Tap a plan for its buys.'**
  String get depotPlansHint;

  /// No description provided for @depotHoldingSavingsPlan.
  ///
  /// In en, this message translates to:
  /// **'Savings plan'**
  String get depotHoldingSavingsPlan;

  /// No description provided for @depotHoldingSavingsPlanValue.
  ///
  /// In en, this message translates to:
  /// **'{amount} per month, around day {day}'**
  String depotHoldingSavingsPlanValue(String amount, int day);

  /// No description provided for @depotNavHighsLows.
  ///
  /// In en, this message translates to:
  /// **'Highs & lows'**
  String get depotNavHighsLows;

  /// No description provided for @depotHighsLowsTitle.
  ///
  /// In en, this message translates to:
  /// **'Highs and lows'**
  String get depotHighsLowsTitle;

  /// No description provided for @depotDrawdownModeDrops.
  ///
  /// In en, this message translates to:
  /// **'Drops'**
  String get depotDrawdownModeDrops;

  /// No description provided for @depotDrawdownModeRises.
  ///
  /// In en, this message translates to:
  /// **'Rises'**
  String get depotDrawdownModeRises;

  /// No description provided for @depotRiseStrongest.
  ///
  /// In en, this message translates to:
  /// **'Strongest rise: {percent} from {date}, {duration}'**
  String depotRiseStrongest(String percent, String date, String duration);

  /// No description provided for @depotRiseCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current rise'**
  String get depotRiseCurrent;

  /// No description provided for @depotRiseCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'{percent} since {date}'**
  String depotRiseCurrentValue(String percent, String date);

  /// No description provided for @depotRiseCount.
  ///
  /// In en, this message translates to:
  /// **'Rises of {percent} or more'**
  String depotRiseCount(String percent);

  /// No description provided for @depotRiseAverage.
  ///
  /// In en, this message translates to:
  /// **'Average duration'**
  String get depotRiseAverage;

  /// No description provided for @depotRiseUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String depotRiseUntil(String date);

  /// No description provided for @depotRiseOngoing.
  ///
  /// In en, this message translates to:
  /// **'ongoing'**
  String get depotRiseOngoing;

  /// No description provided for @depotRiseHint.
  ///
  /// In en, this message translates to:
  /// **'From the low of a listed drop to the high where the next one starts. The return is worked out from the Max chart with deposits and withdrawals left out; the amount is the value change minus new money. Rises of {percent} or more are listed, strongest first.'**
  String depotRiseHint(String percent);

  /// No description provided for @depotDrawdownAtHigh.
  ///
  /// In en, this message translates to:
  /// **'At an all-time high'**
  String get depotDrawdownAtHigh;

  /// No description provided for @depotDrawdownBelowHigh.
  ///
  /// In en, this message translates to:
  /// **'{percent} below the high of {date} · {duration}'**
  String depotDrawdownBelowHigh(String percent, String date, String duration);

  /// No description provided for @depotDrawdownDeepest.
  ///
  /// In en, this message translates to:
  /// **'Deepest: {percent} in {year}, back after {duration}'**
  String depotDrawdownDeepest(String percent, String year, String duration);

  /// No description provided for @depotDrawdownDeepestOpen.
  ///
  /// In en, this message translates to:
  /// **'Deepest: {percent} since {date}, not back yet'**
  String depotDrawdownDeepestOpen(String percent, String date);

  /// No description provided for @depotDrawdownCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get depotDrawdownCurrent;

  /// No description provided for @depotDrawdownCount.
  ///
  /// In en, this message translates to:
  /// **'Drops of {percent} or more'**
  String depotDrawdownCount(String percent);

  /// No description provided for @depotDrawdownAverageRecovery.
  ///
  /// In en, this message translates to:
  /// **'Average time to recover'**
  String get depotDrawdownAverageRecovery;

  /// No description provided for @depotDrawdownLow.
  ///
  /// In en, this message translates to:
  /// **'low {date}'**
  String depotDrawdownLow(String date);

  /// No description provided for @depotDrawdownBack.
  ///
  /// In en, this message translates to:
  /// **'back {date}'**
  String depotDrawdownBack(String date);

  /// No description provided for @depotDrawdownStillBelow.
  ///
  /// In en, this message translates to:
  /// **'still below'**
  String get depotDrawdownStillBelow;

  /// No description provided for @depotDrawdownDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String depotDrawdownDays(int count);

  /// No description provided for @depotDrawdownMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String depotDrawdownMonths(int count);

  /// No description provided for @depotDrawdownHint.
  ///
  /// In en, this message translates to:
  /// **'Parqet\'s drawdown over the whole history, with deposits and withdrawals left out. Drops of {percent} or more are listed, deepest first. Older chart points are weekly, so dates can be a few days off.'**
  String depotDrawdownHint(String percent);

  /// No description provided for @depotNavRisk.
  ///
  /// In en, this message translates to:
  /// **'Risk'**
  String get depotNavRisk;

  /// No description provided for @depotNavHoldings.
  ///
  /// In en, this message translates to:
  /// **'Holdings'**
  String get depotNavHoldings;

  /// No description provided for @depotDividendExpectedLegend.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get depotDividendExpectedLegend;

  /// No description provided for @depotDividendPositionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividends per position'**
  String get depotDividendPositionsTitle;

  /// No description provided for @depotDividendNavMissing.
  ///
  /// In en, this message translates to:
  /// **'Not booked'**
  String get depotDividendNavMissing;

  /// No description provided for @depotDividendNavCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get depotDividendNavCalendar;

  /// No description provided for @depotDividendNavYears.
  ///
  /// In en, this message translates to:
  /// **'Per year'**
  String get depotDividendNavYears;

  /// No description provided for @depotDividendNavIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get depotDividendNavIncome;

  /// No description provided for @depotDividendNavPositions.
  ///
  /// In en, this message translates to:
  /// **'Per position'**
  String get depotDividendNavPositions;

  /// No description provided for @depotDividendNavChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get depotDividendNavChanges;

  /// No description provided for @depotReportOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get depotReportOverview;

  /// No description provided for @depotYearReviewPdf.
  ///
  /// In en, this message translates to:
  /// **'Year in review (PDF)'**
  String get depotYearReviewPdf;

  /// No description provided for @depotYearReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Year in review {year}'**
  String depotYearReviewTitle(String year);

  /// No description provided for @depotYearReviewUntil.
  ///
  /// In en, this message translates to:
  /// **'as of {date}'**
  String depotYearReviewUntil(String date);

  /// No description provided for @depotYearReviewStart.
  ///
  /// In en, this message translates to:
  /// **'Value at start'**
  String get depotYearReviewStart;

  /// No description provided for @depotYearReviewEnd.
  ///
  /// In en, this message translates to:
  /// **'Value at end'**
  String get depotYearReviewEnd;

  /// No description provided for @depotYearReviewReturn.
  ///
  /// In en, this message translates to:
  /// **'Return (time-weighted)'**
  String get depotYearReviewReturn;

  /// No description provided for @depotYearReviewMonths.
  ///
  /// In en, this message translates to:
  /// **'Monthly returns'**
  String get depotYearReviewMonths;

  /// No description provided for @depotYearReviewDeepest.
  ///
  /// In en, this message translates to:
  /// **'Deepest fall: {depth} ({peak} – {low})'**
  String depotYearReviewDeepest(String depth, String peak, String low);

  /// No description provided for @depotYearReviewBest.
  ///
  /// In en, this message translates to:
  /// **'Best holdings'**
  String get depotYearReviewBest;

  /// No description provided for @depotYearReviewWorst.
  ///
  /// In en, this message translates to:
  /// **'Weakest holdings'**
  String get depotYearReviewWorst;

  /// No description provided for @depotYearReviewActivity.
  ///
  /// In en, this message translates to:
  /// **'Buys & sales'**
  String get depotYearReviewActivity;

  /// No description provided for @depotYearReviewBuys.
  ///
  /// In en, this message translates to:
  /// **'{count} buys'**
  String depotYearReviewBuys(int count);

  /// No description provided for @depotYearReviewSells.
  ///
  /// In en, this message translates to:
  /// **'{count} sales'**
  String depotYearReviewSells(int count);

  /// No description provided for @depotYearReviewPayments.
  ///
  /// In en, this message translates to:
  /// **'{count} payments, net'**
  String depotYearReviewPayments(int count);

  /// No description provided for @depotYearReviewTaxes.
  ///
  /// In en, this message translates to:
  /// **'Taxes & fees'**
  String get depotYearReviewTaxes;

  /// No description provided for @depotYearReviewFees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get depotYearReviewFees;

  /// No description provided for @depotYearReviewUsedUp.
  ///
  /// In en, this message translates to:
  /// **'used up'**
  String get depotYearReviewUsedUp;

  /// No description provided for @depotYearReviewDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Values from Parqet as of the last sync, in portfolio currency. The return is time-weighted from the stored chart, with dividends paid out counted as return. Holding returns, allowance and dividend changes are only shown for the running year. No investment or tax advice.'**
  String get depotYearReviewDisclaimer;

  /// No description provided for @depotDividendChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividend changes {year}'**
  String depotDividendChangesTitle(String year);

  /// No description provided for @depotDividendChangesSummary.
  ///
  /// In en, this message translates to:
  /// **'{raised} raised · {cut} cut'**
  String depotDividendChangesSummary(int raised, int cut);

  /// No description provided for @depotDividendNext.
  ///
  /// In en, this message translates to:
  /// **'next {date}'**
  String depotDividendNext(String date);

  /// No description provided for @depotDividendLastPerShare.
  ///
  /// In en, this message translates to:
  /// **'last {amount}/share'**
  String depotDividendLastPerShare(String amount);

  /// No description provided for @depotDividendYieldShort.
  ///
  /// In en, this message translates to:
  /// **'yield {value}'**
  String depotDividendYieldShort(String value);

  /// No description provided for @depotDividendPerYear.
  ///
  /// In en, this message translates to:
  /// **'{amount}/yr'**
  String depotDividendPerYear(String amount);

  /// No description provided for @depotDividendReceivedShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} received'**
  String depotDividendReceivedShort(String amount);

  /// No description provided for @depotDividendGross.
  ///
  /// In en, this message translates to:
  /// **'gross {amount}'**
  String depotDividendGross(String amount);

  /// No description provided for @depotDividendExDate.
  ///
  /// In en, this message translates to:
  /// **'ex {date}'**
  String depotDividendExDate(String date);

  /// No description provided for @depotDividendFreqMonthly.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get depotDividendFreqMonthly;

  /// No description provided for @depotDividendFreqQuarterly.
  ///
  /// In en, this message translates to:
  /// **'quarterly'**
  String get depotDividendFreqQuarterly;

  /// No description provided for @depotDividendFreqSemiannual.
  ///
  /// In en, this message translates to:
  /// **'semi-annual'**
  String get depotDividendFreqSemiannual;

  /// No description provided for @depotDividendFreqAnnual.
  ///
  /// In en, this message translates to:
  /// **'annual'**
  String get depotDividendFreqAnnual;

  /// No description provided for @depotDividendFreqIrregular.
  ///
  /// In en, this message translates to:
  /// **'irregular'**
  String get depotDividendFreqIrregular;

  /// No description provided for @depotDividendDetailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get depotDividendDetailStatus;

  /// No description provided for @depotDividendDetailBookedOn.
  ///
  /// In en, this message translates to:
  /// **'Booked on'**
  String get depotDividendDetailBookedOn;

  /// No description provided for @depotDividendDetailPayDate.
  ///
  /// In en, this message translates to:
  /// **'Payment date'**
  String get depotDividendDetailPayDate;

  /// No description provided for @depotDividendDetailExDate.
  ///
  /// In en, this message translates to:
  /// **'Ex-date'**
  String get depotDividendDetailExDate;

  /// No description provided for @depotDividendDetailPerShare.
  ///
  /// In en, this message translates to:
  /// **'Per share'**
  String get depotDividendDetailPerShare;

  /// No description provided for @depotDividendDetailGross.
  ///
  /// In en, this message translates to:
  /// **'Gross'**
  String get depotDividendDetailGross;

  /// No description provided for @depotDividendDetailDeductions.
  ///
  /// In en, this message translates to:
  /// **'Taxes & fees'**
  String get depotDividendDetailDeductions;

  /// No description provided for @depotDividendDetailNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get depotDividendDetailNet;

  /// No description provided for @depotDividendNoteMissing.
  ///
  /// In en, this message translates to:
  /// **'On the ex-date {exDate} you held {shares} shares, but Parqet has no dividend booking for this position from 5 days before to 75 days after it.'**
  String depotDividendNoteMissing(String exDate, String shares);

  /// No description provided for @depotDividendNoteUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Ex-date from Yahoo Finance; the payment date is estimated from your broker\'s usual delay.'**
  String get depotDividendNoteUpcoming;

  /// No description provided for @depotDividendNoteProjected.
  ///
  /// In en, this message translates to:
  /// **'Extrapolated from the payment rhythm; date and amount are estimates.'**
  String get depotDividendNoteProjected;

  /// No description provided for @depotDividendNoteEstimatedAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount per share taken from an earlier payment.'**
  String get depotDividendNoteEstimatedAmount;

  /// No description provided for @depotDividendNoteNet.
  ///
  /// In en, this message translates to:
  /// **'Gross converted at today\'s exchange rate, net after your past tax ratio.'**
  String get depotDividendNoteNet;

  /// No description provided for @depotDividendListSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment} other{{count} payments}} · net {amount}'**
  String depotDividendListSummary(int count, String amount);

  /// No description provided for @depotDividendListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payments'**
  String get depotDividendListEmpty;

  /// No description provided for @depotUploadAction.
  ///
  /// In en, this message translates to:
  /// **'Send to Parqet'**
  String get depotUploadAction;

  /// No description provided for @depotUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to Parqet'**
  String get depotUploadTitle;

  /// No description provided for @depotUploadPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get depotUploadPortfolio;

  /// No description provided for @depotUploadSinglePortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio: {name}'**
  String depotUploadSinglePortfolio(String name);

  /// No description provided for @depotUploadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing new to send} =1{1 activity will be created} other{{count} activities will be created}}'**
  String depotUploadCount(int count);

  /// No description provided for @depotUploadExisting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 is already in Parqet and will be skipped} other{{count} are already in Parqet and will be skipped}}'**
  String depotUploadExisting(int count);

  /// No description provided for @depotUploadHint.
  ///
  /// In en, this message translates to:
  /// **'Each activity carries an ID derived from the document, so sending the same PDF twice does not create a duplicate.'**
  String get depotUploadHint;

  /// No description provided for @depotUploadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get depotUploadConfirm;

  /// No description provided for @depotUploadDone.
  ///
  /// In en, this message translates to:
  /// **'Sent: {uploaded} · already in Parqet: {existing} · rejected: {rejected}'**
  String depotUploadDone(int uploaded, int existing, int rejected);

  /// No description provided for @depotUploadNeedsWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Write access needed'**
  String get depotUploadNeedsWriteTitle;

  /// No description provided for @depotUploadNeedsWrite.
  ///
  /// In en, this message translates to:
  /// **'The current Parqet login can only read. Allow write access for the integration in the Parqet developer console, then reconnect in the settings.'**
  String get depotUploadNeedsWrite;

  /// No description provided for @depotUploadNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Connect to Parqet with write access in the settings first.'**
  String get depotUploadNotConnected;

  /// No description provided for @depotUploadNoPortfolio.
  ///
  /// In en, this message translates to:
  /// **'No Parqet portfolio found. Sync first.'**
  String get depotUploadNoPortfolio;

  /// No description provided for @depotUploadStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent to Parqet'**
  String get depotUploadStatusSent;

  /// No description provided for @depotUploadStatusExisting.
  ///
  /// In en, this message translates to:
  /// **'Already in Parqet'**
  String get depotUploadStatusExisting;

  /// No description provided for @depotUploadStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected by Parqet'**
  String get depotUploadStatusRejected;

  /// No description provided for @depotTxNet.
  ///
  /// In en, this message translates to:
  /// **'net {amount}'**
  String depotTxNet(String amount);

  /// No description provided for @depotTxBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get depotTxBuy;

  /// No description provided for @depotTxSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get depotTxSell;

  /// No description provided for @depotTxDividend.
  ///
  /// In en, this message translates to:
  /// **'Dividend'**
  String get depotTxDividend;

  /// No description provided for @depotTxInterest.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get depotTxInterest;

  /// No description provided for @depotTxTransferIn.
  ///
  /// In en, this message translates to:
  /// **'Transfer in'**
  String get depotTxTransferIn;

  /// No description provided for @depotTxTransferOut.
  ///
  /// In en, this message translates to:
  /// **'Transfer out'**
  String get depotTxTransferOut;

  /// No description provided for @depotTxFeesTaxes.
  ///
  /// In en, this message translates to:
  /// **'Fees & taxes'**
  String get depotTxFeesTaxes;

  /// No description provided for @depotTxDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get depotTxDeposit;

  /// No description provided for @depotTxWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get depotTxWithdrawal;

  /// No description provided for @depotErrorNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected to Parqet'**
  String get depotErrorNotConnected;

  /// No description provided for @depotErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The Parqet login expired, please reconnect'**
  String get depotErrorUnauthorized;

  /// No description provided for @depotErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'Access was not granted in Parqet'**
  String get depotErrorDenied;

  /// No description provided for @depotErrorScopeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The Parqet integration does not allow write access. Enable it in the developer console and connect again.'**
  String get depotErrorScopeNotAllowed;

  /// No description provided for @depotErrorPortBusy.
  ///
  /// In en, this message translates to:
  /// **'Port {port} is in use. Close other apps using it and try again.'**
  String depotErrorPortBusy(int port);

  /// No description provided for @depotErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The browser login timed out'**
  String get depotErrorTimeout;

  /// No description provided for @depotErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Parqet is not reachable'**
  String get depotErrorNetwork;

  /// No description provided for @depotErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests, try again later'**
  String get depotErrorRateLimited;

  /// No description provided for @depotErrorServer.
  ///
  /// In en, this message translates to:
  /// **'Parqet reported an error'**
  String get depotErrorServer;

  /// No description provided for @depotErrorInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected answer from Parqet'**
  String get depotErrorInvalidResponse;

  /// No description provided for @depotErrorLocalStorage.
  ///
  /// In en, this message translates to:
  /// **'The local database could not be accessed'**
  String get depotErrorLocalStorage;

  /// No description provided for @depotErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get depotErrorDetails;

  /// No description provided for @depotErrorDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Error details'**
  String get depotErrorDetailsTitle;

  /// No description provided for @depotErrorDetailsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No further details'**
  String get depotErrorDetailsEmpty;

  /// No description provided for @depotErrorDetailsCopied.
  ///
  /// In en, this message translates to:
  /// **'Error details copied'**
  String get depotErrorDetailsCopied;

  /// No description provided for @depotErrorRetryAfter.
  ///
  /// In en, this message translates to:
  /// **'Parqet asks to wait {seconds} seconds before retrying'**
  String depotErrorRetryAfter(int seconds);

  /// No description provided for @depotImportTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'PDF statements'**
  String get depotImportTypeLabel;

  /// No description provided for @depotImportOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Add depot PDFs'**
  String get depotImportOpenTitle;

  /// No description provided for @depotImportDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop DKB, ING, Postbank or Trade Republic buy, sell, dividend and coupon statements here'**
  String get depotImportDropSubtitle;

  /// No description provided for @depotImportAdd.
  ///
  /// In en, this message translates to:
  /// **'Add PDFs'**
  String get depotImportAdd;

  /// No description provided for @depotImportClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get depotImportClear;

  /// No description provided for @depotImportExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get depotImportExport;

  /// No description provided for @depotImportReading.
  ///
  /// In en, this message translates to:
  /// **'Reading {current}/{total}'**
  String depotImportReading(int current, int total);

  /// No description provided for @depotImportActivityCount.
  ///
  /// In en, this message translates to:
  /// **'{count} activities ready'**
  String depotImportActivityCount(int count);

  /// No description provided for @depotImportIssueCount.
  ///
  /// In en, this message translates to:
  /// **'{count} need attention'**
  String depotImportIssueCount(int count);

  /// No description provided for @depotImportNothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Select at least one complete activity'**
  String get depotImportNothingToExport;

  /// No description provided for @depotImportExported.
  ///
  /// In en, this message translates to:
  /// **'Parqet CSV saved'**
  String get depotImportExported;

  /// No description provided for @depotImportRawTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Extracted text'**
  String get depotImportRawTextTitle;

  /// No description provided for @depotImportRawTextEmpty.
  ///
  /// In en, this message translates to:
  /// **'No text could be extracted from this PDF'**
  String get depotImportRawTextEmpty;

  /// No description provided for @depotImportRawTextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show extracted text'**
  String get depotImportRawTextTooltip;

  /// No description provided for @depotImportEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit activity'**
  String get depotImportEditTitle;

  /// No description provided for @depotImportEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get depotImportEditTooltip;

  /// No description provided for @depotImportRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get depotImportRemoveTooltip;

  /// No description provided for @depotImportNoData.
  ///
  /// In en, this message translates to:
  /// **'Nothing could be parsed from this file'**
  String get depotImportNoData;

  /// No description provided for @depotImportTypeBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get depotImportTypeBuy;

  /// No description provided for @depotImportTypeSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get depotImportTypeSell;

  /// No description provided for @depotImportTypeDividend.
  ///
  /// In en, this message translates to:
  /// **'Dividend'**
  String get depotImportTypeDividend;

  /// No description provided for @depotImportFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get depotImportFieldType;

  /// No description provided for @depotImportFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get depotImportFieldDate;

  /// No description provided for @depotImportFieldIsin.
  ///
  /// In en, this message translates to:
  /// **'ISIN'**
  String get depotImportFieldIsin;

  /// No description provided for @depotImportFieldName.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get depotImportFieldName;

  /// No description provided for @depotImportFieldShares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get depotImportFieldShares;

  /// No description provided for @depotImportFieldPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (EUR)'**
  String get depotImportFieldPrice;

  /// No description provided for @depotImportFieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (EUR)'**
  String get depotImportFieldAmount;

  /// No description provided for @depotImportFieldTax.
  ///
  /// In en, this message translates to:
  /// **'Tax (EUR)'**
  String get depotImportFieldTax;

  /// No description provided for @depotImportFieldFee.
  ///
  /// In en, this message translates to:
  /// **'Fee (EUR)'**
  String get depotImportFieldFee;

  /// No description provided for @depotImportFxNote.
  ///
  /// In en, this message translates to:
  /// **'Converted from {currency} at {rate} per EUR'**
  String depotImportFxNote(String currency, String rate);

  /// No description provided for @depotImportBankUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown bank'**
  String get depotImportBankUnknown;

  /// No description provided for @depotImportIssueNoText.
  ///
  /// In en, this message translates to:
  /// **'No readable text (scanned PDF?)'**
  String get depotImportIssueNoText;

  /// No description provided for @depotImportIssueUnknownType.
  ///
  /// In en, this message translates to:
  /// **'Activity type unclear'**
  String get depotImportIssueUnknownType;

  /// No description provided for @depotImportIssueMissingIsin.
  ///
  /// In en, this message translates to:
  /// **'ISIN missing'**
  String get depotImportIssueMissingIsin;

  /// No description provided for @depotImportIssueMissingDate.
  ///
  /// In en, this message translates to:
  /// **'Date missing'**
  String get depotImportIssueMissingDate;

  /// No description provided for @depotImportIssueMissingShares.
  ///
  /// In en, this message translates to:
  /// **'Share count missing'**
  String get depotImportIssueMissingShares;

  /// No description provided for @depotImportIssueMissingPrice.
  ///
  /// In en, this message translates to:
  /// **'Price missing'**
  String get depotImportIssueMissingPrice;

  /// No description provided for @depotImportIssueMissingAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount missing'**
  String get depotImportIssueMissingAmount;

  /// No description provided for @depotImportIssueMissingFxRate.
  ///
  /// In en, this message translates to:
  /// **'No exchange rate found for a foreign currency'**
  String get depotImportIssueMissingFxRate;

  /// No description provided for @depotImportIssueAmountMismatch.
  ///
  /// In en, this message translates to:
  /// **'Total does not match price x shares +/- costs'**
  String get depotImportIssueAmountMismatch;

  /// No description provided for @depotImportIssueTotalMismatch.
  ///
  /// In en, this message translates to:
  /// **'Booked total does not match gross less costs'**
  String get depotImportIssueTotalMismatch;

  /// No description provided for @depotImportIssueDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicate import'**
  String get depotImportIssueDuplicate;

  /// No description provided for @depotImportIssueInvalidIsin.
  ///
  /// In en, this message translates to:
  /// **'ISIN checksum invalid'**
  String get depotImportIssueInvalidIsin;

  /// No description provided for @depotImportExportIssuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Export with warnings?'**
  String get depotImportExportIssuesTitle;

  /// No description provided for @depotImportExportIssuesBody.
  ///
  /// In en, this message translates to:
  /// **'{count} of the selected activities have warnings (e.g. total does not match price x shares). The CSV will still be written.'**
  String depotImportExportIssuesBody(int count);

  /// No description provided for @depotImportExportAnyway.
  ///
  /// In en, this message translates to:
  /// **'Export anyway'**
  String get depotImportExportAnyway;

  /// No description provided for @depotImportInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get depotImportInvalidNumber;

  /// No description provided for @depotImportInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Use DD.MM.YYYY'**
  String get depotImportInvalidDate;

  /// No description provided for @toolNamePaperless.
  ///
  /// In en, this message translates to:
  /// **'Paperless'**
  String get toolNamePaperless;

  /// No description provided for @toolDescPaperless.
  ///
  /// In en, this message translates to:
  /// **'Browse, search and upload documents on your Paperless server'**
  String get toolDescPaperless;

  /// No description provided for @paperlessTabDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get paperlessTabDocuments;

  /// No description provided for @paperlessTabUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get paperlessTabUpload;

  /// No description provided for @paperlessTabStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get paperlessTabStats;

  /// No description provided for @paperlessNotConfiguredTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your Paperless server'**
  String get paperlessNotConfiguredTitle;

  /// No description provided for @paperlessNotConfiguredBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the server address and an API token, or sign in once with your username and password. The token is stored securely on this device.'**
  String get paperlessNotConfiguredBody;

  /// No description provided for @paperlessConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get paperlessConnect;

  /// No description provided for @paperlessSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Paperless settings'**
  String get paperlessSettingsTitle;

  /// No description provided for @paperlessConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get paperlessConnected;

  /// No description provided for @paperlessSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {username}'**
  String paperlessSignedInAs(String username);

  /// No description provided for @paperlessTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get paperlessTestConnection;

  /// No description provided for @paperlessDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get paperlessDisconnect;

  /// No description provided for @paperlessDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove the stored API token from this device? The server address is kept.'**
  String get paperlessDisconnectConfirm;

  /// No description provided for @paperlessServerSection.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get paperlessServerSection;

  /// No description provided for @paperlessServerSectionHint.
  ///
  /// In en, this message translates to:
  /// **'The address you open Paperless with in the browser.'**
  String get paperlessServerSectionHint;

  /// No description provided for @paperlessServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get paperlessServerUrl;

  /// No description provided for @paperlessAuthSection.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get paperlessAuthSection;

  /// No description provided for @paperlessAuthToken.
  ///
  /// In en, this message translates to:
  /// **'API token'**
  String get paperlessAuthToken;

  /// No description provided for @paperlessAuthPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get paperlessAuthPassword;

  /// No description provided for @paperlessApiToken.
  ///
  /// In en, this message translates to:
  /// **'API token'**
  String get paperlessApiToken;

  /// No description provided for @paperlessTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Find it in Paperless under your profile, or in the Django admin under Auth Token.'**
  String get paperlessTokenHint;

  /// No description provided for @paperlessTokenKeepHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep the stored token.'**
  String get paperlessTokenKeepHint;

  /// No description provided for @paperlessUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get paperlessUsername;

  /// No description provided for @paperlessPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get paperlessPassword;

  /// No description provided for @paperlessPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Used once to request an API token. The password is not stored.'**
  String get paperlessPasswordHint;

  /// No description provided for @paperlessSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get paperlessSignIn;

  /// No description provided for @paperlessInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a full address starting with http:// or https://'**
  String get paperlessInvalidUrl;

  /// No description provided for @paperlessCredentialsRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter username and password'**
  String get paperlessCredentialsRequired;

  /// No description provided for @paperlessTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an API token'**
  String get paperlessTokenRequired;

  /// No description provided for @paperlessConnectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connected · {count} documents'**
  String paperlessConnectionOk(int count);

  /// No description provided for @paperlessConnectionOkVersion.
  ///
  /// In en, this message translates to:
  /// **'Connected · {count} documents · version {version}'**
  String paperlessConnectionOkVersion(int count, String version);

  /// No description provided for @paperlessConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String paperlessConnectionFailed(String error);

  /// No description provided for @paperlessSavedButUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Saved, but the server could not be reached: {error}'**
  String paperlessSavedButUnreachable(String error);

  /// No description provided for @paperlessErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Server not reachable ({detail})'**
  String paperlessErrorNetwork(String detail);

  /// No description provided for @paperlessErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The API token was rejected. Check it in the settings.'**
  String get paperlessErrorUnauthorized;

  /// No description provided for @paperlessErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong username or password'**
  String get paperlessErrorInvalidCredentials;

  /// No description provided for @paperlessErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found on the server. Check the server address.'**
  String get paperlessErrorNotFound;

  /// No description provided for @paperlessErrorRejected.
  ///
  /// In en, this message translates to:
  /// **'Paperless rejected the file: {detail}'**
  String paperlessErrorRejected(String detail);

  /// No description provided for @paperlessErrorRejectedNoDetail.
  ///
  /// In en, this message translates to:
  /// **'Paperless rejected the file without giving a reason.'**
  String get paperlessErrorRejectedNoDetail;

  /// No description provided for @paperlessErrorDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate: {detail}'**
  String paperlessErrorDuplicate(String detail);

  /// No description provided for @paperlessErrorDuplicateWithId.
  ///
  /// In en, this message translates to:
  /// **'Duplicate of document #{id}: {detail}'**
  String paperlessErrorDuplicateWithId(int id, String detail);

  /// No description provided for @paperlessErrorDuplicateNoDetail.
  ///
  /// In en, this message translates to:
  /// **'Duplicate of document #{id}: already in Paperless.'**
  String paperlessErrorDuplicateNoDetail(int id);

  /// No description provided for @paperlessErrorServer.
  ///
  /// In en, this message translates to:
  /// **'Server error ({detail})'**
  String paperlessErrorServer(String detail);

  /// No description provided for @paperlessErrorInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The server did not answer like Paperless. Is the address right, or is a login proxy in between?'**
  String get paperlessErrorInvalidResponse;

  /// No description provided for @paperlessSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search title and content'**
  String get paperlessSearchHint;

  /// No description provided for @paperlessSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get paperlessSort;

  /// No description provided for @paperlessSortAddedNewest.
  ///
  /// In en, this message translates to:
  /// **'Added, newest first'**
  String get paperlessSortAddedNewest;

  /// No description provided for @paperlessSortAddedOldest.
  ///
  /// In en, this message translates to:
  /// **'Added, oldest first'**
  String get paperlessSortAddedOldest;

  /// No description provided for @paperlessSortCreatedNewest.
  ///
  /// In en, this message translates to:
  /// **'Document date, newest first'**
  String get paperlessSortCreatedNewest;

  /// No description provided for @paperlessSortCreatedOldest.
  ///
  /// In en, this message translates to:
  /// **'Document date, oldest first'**
  String get paperlessSortCreatedOldest;

  /// No description provided for @paperlessSortModifiedNewest.
  ///
  /// In en, this message translates to:
  /// **'Modified, newest first'**
  String get paperlessSortModifiedNewest;

  /// No description provided for @paperlessSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title A–Z'**
  String get paperlessSortTitle;

  /// No description provided for @paperlessFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get paperlessFilters;

  /// No description provided for @paperlessAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get paperlessAny;

  /// No description provided for @paperlessAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get paperlessAutomatic;

  /// No description provided for @paperlessInboxOnly.
  ///
  /// In en, this message translates to:
  /// **'Inbox only'**
  String get paperlessInboxOnly;

  /// No description provided for @paperlessTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get paperlessTags;

  /// No description provided for @paperlessNoTags.
  ///
  /// In en, this message translates to:
  /// **'No tags'**
  String get paperlessNoTags;

  /// No description provided for @paperlessFilterTags.
  ///
  /// In en, this message translates to:
  /// **'Filter tags'**
  String get paperlessFilterTags;

  /// No description provided for @paperlessNoMatchingTags.
  ///
  /// In en, this message translates to:
  /// **'No matching tags'**
  String get paperlessNoMatchingTags;

  /// No description provided for @paperlessCorrespondent.
  ///
  /// In en, this message translates to:
  /// **'Correspondent'**
  String get paperlessCorrespondent;

  /// No description provided for @paperlessDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get paperlessDocumentType;

  /// No description provided for @paperlessDocumentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 document} other{{count} documents}}'**
  String paperlessDocumentCount(int count);

  /// No description provided for @paperlessNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents found'**
  String get paperlessNoDocuments;

  /// No description provided for @paperlessCreated.
  ///
  /// In en, this message translates to:
  /// **'Document date'**
  String get paperlessCreated;

  /// No description provided for @paperlessAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get paperlessAdded;

  /// No description provided for @paperlessArchiveNumber.
  ///
  /// In en, this message translates to:
  /// **'Archive serial number'**
  String get paperlessArchiveNumber;

  /// No description provided for @paperlessOriginalFile.
  ///
  /// In en, this message translates to:
  /// **'Original file'**
  String get paperlessOriginalFile;

  /// No description provided for @paperlessOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Browser'**
  String get paperlessOpenInBrowser;

  /// No description provided for @paperlessDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String paperlessDownloadFailed(String error);

  /// No description provided for @paperlessUploadTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get paperlessUploadTypeLabel;

  /// No description provided for @paperlessUploadDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload to Paperless'**
  String get paperlessUploadDropTitle;

  /// No description provided for @paperlessUploadDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PDFs and images. Share from other tools to land here.'**
  String get paperlessUploadDropSubtitle;

  /// No description provided for @paperlessUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get paperlessUploadTitle;

  /// No description provided for @paperlessEditUpload.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get paperlessEditUpload;

  /// No description provided for @paperlessAnalysisFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the document'**
  String get paperlessAnalysisFailed;

  /// No description provided for @paperlessAnalysisEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suggestions found'**
  String get paperlessAnalysisEmpty;

  /// No description provided for @paperlessAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Reading document…'**
  String get paperlessAnalyzing;

  /// No description provided for @paperlessAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Suggest details'**
  String get paperlessAnalyze;

  /// No description provided for @paperlessUploadClearFinished.
  ///
  /// In en, this message translates to:
  /// **'Clear finished'**
  String get paperlessUploadClearFinished;

  /// No description provided for @paperlessUploadNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'Connect a server to upload'**
  String get paperlessUploadNeedsConnection;

  /// No description provided for @paperlessUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get paperlessUploading;

  /// No description provided for @paperlessUploadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Upload 1 file} other{Upload {count} files}}'**
  String paperlessUploadCount(int count);

  /// No description provided for @paperlessUploadOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply to all uploads'**
  String get paperlessUploadOptionsTitle;

  /// No description provided for @paperlessUploadOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Leave on Automatic to let Paperless match them itself.'**
  String get paperlessUploadOptionsHint;

  /// No description provided for @paperlessUploadStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Ready to upload'**
  String get paperlessUploadStatusPending;

  /// No description provided for @paperlessUploadStatusUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading {percent}%'**
  String paperlessUploadStatusUploading(int percent);

  /// No description provided for @paperlessUploadStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Paperless is processing it…'**
  String get paperlessUploadStatusProcessing;

  /// No description provided for @paperlessUploadStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Sent · Paperless will consume it shortly'**
  String get paperlessUploadStatusQueued;

  /// No description provided for @paperlessUploadStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Added to Paperless'**
  String get paperlessUploadStatusDone;

  /// No description provided for @paperlessStatDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get paperlessStatDocuments;

  /// No description provided for @paperlessStatInbox.
  ///
  /// In en, this message translates to:
  /// **'In inbox'**
  String get paperlessStatInbox;

  /// No description provided for @paperlessStatCorrespondents.
  ///
  /// In en, this message translates to:
  /// **'Correspondents'**
  String get paperlessStatCorrespondents;

  /// No description provided for @paperlessStatDocumentTypes.
  ///
  /// In en, this message translates to:
  /// **'Document types'**
  String get paperlessStatDocumentTypes;

  /// No description provided for @paperlessStatTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get paperlessStatTags;

  /// No description provided for @paperlessStatCharacters.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get paperlessStatCharacters;

  /// No description provided for @paperlessStatFileTypes.
  ///
  /// In en, this message translates to:
  /// **'File types'**
  String get paperlessStatFileTypes;

  /// No description provided for @paperlessStatTopCorrespondents.
  ///
  /// In en, this message translates to:
  /// **'Top correspondents'**
  String get paperlessStatTopCorrespondents;

  /// No description provided for @paperlessStatTopDocumentTypes.
  ///
  /// In en, this message translates to:
  /// **'Top document types'**
  String get paperlessStatTopDocumentTypes;

  /// No description provided for @paperlessStatTopTags.
  ///
  /// In en, this message translates to:
  /// **'Top tags'**
  String get paperlessStatTopTags;

  /// No description provided for @toolNameWifiHeatmap.
  ///
  /// In en, this message translates to:
  /// **'WiFi Signal Heatmap'**
  String get toolNameWifiHeatmap;

  /// No description provided for @toolDescWifiHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Map Wi-Fi signal strength across a space'**
  String get toolDescWifiHeatmap;

  /// No description provided for @toolNameTotpAuth.
  ///
  /// In en, this message translates to:
  /// **'TOTP Authenticator'**
  String get toolNameTotpAuth;

  /// No description provided for @toolDescTotpAuth.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication codes'**
  String get toolDescTotpAuth;

  /// No description provided for @totpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search accounts'**
  String get totpSearchHint;

  /// No description provided for @totpNoResults.
  ///
  /// In en, this message translates to:
  /// **'No accounts match “{query}”'**
  String totpNoResults(String query);

  /// No description provided for @totpEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get totpEmptyTitle;

  /// No description provided for @totpEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan a setup QR code, paste a setup link, or import a backup from 2FAS, Aegis, andOTP and other authenticator apps.'**
  String get totpEmptyDescription;

  /// No description provided for @totpAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get totpAddAccount;

  /// No description provided for @totpScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get totpScanQr;

  /// No description provided for @totpScanQrHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the setup code'**
  String get totpScanQrHint;

  /// No description provided for @totpEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get totpEnterManually;

  /// No description provided for @totpEnterManuallyHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a setup link or type the secret'**
  String get totpEnterManuallyHint;

  /// No description provided for @totpImportAccounts.
  ///
  /// In en, this message translates to:
  /// **'Import accounts'**
  String get totpImportAccounts;

  /// No description provided for @totpBackupFileType.
  ///
  /// In en, this message translates to:
  /// **'Authenticator backups'**
  String get totpBackupFileType;

  /// No description provided for @totpImageFileType.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get totpImageFileType;

  /// No description provided for @totpImportShortHint.
  ///
  /// In en, this message translates to:
  /// **'Restore from another authenticator'**
  String get totpImportShortHint;

  /// No description provided for @totpMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get totpMoreActions;

  /// No description provided for @totpAccountActions.
  ///
  /// In en, this message translates to:
  /// **'Account actions'**
  String get totpAccountActions;

  /// No description provided for @totpUnnamedAccount.
  ///
  /// In en, this message translates to:
  /// **'Unnamed account'**
  String get totpUnnamedAccount;

  /// No description provided for @totpCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get totpCopyCode;

  /// No description provided for @totpCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code for {title} copied'**
  String totpCodeCopied(String title);

  /// No description provided for @totpCopyUri.
  ///
  /// In en, this message translates to:
  /// **'Copy setup link'**
  String get totpCopyUri;

  /// No description provided for @totpUriCopied.
  ///
  /// In en, this message translates to:
  /// **'Setup link copied'**
  String get totpUriCopied;

  /// No description provided for @totpDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get totpDeleteAccount;

  /// No description provided for @totpDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get totpDeleteTitle;

  /// No description provided for @totpDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed from this device. You can still restore it from a backup.'**
  String totpDeleteMessage(String title);

  /// No description provided for @totpAccountAdded.
  ///
  /// In en, this message translates to:
  /// **'{title} added'**
  String totpAccountAdded(String title);

  /// No description provided for @totpEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get totpEditAccount;

  /// No description provided for @totpFieldUri.
  ///
  /// In en, this message translates to:
  /// **'Setup link (optional)'**
  String get totpFieldUri;

  /// No description provided for @totpUriHelper.
  ///
  /// In en, this message translates to:
  /// **'Paste an otpauth:// link to fill the fields automatically.'**
  String get totpUriHelper;

  /// No description provided for @totpPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get totpPaste;

  /// No description provided for @totpFieldIssuer.
  ///
  /// In en, this message translates to:
  /// **'Service / issuer'**
  String get totpFieldIssuer;

  /// No description provided for @totpFieldAccount.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get totpFieldAccount;

  /// No description provided for @totpFieldSecret.
  ///
  /// In en, this message translates to:
  /// **'Secret key (Base32)'**
  String get totpFieldSecret;

  /// No description provided for @totpShowSecret.
  ///
  /// In en, this message translates to:
  /// **'Show secret'**
  String get totpShowSecret;

  /// No description provided for @totpPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get totpPreview;

  /// No description provided for @totpAdvancedOptions.
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get totpAdvancedOptions;

  /// No description provided for @totpTypeTotp.
  ///
  /// In en, this message translates to:
  /// **'Time based'**
  String get totpTypeTotp;

  /// No description provided for @totpTypeHotp.
  ///
  /// In en, this message translates to:
  /// **'Counter based'**
  String get totpTypeHotp;

  /// No description provided for @totpAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get totpAlgorithm;

  /// No description provided for @totpDigits.
  ///
  /// In en, this message translates to:
  /// **'Digits'**
  String get totpDigits;

  /// No description provided for @totpPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period (s)'**
  String get totpPeriod;

  /// No description provided for @totpCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get totpCounter;

  /// No description provided for @totpInvalidSecret.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Base32 secret.'**
  String get totpInvalidSecret;

  /// No description provided for @totpMissingFields.
  ///
  /// In en, this message translates to:
  /// **'Enter a service or account name.'**
  String get totpMissingFields;

  /// No description provided for @totpInvalidPeriod.
  ///
  /// In en, this message translates to:
  /// **'The period must be between 1 and 3600 seconds.'**
  String get totpInvalidPeriod;

  /// No description provided for @totpInvalidCounter.
  ///
  /// In en, this message translates to:
  /// **'The counter must be zero or greater.'**
  String get totpInvalidCounter;

  /// No description provided for @totpScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get totpScanTitle;

  /// No description provided for @totpScanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the authenticator setup code.'**
  String get totpScanHint;

  /// No description provided for @totpScanImageHint.
  ///
  /// In en, this message translates to:
  /// **'Open an image that contains the setup code.'**
  String get totpScanImageHint;

  /// No description provided for @totpChooseImage.
  ///
  /// In en, this message translates to:
  /// **'Choose image'**
  String get totpChooseImage;

  /// No description provided for @totpNoQrFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code found in that image.'**
  String get totpNoQrFound;

  /// No description provided for @totpNotOtpQr.
  ///
  /// In en, this message translates to:
  /// **'That QR code is not an authenticator setup code.'**
  String get totpNotOtpQr;

  /// No description provided for @totpImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import accounts'**
  String get totpImportTitle;

  /// No description provided for @totpImportHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup file from another authenticator app. Secrets are imported straight into this device.'**
  String get totpImportHint;

  /// No description provided for @totpChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose backup file'**
  String get totpChooseFile;

  /// No description provided for @totpChooseAnotherFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a different file'**
  String get totpChooseAnotherFile;

  /// No description provided for @totpImportDetected.
  ///
  /// In en, this message translates to:
  /// **'{count} accounts found ({format})'**
  String totpImportDetected(int count, String format);

  /// No description provided for @totpImportPassword.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get totpImportPassword;

  /// No description provided for @totpImportPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'This backup is encrypted with a password.'**
  String get totpImportPasswordHint;

  /// No description provided for @totpImportFormats.
  ///
  /// In en, this message translates to:
  /// **'Supported: 2FAS, Aegis (unencrypted), andOTP, FreeOTP, Bitwarden, Google Authenticator migration, otpauth links, and ToolLab backups.'**
  String get totpImportFormats;

  /// No description provided for @totpImportErrorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'This backup is encrypted. Enter its password.'**
  String get totpImportErrorPasswordRequired;

  /// No description provided for @totpImportErrorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Could not decrypt the backup with this password.'**
  String get totpImportErrorWrongPassword;

  /// No description provided for @totpImportErrorEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted {format} backups are not supported. Export an unencrypted backup instead.'**
  String totpImportErrorEncrypted(String format);

  /// No description provided for @totpImportErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'No accounts were found in this file.'**
  String get totpImportErrorEmpty;

  /// No description provided for @totpImportErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file could not be read.'**
  String get totpImportErrorInvalid;

  /// No description provided for @totpImportErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This backup format is not supported.'**
  String get totpImportErrorUnsupported;

  /// No description provided for @totpImportSummary.
  ///
  /// In en, this message translates to:
  /// **'{added} accounts imported, {skipped} duplicates skipped'**
  String totpImportSummary(int added, int skipped);

  /// No description provided for @totpImportNothing.
  ///
  /// In en, this message translates to:
  /// **'No new accounts were imported.'**
  String get totpImportNothing;

  /// No description provided for @totpExportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get totpExportBackup;

  /// No description provided for @totpExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export accounts'**
  String get totpExportTitle;

  /// No description provided for @totpExportAccountCount.
  ///
  /// In en, this message translates to:
  /// **'{count} accounts will be exported'**
  String totpExportAccountCount(int count);

  /// No description provided for @totpExportEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup'**
  String get totpExportEncrypted;

  /// No description provided for @totpExportEncryptedDesc.
  ///
  /// In en, this message translates to:
  /// **'Password-protected .totpbackup file. Recommended.'**
  String get totpExportEncryptedDesc;

  /// No description provided for @totpExportPlain.
  ///
  /// In en, this message translates to:
  /// **'Plain JSON backup'**
  String get totpExportPlain;

  /// No description provided for @totpExportPlainDesc.
  ///
  /// In en, this message translates to:
  /// **'Readable file with all secrets in plain text.'**
  String get totpExportPlainDesc;

  /// No description provided for @totpExportPlainWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this file can generate your codes. Store it somewhere safe.'**
  String get totpExportPlainWarning;

  /// No description provided for @totpExportLinks.
  ///
  /// In en, this message translates to:
  /// **'Setup links'**
  String get totpExportLinks;

  /// No description provided for @totpExportLinksDesc.
  ///
  /// In en, this message translates to:
  /// **'Text file with one otpauth:// link per account.'**
  String get totpExportLinksDesc;

  /// No description provided for @totpExportPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get totpExportPassword;

  /// No description provided for @totpExportPasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get totpExportPasswordConfirm;

  /// No description provided for @totpExportAction.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get totpExportAction;

  /// No description provided for @totpPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get totpPasswordTooShort;

  /// No description provided for @totpPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get totpPasswordMismatch;

  /// No description provided for @totpExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String totpExportFailed(String error);

  /// No description provided for @totpBackupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup exported'**
  String get totpBackupSaved;

  /// No description provided for @totpShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get totpShowPassword;

  /// No description provided for @totpHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get totpHidePassword;

  /// No description provided for @toolLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Tool security'**
  String get toolLockTitle;

  /// No description provided for @toolLockSetup.
  ///
  /// In en, this message translates to:
  /// **'Set your encryption password'**
  String get toolLockSetup;

  /// No description provided for @toolLockSetupDescription.
  ///
  /// In en, this message translates to:
  /// **'Use the same password as sync on every device. If you forget it, encrypted data cannot be recovered without a backup.'**
  String get toolLockSetupDescription;

  /// No description provided for @toolLockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock tool'**
  String get toolLockUnlock;

  /// No description provided for @toolLockPassword.
  ///
  /// In en, this message translates to:
  /// **'Encryption password'**
  String get toolLockPassword;

  /// No description provided for @toolLockConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get toolLockConfirmPassword;

  /// No description provided for @toolLockShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get toolLockShowPassword;

  /// No description provided for @toolLockHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get toolLockHidePassword;

  /// No description provided for @toolLockPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get toolLockPasswordTooShort;

  /// No description provided for @toolLockPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get toolLockPasswordMismatch;

  /// No description provided for @toolLockWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get toolLockWrongPassword;

  /// No description provided for @toolLockCreate.
  ///
  /// In en, this message translates to:
  /// **'Protect data'**
  String get toolLockCreate;

  /// No description provided for @toolLockUnlockAction.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get toolLockUnlockAction;

  /// No description provided for @toolLockBiometric.
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint or device credential'**
  String get toolLockBiometric;

  /// No description provided for @toolLockReset.
  ///
  /// In en, this message translates to:
  /// **'Reset local data'**
  String get toolLockReset;

  /// No description provided for @toolLockResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset local data?'**
  String get toolLockResetTitle;

  /// No description provided for @toolLockResetDescription.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes this tool\'s local data and its encryption key. Backend data is not deleted and still requires its original password.'**
  String get toolLockResetDescription;

  /// No description provided for @toolLockResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete local data'**
  String get toolLockResetConfirm;

  /// No description provided for @toolLockSettings.
  ///
  /// In en, this message translates to:
  /// **'Security settings'**
  String get toolLockSettings;

  /// No description provided for @toolLockAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Open without unlocking'**
  String get toolLockAutomatic;

  /// No description provided for @toolLockAutomaticDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep the password in device secure storage. Local data remains encrypted.'**
  String get toolLockAutomaticDescription;

  /// No description provided for @toolLockBiometricSetting.
  ///
  /// In en, this message translates to:
  /// **'Allow fingerprint or device credential'**
  String get toolLockBiometricSetting;

  /// No description provided for @toolLockBiometricTimeout.
  ///
  /// In en, this message translates to:
  /// **'Ask for authentication again'**
  String get toolLockBiometricTimeout;

  /// No description provided for @toolLockBiometricEveryTime.
  ///
  /// In en, this message translates to:
  /// **'Every time'**
  String get toolLockBiometricEveryTime;

  /// No description provided for @toolLockBiometricMinutes.
  ///
  /// In en, this message translates to:
  /// **'After {minutes} min'**
  String toolLockBiometricMinutes(int minutes);

  /// No description provided for @toolLockBiometricTimeoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Measured from the last successful device authentication. Authentication is required again when the app process ends.'**
  String get toolLockBiometricTimeoutDescription;

  /// No description provided for @toolLockBiometricAutomaticWarning.
  ///
  /// In en, this message translates to:
  /// **'Open without unlocking bypasses device authentication.'**
  String get toolLockBiometricAutomaticWarning;

  /// No description provided for @totpChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get totpChangePassword;

  /// No description provided for @totpCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get totpCurrentPassword;

  /// No description provided for @totpNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get totpNewPassword;

  /// No description provided for @totpConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get totpConfirmNewPassword;

  /// No description provided for @totpChangePasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Update ToolLab on all devices and close the authenticator on the others until the change completes. If interrupted, unlock this device with the old password and resume here; do not reset it. Automatic and biometric unlock must be enabled again afterwards. Existing exports keep their original password.'**
  String get totpChangePasswordDescription;

  /// No description provided for @totpAdoptPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Update sync password'**
  String get totpAdoptPasswordTitle;

  /// No description provided for @totpAdoptPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'The backend password differs from this device. Enter the new password to verify the backend and update this device. Local accounts are kept. Automatic and biometric unlock must be enabled again afterwards.'**
  String get totpAdoptPasswordDescription;

  /// No description provided for @totpRotationPending.
  ///
  /// In en, this message translates to:
  /// **'Password change incomplete'**
  String get totpRotationPending;

  /// No description provided for @totpRotationPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep other devices closed. Sync stays paused until you resume the password change on this device.'**
  String get totpRotationPendingDescription;

  /// No description provided for @totpRotationResume.
  ///
  /// In en, this message translates to:
  /// **'Resume password change'**
  String get totpRotationResume;

  /// No description provided for @totpPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get totpPasswordChanged;

  /// No description provided for @totpPasswordWrongCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect'**
  String get totpPasswordWrongCurrent;

  /// No description provided for @totpPasswordSame.
  ///
  /// In en, this message translates to:
  /// **'Choose a different password'**
  String get totpPasswordSame;

  /// No description provided for @toolLockError.
  ///
  /// In en, this message translates to:
  /// **'Security operation failed: {error}'**
  String toolLockError(String error);

  /// No description provided for @toolLockBackupNeedsSetup.
  ///
  /// In en, this message translates to:
  /// **'Open the authenticator and complete encryption before exporting the database.'**
  String get toolLockBackupNeedsSetup;

  /// No description provided for @toolLockCleanupPending.
  ///
  /// In en, this message translates to:
  /// **'Database cleanup is waiting for another process. Close other ToolLab windows and try again.'**
  String get toolLockCleanupPending;

  /// No description provided for @totpSyncPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The authenticator sync password does not match the backend data. Use the same password on every device.'**
  String get totpSyncPasswordMismatch;

  /// No description provided for @totpSyncUnsupportedFormat.
  ///
  /// In en, this message translates to:
  /// **'The backend contains unsupported older authenticator sync data. It must be removed before syncing the new format.'**
  String get totpSyncUnsupportedFormat;

  /// No description provided for @totpSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get totpSyncNow;

  /// No description provided for @totpSyncNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sync is not set up in Settings'**
  String get totpSyncNotConfigured;

  /// No description provided for @totpSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String totpSyncFailed(String error);

  /// No description provided for @totpSyncFinished.
  ///
  /// In en, this message translates to:
  /// **'Sync finished. Pulled: {pulled}, Pushed: {pushed}, Deleted: {deleted}.'**
  String totpSyncFinished(int pulled, int pushed, int deleted);

  /// No description provided for @totpHotpNext.
  ///
  /// In en, this message translates to:
  /// **'Next code'**
  String get totpHotpNext;

  /// No description provided for @emfMapScanner.
  ///
  /// In en, this message translates to:
  /// **'Scanner'**
  String get emfMapScanner;

  /// No description provided for @emfMapAnomaly.
  ///
  /// In en, this message translates to:
  /// **'Anomaly Map'**
  String get emfMapAnomaly;

  /// No description provided for @emfMapRoom.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get emfMapRoom;

  /// No description provided for @emfMapWall.
  ///
  /// In en, this message translates to:
  /// **'Wall'**
  String get emfMapWall;

  /// No description provided for @emfMapStartScanning.
  ///
  /// In en, this message translates to:
  /// **'Start scanning to sample the magnetic field.'**
  String get emfMapStartScanning;

  /// No description provided for @emfMapSamples.
  ///
  /// In en, this message translates to:
  /// **'Samples: {count}'**
  String emfMapSamples(int count);

  /// No description provided for @emfMapClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get emfMapClear;

  /// No description provided for @toolNameSudoku.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get toolNameSudoku;

  /// No description provided for @toolDescSudoku.
  ///
  /// In en, this message translates to:
  /// **'Classic 9x9 Sudoku with endless puzzles and difficulty levels'**
  String get toolDescSudoku;

  /// No description provided for @sudokuNewGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get sudokuNewGame;

  /// No description provided for @sudokuDifficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get sudokuDifficultyEasy;

  /// No description provided for @sudokuDifficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sudokuDifficultyMedium;

  /// No description provided for @sudokuDifficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get sudokuDifficultyHard;

  /// No description provided for @sudokuDifficultyExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get sudokuDifficultyExpert;

  /// No description provided for @sudokuNotesOn.
  ///
  /// In en, this message translates to:
  /// **'Notes on'**
  String get sudokuNotesOn;

  /// No description provided for @sudokuNotesOff.
  ///
  /// In en, this message translates to:
  /// **'Notes off'**
  String get sudokuNotesOff;

  /// No description provided for @sudokuHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get sudokuHint;

  /// No description provided for @sudokuErase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get sudokuErase;

  /// No description provided for @sudokuUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get sudokuUndo;

  /// No description provided for @sudokuPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get sudokuPause;

  /// No description provided for @sudokuResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get sudokuResume;

  /// No description provided for @sudokuCompleted.
  ///
  /// In en, this message translates to:
  /// **'Puzzle complete!'**
  String get sudokuCompleted;

  /// No description provided for @sudokuHintsUsed.
  ///
  /// In en, this message translates to:
  /// **'Hints used: {count}'**
  String sudokuHintsUsed(int count);

  /// No description provided for @sudokuSelectDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Select difficulty'**
  String get sudokuSelectDifficulty;

  /// No description provided for @sudokuSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sudoku Settings'**
  String get sudokuSettingsTitle;

  /// No description provided for @sudokuHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get sudokuHaptics;

  /// No description provided for @sudokuHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on input'**
  String get sudokuHapticsSubtitle;

  /// No description provided for @sudokuHighlightConflicts.
  ///
  /// In en, this message translates to:
  /// **'Highlight conflicts'**
  String get sudokuHighlightConflicts;

  /// No description provided for @sudokuHighlightSameNumber.
  ///
  /// In en, this message translates to:
  /// **'Highlight same number'**
  String get sudokuHighlightSameNumber;

  /// No description provided for @sudokuShowTimer.
  ///
  /// In en, this message translates to:
  /// **'Show timer'**
  String get sudokuShowTimer;

  /// No description provided for @sudokuAutoCheck.
  ///
  /// In en, this message translates to:
  /// **'Auto-check mistakes'**
  String get sudokuAutoCheck;

  /// No description provided for @sudokuAutoNotes.
  ///
  /// In en, this message translates to:
  /// **'Auto notes'**
  String get sudokuAutoNotes;

  /// No description provided for @sudokuClearNotes.
  ///
  /// In en, this message translates to:
  /// **'Clear notes'**
  String get sudokuClearNotes;

  /// No description provided for @sudokuStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get sudokuStats;

  /// No description provided for @sudokuGamesPlayed.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get sudokuGamesPlayed;

  /// No description provided for @sudokuGamesWon.
  ///
  /// In en, this message translates to:
  /// **'Won'**
  String get sudokuGamesWon;

  /// No description provided for @sudokuBestTimes.
  ///
  /// In en, this message translates to:
  /// **'Best times'**
  String get sudokuBestTimes;

  /// No description provided for @sudokuCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get sudokuCurrentStreak;

  /// No description provided for @sudokuBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get sudokuBestStreak;

  /// No description provided for @sudokuPerfectGame.
  ///
  /// In en, this message translates to:
  /// **'Perfect — no mistakes or hints!'**
  String get sudokuPerfectGame;

  /// No description provided for @sudokuPlayAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get sudokuPlayAgain;

  /// No description provided for @sudokuChangeDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Change difficulty'**
  String get sudokuChangeDifficulty;

  /// No description provided for @sudokuPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get sudokuPausedTitle;

  /// No description provided for @sudokuTapToResume.
  ///
  /// In en, this message translates to:
  /// **'Tap to resume'**
  String get sudokuTapToResume;

  /// No description provided for @depotRiskTitle.
  ///
  /// In en, this message translates to:
  /// **'Risk and concentration'**
  String get depotRiskTitle;

  /// No description provided for @depotRiskLargestSummary.
  ///
  /// In en, this message translates to:
  /// **'Largest: {name} · {weight}'**
  String depotRiskLargestSummary(String name, String weight);

  /// No description provided for @depotRiskNoPositions.
  ///
  /// In en, this message translates to:
  /// **'No open positions'**
  String get depotRiskNoPositions;

  /// No description provided for @depotRiskPortfolioWeights.
  ///
  /// In en, this message translates to:
  /// **'Shares are percentages of the value of all open positions, not just the current filter.'**
  String get depotRiskPortfolioWeights;

  /// No description provided for @depotRiskCoverage.
  ///
  /// In en, this message translates to:
  /// **'Portfolio coverage: {weight}'**
  String depotRiskCoverage(String weight);

  /// No description provided for @depotRiskNoExposure.
  ///
  /// In en, this message translates to:
  /// **'No breakdown data'**
  String get depotRiskNoExposure;

  /// No description provided for @depotRiskMissingData.
  ///
  /// In en, this message translates to:
  /// **'Missing security breakdowns'**
  String get depotRiskMissingData;

  /// No description provided for @depotRiskOtherAssets.
  ///
  /// In en, this message translates to:
  /// **'Other asset types'**
  String get depotRiskOtherAssets;

  /// No description provided for @depotRiskOtherContributors.
  ///
  /// In en, this message translates to:
  /// **'Other contributing positions'**
  String get depotRiskOtherContributors;

  /// No description provided for @depotRiskOpenAllocation.
  ///
  /// In en, this message translates to:
  /// **'Open allocation'**
  String get depotRiskOpenAllocation;

  /// No description provided for @depotRiskUnderlying.
  ///
  /// In en, this message translates to:
  /// **'Largest known underlying holdings'**
  String get depotRiskUnderlying;

  /// No description provided for @depotRiskUnderlyingNote.
  ///
  /// In en, this message translates to:
  /// **'Direct stocks and available fund top holdings only. Fund exposure can be incomplete.'**
  String get depotRiskUnderlyingNote;

  /// No description provided for @depotRiskVia.
  ///
  /// In en, this message translates to:
  /// **'Via: {names}'**
  String depotRiskVia(String names);

  /// No description provided for @depotRiskValueChanges.
  ///
  /// In en, this message translates to:
  /// **'Value changes'**
  String get depotRiskValueChanges;

  /// No description provided for @depotRiskPeriod.
  ///
  /// In en, this message translates to:
  /// **'Value changes · {period}'**
  String depotRiskPeriod(String period);

  /// No description provided for @depotRiskNoHistory.
  ///
  /// In en, this message translates to:
  /// **'Not enough chart data for this period.'**
  String get depotRiskNoHistory;

  /// No description provided for @depotRiskTopThree.
  ///
  /// In en, this message translates to:
  /// **'Top three positions'**
  String get depotRiskTopThree;

  /// No description provided for @depotRiskCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get depotRiskCrypto;

  /// No description provided for @depotRiskCurrentDrawdown.
  ///
  /// In en, this message translates to:
  /// **'Current value drawdown'**
  String get depotRiskCurrentDrawdown;

  /// No description provided for @depotRiskMaxDrawdown.
  ///
  /// In en, this message translates to:
  /// **'Maximum value drawdown'**
  String get depotRiskMaxDrawdown;

  /// No description provided for @depotRiskBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best daily value change'**
  String get depotRiskBestDay;

  /// No description provided for @depotRiskWorstDay.
  ///
  /// In en, this message translates to:
  /// **'Worst daily value change'**
  String get depotRiskWorstDay;

  /// No description provided for @depotRiskCountry.
  ///
  /// In en, this message translates to:
  /// **'Largest known country'**
  String get depotRiskCountry;

  /// No description provided for @depotRiskSector.
  ///
  /// In en, this message translates to:
  /// **'Largest known sector'**
  String get depotRiskSector;

  /// No description provided for @depotYieldOnCost.
  ///
  /// In en, this message translates to:
  /// **'Net yield on cost (12 months): {value}'**
  String depotYieldOnCost(String value);

  /// No description provided for @depotDividendMonthlyEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated monthly average'**
  String get depotDividendMonthlyEstimate;

  /// No description provided for @depotQuoteUnknown.
  ///
  /// In en, this message translates to:
  /// **'Latest quote time unavailable'**
  String get depotQuoteUnknown;

  /// No description provided for @depotQuoteFreshness.
  ///
  /// In en, this message translates to:
  /// **'Latest quote: {date} · {status}'**
  String depotQuoteFreshness(String date, String status);

  /// No description provided for @depotQuoteRecent.
  ///
  /// In en, this message translates to:
  /// **'recent'**
  String get depotQuoteRecent;

  /// No description provided for @depotSyncStale.
  ///
  /// In en, this message translates to:
  /// **'stale'**
  String get depotSyncStale;

  /// No description provided for @depotQuoteStale.
  ///
  /// In en, this message translates to:
  /// **'over 24 hours old; markets may be closed'**
  String get depotQuoteStale;

  /// No description provided for @depotTaxExport.
  ///
  /// In en, this message translates to:
  /// **'Export selected year (CSV)'**
  String get depotTaxExport;

  /// No description provided for @depotTaxExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get depotTaxExportFailed;

  /// No description provided for @depotBenchmarkTitle.
  ///
  /// In en, this message translates to:
  /// **'Benchmark comparison'**
  String get depotBenchmarkTitle;

  /// No description provided for @depotBenchmarkNone.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get depotBenchmarkNone;

  /// No description provided for @depotBenchmarkPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio (estimated)'**
  String get depotBenchmarkPortfolio;

  /// No description provided for @depotBenchmarkDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference: {value} percentage points'**
  String depotBenchmarkDifference(String value);

  /// No description provided for @depotBenchmarkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Comparison unavailable for this period or currency.'**
  String get depotBenchmarkUnavailable;

  /// No description provided for @depotBenchmarkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load benchmark. Tap to retry.'**
  String get depotBenchmarkFailed;

  /// No description provided for @depotBenchmarkModeIndex.
  ///
  /// In en, this message translates to:
  /// **'Index %'**
  String get depotBenchmarkModeIndex;

  /// No description provided for @depotBenchmarkModeMoney.
  ///
  /// In en, this message translates to:
  /// **'With your money'**
  String get depotBenchmarkModeMoney;

  /// No description provided for @depotBenchmarkDepot.
  ///
  /// In en, this message translates to:
  /// **'Depot'**
  String get depotBenchmarkDepot;

  /// No description provided for @depotBenchmarkMoneyDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference: {value}'**
  String depotBenchmarkMoneyDifference(String value);

  /// No description provided for @depotBenchmarkMoneyHint.
  ///
  /// In en, this message translates to:
  /// **'Same deposits and withdrawals on the same days, all in the ETF. Your dividends count as withdrawals.'**
  String get depotBenchmarkMoneyHint;

  /// No description provided for @depotBenchmarkCurrency.
  ///
  /// In en, this message translates to:
  /// **'Benchmark currency must match the portfolio currency.'**
  String get depotBenchmarkCurrency;

  /// No description provided for @toolNameNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get toolNameNews;

  /// No description provided for @toolDescNews.
  ///
  /// In en, this message translates to:
  /// **'A timeline news reader with curated feeds and configurable sources'**
  String get toolDescNews;

  /// No description provided for @newsAddFeed.
  ///
  /// In en, this message translates to:
  /// **'Add feed'**
  String get newsAddFeed;

  /// No description provided for @newsAdding.
  ///
  /// In en, this message translates to:
  /// **'Checking feed…'**
  String get newsAdding;

  /// No description provided for @newsAddSource.
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get newsAddSource;

  /// No description provided for @newsAddSources.
  ///
  /// In en, this message translates to:
  /// **'Add sources'**
  String get newsAddSources;

  /// No description provided for @newsAllSources.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get newsAllSources;

  /// No description provided for @newsAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get newsAlreadyAdded;

  /// No description provided for @newsArticleFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The source did not return an article body. You can read the summary or open the original.'**
  String get newsArticleFailedBody;

  /// No description provided for @newsArticleFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load the full article'**
  String get newsArticleFailedTitle;

  /// No description provided for @newsArticleLinks.
  ///
  /// In en, this message translates to:
  /// **'Links in this article'**
  String get newsArticleLinks;

  /// No description provided for @newsArticleLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading article…'**
  String get newsArticleLoading;

  /// No description provided for @newsBrowseTab.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get newsBrowseTab;

  /// No description provided for @newsCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get newsCategoryAll;

  /// No description provided for @newsCategoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get newsCategoryBusiness;

  /// No description provided for @newsCategoryCulture.
  ///
  /// In en, this message translates to:
  /// **'Culture'**
  String get newsCategoryCulture;

  /// No description provided for @newsCategoryCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get newsCategoryCustom;

  /// No description provided for @newsCategoryGermany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get newsCategoryGermany;

  /// No description provided for @newsCategoryScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get newsCategoryScience;

  /// No description provided for @newsCategorySport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get newsCategorySport;

  /// No description provided for @newsCategoryTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get newsCategoryTechnology;

  /// No description provided for @newsCategoryTop.
  ///
  /// In en, this message translates to:
  /// **'Top stories'**
  String get newsCategoryTop;

  /// No description provided for @newsCategoryWorld.
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get newsCategoryWorld;

  /// No description provided for @newsClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cached articles'**
  String get newsClearCache;

  /// No description provided for @newsClearCacheBody.
  ///
  /// In en, this message translates to:
  /// **'All downloaded stories and read marks will be removed.'**
  String get newsClearCacheBody;

  /// No description provided for @newsClearCacheDone.
  ///
  /// In en, this message translates to:
  /// **'Cached articles cleared'**
  String get newsClearCacheDone;

  /// No description provided for @newsClearCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes downloaded articles and read marks. Sources stay.'**
  String get newsClearCacheSubtitle;

  /// No description provided for @newsClearCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear cached articles?'**
  String get newsClearCacheTitle;

  /// No description provided for @newsCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a feed URL. Feeds from most news sites work.'**
  String get newsCustomHint;

  /// No description provided for @newsCustomNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get newsCustomNameOptional;

  /// No description provided for @newsCustomSection.
  ///
  /// In en, this message translates to:
  /// **'Custom RSS or Atom feed'**
  String get newsCustomSection;

  /// No description provided for @newsCustomTab.
  ///
  /// In en, this message translates to:
  /// **'By URL'**
  String get newsCustomTab;

  /// No description provided for @newsDataSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get newsDataSection;

  /// No description provided for @newsDeleteSourceBody.
  ///
  /// In en, this message translates to:
  /// **'This removes {name} and its cached articles.'**
  String newsDeleteSourceBody(String name);

  /// No description provided for @newsDeleteSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove source?'**
  String get newsDeleteSourceTitle;

  /// No description provided for @newsEditSource.
  ///
  /// In en, this message translates to:
  /// **'Edit source'**
  String get newsEditSource;

  /// No description provided for @newsErrorHttpStatus.
  ///
  /// In en, this message translates to:
  /// **'The source answered with HTTP {status}'**
  String newsErrorHttpStatus(String status);

  /// No description provided for @newsErrorInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid feed URL'**
  String get newsErrorInvalidUrl;

  /// No description provided for @newsErrorInvalidXml.
  ///
  /// In en, this message translates to:
  /// **'The feed is not valid XML'**
  String get newsErrorInvalidXml;

  /// No description provided for @newsErrorNoArticleBody.
  ///
  /// In en, this message translates to:
  /// **'Could not find the article text'**
  String get newsErrorNoArticleBody;

  /// No description provided for @newsErrorNoEntries.
  ///
  /// In en, this message translates to:
  /// **'The feed has no entries'**
  String get newsErrorNoEntries;

  /// No description provided for @newsErrorNotAFeed.
  ///
  /// In en, this message translates to:
  /// **'Not an RSS or Atom feed'**
  String get newsErrorNotAFeed;

  /// No description provided for @newsErrorNotHtml.
  ///
  /// In en, this message translates to:
  /// **'The source is not a web page'**
  String get newsErrorNotHtml;

  /// No description provided for @newsErrorTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The response is too large'**
  String get newsErrorTooLarge;

  /// No description provided for @newsErrorUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the source'**
  String get newsErrorUnreachable;

  /// No description provided for @newsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get newsOpenFailed;

  /// No description provided for @newsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the source'**
  String get newsSaveFailed;

  /// No description provided for @newsEmptyNoArticlesBody.
  ///
  /// In en, this message translates to:
  /// **'Pull down or tap refresh to fetch the latest stories.'**
  String get newsEmptyNoArticlesBody;

  /// No description provided for @newsEmptyNoArticlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to read yet'**
  String get newsEmptyNoArticlesTitle;

  /// No description provided for @newsEmptyNoSourcesBody.
  ///
  /// In en, this message translates to:
  /// **'Add RSS feeds or pick from well-known publishers to build your timeline.'**
  String get newsEmptyNoSourcesBody;

  /// No description provided for @newsEmptyNoSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'No news sources yet'**
  String get newsEmptyNoSourcesTitle;

  /// No description provided for @newsEmptyNoUnreadBody.
  ///
  /// In en, this message translates to:
  /// **'There are no unread articles in this selection.'**
  String get newsEmptyNoUnreadBody;

  /// No description provided for @newsEmptyNoUnreadTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get newsEmptyNoUnreadTitle;

  /// No description provided for @newsHideRead.
  ///
  /// In en, this message translates to:
  /// **'Hide read articles'**
  String get newsHideRead;

  /// No description provided for @newsHideReadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the timeline to unread stories'**
  String get newsHideReadSubtitle;

  /// No description provided for @newsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get newsMarkAllRead;

  /// No description provided for @newsMarkAllReadDone.
  ///
  /// In en, this message translates to:
  /// **'All articles marked as read'**
  String get newsMarkAllReadDone;

  /// No description provided for @newsMarkReadAndRefresh.
  ///
  /// In en, this message translates to:
  /// **'Mark as read and refresh'**
  String get newsMarkReadAndRefresh;

  /// No description provided for @newsMarkReadOnScroll.
  ///
  /// In en, this message translates to:
  /// **'Mark as read while scrolling'**
  String get newsMarkReadOnScroll;

  /// No description provided for @newsMarkReadOnScrollSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Articles you scroll past are marked as read'**
  String get newsMarkReadOnScrollSubtitle;

  /// No description provided for @newsNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching sources'**
  String get newsNoSearchResults;

  /// No description provided for @newsOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get newsOpenInBrowser;

  /// No description provided for @newsPlayVideo.
  ///
  /// In en, this message translates to:
  /// **'Play video'**
  String get newsPlayVideo;

  /// No description provided for @newsPlayVideoNumber.
  ///
  /// In en, this message translates to:
  /// **'Play video {number}'**
  String newsPlayVideoNumber(int number);

  /// No description provided for @newsVideoFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the video.'**
  String get newsVideoFailed;

  /// No description provided for @newsShareLink.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get newsShareLink;

  /// No description provided for @newsShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share the link.'**
  String get newsShareFailed;

  /// No description provided for @newsCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get newsCopyLink;

  /// No description provided for @newsLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get newsLinkCopied;

  /// No description provided for @newsCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the link.'**
  String get newsCopyFailed;

  /// No description provided for @newsOpenOriginal.
  ///
  /// In en, this message translates to:
  /// **'Open original'**
  String get newsOpenOriginal;

  /// No description provided for @newsReadingMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String newsReadingMinutes(int minutes);

  /// No description provided for @newsReaderSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get newsReaderSummaryLabel;

  /// No description provided for @newsReaderFontSmaller.
  ///
  /// In en, this message translates to:
  /// **'Decrease text size'**
  String get newsReaderFontSmaller;

  /// No description provided for @newsReaderFontLarger.
  ///
  /// In en, this message translates to:
  /// **'Increase text size'**
  String get newsReaderFontLarger;

  /// No description provided for @newsListTextSize.
  ///
  /// In en, this message translates to:
  /// **'List text size'**
  String get newsListTextSize;

  /// No description provided for @newsReadingSection.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get newsReadingSection;

  /// No description provided for @newsReadOnSource.
  ///
  /// In en, this message translates to:
  /// **'Read on {source}'**
  String newsReadOnSource(String source);

  /// No description provided for @newsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get newsRefresh;

  /// No description provided for @newsRefreshAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} new articles'**
  String newsRefreshAdded(int count);

  /// No description provided for @newsRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} sources could not be refreshed'**
  String newsRefreshFailed(int count);

  /// No description provided for @newsRefreshNoNew.
  ///
  /// In en, this message translates to:
  /// **'No new articles'**
  String get newsRefreshNoNew;

  /// No description provided for @newsRefreshOnOpen.
  ///
  /// In en, this message translates to:
  /// **'Refresh when opened'**
  String get newsRefreshOnOpen;

  /// No description provided for @newsRefreshOnOpenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fetch new stories at most every 10 minutes'**
  String get newsRefreshOnOpenSubtitle;

  /// No description provided for @newsSearchSources.
  ///
  /// In en, this message translates to:
  /// **'Search publishers and categories'**
  String get newsSearchSources;

  /// No description provided for @newsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'News settings'**
  String get newsSettingsTitle;

  /// No description provided for @newsShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get newsShowAll;

  /// No description provided for @newsSourceAdded.
  ///
  /// In en, this message translates to:
  /// **'Source added'**
  String get newsSourceAdded;

  /// No description provided for @newsSourceCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get newsSourceCategory;

  /// No description provided for @newsSourceDeleted.
  ///
  /// In en, this message translates to:
  /// **'Source removed'**
  String get newsSourceDeleted;

  /// No description provided for @newsSourceEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get newsSourceEnabled;

  /// No description provided for @newsSourceExists.
  ///
  /// In en, this message translates to:
  /// **'This feed is already in your list'**
  String get newsSourceExists;

  /// No description provided for @newsSourceInvalid.
  ///
  /// In en, this message translates to:
  /// **'That feed could not be read'**
  String get newsSourceInvalid;

  /// No description provided for @newsSourceInvalidDetail.
  ///
  /// In en, this message translates to:
  /// **'Could not read feed: {error}'**
  String newsSourceInvalidDetail(String error);

  /// No description provided for @newsSourceInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http or https feed URL'**
  String get newsSourceInvalidUrl;

  /// No description provided for @newsSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get newsSourceLabel;

  /// No description provided for @newsSourceName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get newsSourceName;

  /// No description provided for @newsSourceNeverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Never updated'**
  String get newsSourceNeverUpdated;

  /// No description provided for @newsSourceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a feed URL'**
  String get newsSourceRequired;

  /// No description provided for @newsSourcesSection.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get newsSourcesSection;

  /// No description provided for @newsSourcesSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Enable, edit or remove the feeds in your timeline.'**
  String get newsSourcesSectionHint;

  /// No description provided for @newsSourceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String newsSourceUpdated(String time);

  /// No description provided for @newsSourceUrl.
  ///
  /// In en, this message translates to:
  /// **'Feed URL'**
  String get newsSourceUrl;

  /// No description provided for @newsSourceUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://example.com/feed.xml'**
  String get newsSourceUrlHint;

  /// No description provided for @newsTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String newsTimeDaysAgo(int count);

  /// No description provided for @newsTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String newsTimeHoursAgo(int count);

  /// No description provided for @newsTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get newsTimeJustNow;

  /// No description provided for @newsTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String newsTimeMinutesAgo(int count);

  /// No description provided for @newsTimeYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get newsTimeYesterday;

  /// No description provided for @newsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get newsToday;

  /// No description provided for @newsUnknownSource.
  ///
  /// In en, this message translates to:
  /// **'Unknown source'**
  String get newsUnknownSource;

  /// No description provided for @newsUnreadOnly.
  ///
  /// In en, this message translates to:
  /// **'Unread only'**
  String get newsUnreadOnly;

  /// No description provided for @newsYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get newsYesterday;

  /// No description provided for @webLoginReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get webLoginReload;

  /// No description provided for @videoPlayerFailed.
  ///
  /// In en, this message translates to:
  /// **'This video could not be played'**
  String get videoPlayerFailed;

  /// No description provided for @videoPlayerPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get videoPlayerPlay;

  /// No description provided for @videoPlayerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get videoPlayerPause;

  /// No description provided for @videoPlayerMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get videoPlayerMute;

  /// No description provided for @videoPlayerUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get videoPlayerUnmute;

  /// No description provided for @videoPlayerBack.
  ///
  /// In en, this message translates to:
  /// **'Back {seconds} s'**
  String videoPlayerBack(int seconds);

  /// No description provided for @videoPlayerForward.
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds} s'**
  String videoPlayerForward(int seconds);

  /// No description provided for @videoPlayerLive.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get videoPlayerLive;

  /// No description provided for @videoPlayerCopyFrame.
  ///
  /// In en, this message translates to:
  /// **'Copy frame to clipboard'**
  String get videoPlayerCopyFrame;

  /// No description provided for @videoPlayerQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get videoPlayerQuality;

  /// No description provided for @videoPlayerQualityAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get videoPlayerQualityAuto;

  /// No description provided for @videoSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Video player'**
  String get videoSettingsTitle;

  /// No description provided for @coreSettingsDialogVideoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skipping, speed, gestures and playback options'**
  String get coreSettingsDialogVideoSubtitle;

  /// No description provided for @videoSettingsSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip length'**
  String get videoSettingsSkip;

  /// No description provided for @videoSettingsSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Skip buttons, swipes, double-tap, notification and media keys'**
  String get videoSettingsSkipHint;

  /// No description provided for @videoSettingsSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String videoSettingsSeconds(int seconds);

  /// No description provided for @videoSettingsSpeed.
  ///
  /// In en, this message translates to:
  /// **'Default speed'**
  String get videoSettingsSpeed;

  /// No description provided for @videoSettingsDoubleTap.
  ///
  /// In en, this message translates to:
  /// **'Double-tap'**
  String get videoSettingsDoubleTap;

  /// No description provided for @videoSettingsDoubleTapSides.
  ///
  /// In en, this message translates to:
  /// **'Sides skip, middle plays/pauses'**
  String get videoSettingsDoubleTapSides;

  /// No description provided for @videoSettingsDoubleTapPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play/pause anywhere'**
  String get videoSettingsDoubleTapPlayPause;

  /// No description provided for @videoSettingsDoubleTapOff.
  ///
  /// In en, this message translates to:
  /// **'Off (tap shows the controls without delay)'**
  String get videoSettingsDoubleTapOff;

  /// No description provided for @videoSettingsPip.
  ///
  /// In en, this message translates to:
  /// **'Picture-in-picture when leaving'**
  String get videoSettingsPip;

  /// No description provided for @videoSettingsPipHint.
  ///
  /// In en, this message translates to:
  /// **'Keep playing in a floating window when you leave the app'**
  String get videoSettingsPipHint;

  /// No description provided for @videoSettingsMediaControls.
  ///
  /// In en, this message translates to:
  /// **'Media controls'**
  String get videoSettingsMediaControls;

  /// No description provided for @videoSettingsMediaControlsHint.
  ///
  /// In en, this message translates to:
  /// **'Playback notification, media keys and system media controls'**
  String get videoSettingsMediaControlsHint;

  /// No description provided for @videoSettingsHardwareDecoding.
  ///
  /// In en, this message translates to:
  /// **'Hardware decoding'**
  String get videoSettingsHardwareDecoding;

  /// No description provided for @videoSettingsHardwareDecodingHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off if videos show artifacts or stay black'**
  String get videoSettingsHardwareDecodingHint;

  /// No description provided for @videoSettingsSwipeSkip.
  ///
  /// In en, this message translates to:
  /// **'Swipe to skip'**
  String get videoSettingsSwipeSkip;

  /// No description provided for @videoSettingsSwipeSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe left or right on the video'**
  String get videoSettingsSwipeSkipHint;

  /// No description provided for @videoSettingsSwipeVolume.
  ///
  /// In en, this message translates to:
  /// **'Swipe for volume'**
  String get videoSettingsSwipeVolume;

  /// No description provided for @videoSettingsSwipeVolumeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe up or down on the video'**
  String get videoSettingsSwipeVolumeHint;

  /// No description provided for @videoSettingsSwipeBrightness.
  ///
  /// In en, this message translates to:
  /// **'Swipe for brightness'**
  String get videoSettingsSwipeBrightness;

  /// No description provided for @videoSettingsSwipeBrightnessHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe up or down on the left half; volume moves to the right half'**
  String get videoSettingsSwipeBrightnessHint;

  /// No description provided for @videoSettingsVolumeTarget.
  ///
  /// In en, this message translates to:
  /// **'Volume swipe changes'**
  String get videoSettingsVolumeTarget;

  /// No description provided for @videoSettingsVolumeSystem.
  ///
  /// In en, this message translates to:
  /// **'Media volume of the device'**
  String get videoSettingsVolumeSystem;

  /// No description provided for @videoSettingsVolumePlayer.
  ///
  /// In en, this message translates to:
  /// **'Player volume only'**
  String get videoSettingsVolumePlayer;

  /// No description provided for @videoSettingsSectionGestures.
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get videoSettingsSectionGestures;

  /// No description provided for @videoSettingsSectionPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get videoSettingsSectionPlayback;

  /// No description provided for @videoSettingsSectionSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles & audio'**
  String get videoSettingsSectionSubtitles;

  /// No description provided for @videoSettingsSectionSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get videoSettingsSectionSystem;

  /// No description provided for @videoSettingsArrowSeek.
  ///
  /// In en, this message translates to:
  /// **'Arrow key step'**
  String get videoSettingsArrowSeek;

  /// No description provided for @videoSettingsArrowSeekHint.
  ///
  /// In en, this message translates to:
  /// **'Left and right arrow keys and the TV remote'**
  String get videoSettingsArrowSeekHint;

  /// No description provided for @videoSettingsHideDelay.
  ///
  /// In en, this message translates to:
  /// **'Hide controls after'**
  String get videoSettingsHideDelay;

  /// No description provided for @videoSettingsSubtitleSize.
  ///
  /// In en, this message translates to:
  /// **'Subtitle size'**
  String get videoSettingsSubtitleSize;

  /// No description provided for @videoSettingsSubtitleBackground.
  ///
  /// In en, this message translates to:
  /// **'Subtitle background'**
  String get videoSettingsSubtitleBackground;

  /// No description provided for @videoSettingsSubtitleBackgroundHint.
  ///
  /// In en, this message translates to:
  /// **'Dark box behind the text instead of an outline'**
  String get videoSettingsSubtitleBackgroundHint;

  /// No description provided for @videoSettingsSidecar.
  ///
  /// In en, this message translates to:
  /// **'Load subtitle files automatically'**
  String get videoSettingsSidecar;

  /// No description provided for @videoSettingsSidecarHint.
  ///
  /// In en, this message translates to:
  /// **'Subtitle files next to the video with the same name, like movie.en.srt'**
  String get videoSettingsSidecarHint;

  /// No description provided for @videoSettingsAudioLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred audio language'**
  String get videoSettingsAudioLanguage;

  /// No description provided for @videoSettingsSubtitleLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred subtitle language'**
  String get videoSettingsSubtitleLanguage;

  /// No description provided for @videoSettingsLanguageDefault.
  ///
  /// In en, this message translates to:
  /// **'As in the file'**
  String get videoSettingsLanguageDefault;

  /// No description provided for @videoSettingsLongPressHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press the video to play at 2× while held, pinch to zoom'**
  String get videoSettingsLongPressHint;

  /// No description provided for @videoSettingsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get videoSettingsReset;

  /// No description provided for @videoSettingsResetMessage.
  ///
  /// In en, this message translates to:
  /// **'Reset all video player settings to their defaults?'**
  String get videoSettingsResetMessage;

  /// No description provided for @videoSettingsResume.
  ///
  /// In en, this message translates to:
  /// **'Resume where you left off'**
  String get videoSettingsResume;

  /// No description provided for @videoSettingsResumeHint.
  ///
  /// In en, this message translates to:
  /// **'Videos from the Video Player and the file manager continue at the last position'**
  String get videoSettingsResumeHint;

  /// No description provided for @videoSettingsPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent} %'**
  String videoSettingsPercent(int percent);

  /// No description provided for @videoPlayerSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get videoPlayerSpeed;

  /// No description provided for @videoPlayerSpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get videoPlayerSpeedNormal;

  /// No description provided for @videoPlayerTracks.
  ///
  /// In en, this message translates to:
  /// **'Audio & subtitles'**
  String get videoPlayerTracks;

  /// No description provided for @videoPlayerAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get videoPlayerAudio;

  /// No description provided for @videoPlayerSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get videoPlayerSubtitles;

  /// No description provided for @videoPlayerSubtitlesOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get videoPlayerSubtitlesOff;

  /// No description provided for @videoPlayerLoadSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Load subtitle file…'**
  String get videoPlayerLoadSubtitles;

  /// No description provided for @videoPlayerSync.
  ///
  /// In en, this message translates to:
  /// **'Sync…'**
  String get videoPlayerSync;

  /// No description provided for @videoPlayerSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio & subtitle sync'**
  String get videoPlayerSyncTitle;

  /// No description provided for @videoPlayerSubtitleDelay.
  ///
  /// In en, this message translates to:
  /// **'Subtitle delay'**
  String get videoPlayerSubtitleDelay;

  /// No description provided for @videoPlayerAudioDelay.
  ///
  /// In en, this message translates to:
  /// **'Audio delay'**
  String get videoPlayerAudioDelay;

  /// No description provided for @videoPlayerDelayEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get videoPlayerDelayEarlier;

  /// No description provided for @videoPlayerDelayLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get videoPlayerDelayLater;

  /// No description provided for @videoPlayerSubtitleFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the subtitle file'**
  String get videoPlayerSubtitleFailed;

  /// No description provided for @videoPlayerTrack.
  ///
  /// In en, this message translates to:
  /// **'Track {number}'**
  String videoPlayerTrack(int number);

  /// No description provided for @videoPlayerVolume.
  ///
  /// In en, this message translates to:
  /// **'{percent} %'**
  String videoPlayerVolume(int percent);

  /// No description provided for @videoPlayerPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous video'**
  String get videoPlayerPrevious;

  /// No description provided for @videoPlayerNext.
  ///
  /// In en, this message translates to:
  /// **'Next video'**
  String get videoPlayerNext;

  /// No description provided for @videoPlayerBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness {percent} %'**
  String videoPlayerBrightness(int percent);

  /// No description provided for @videoPlayerZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom {percent} %'**
  String videoPlayerZoom(int percent);

  /// No description provided for @videoPlayerHoldSpeed.
  ///
  /// In en, this message translates to:
  /// **'{speed}× while held'**
  String videoPlayerHoldSpeed(int speed);

  /// No description provided for @videoPlayerInfo.
  ///
  /// In en, this message translates to:
  /// **'Video info'**
  String get videoPlayerInfo;

  /// No description provided for @videoPlayerInfoSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get videoPlayerInfoSource;

  /// No description provided for @videoPlayerInfoFileSize.
  ///
  /// In en, this message translates to:
  /// **'File size'**
  String get videoPlayerInfoFileSize;

  /// No description provided for @videoPlayerInfoResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get videoPlayerInfoResolution;

  /// No description provided for @videoPlayerInfoDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get videoPlayerInfoDuration;

  /// No description provided for @videoPlayerInfoVideoCodec.
  ///
  /// In en, this message translates to:
  /// **'Video codec'**
  String get videoPlayerInfoVideoCodec;

  /// No description provided for @videoPlayerInfoDecoder.
  ///
  /// In en, this message translates to:
  /// **'Decoder'**
  String get videoPlayerInfoDecoder;

  /// No description provided for @videoPlayerInfoFrameRate.
  ///
  /// In en, this message translates to:
  /// **'Frame rate'**
  String get videoPlayerInfoFrameRate;

  /// No description provided for @videoPlayerInfoVideoBitrate.
  ///
  /// In en, this message translates to:
  /// **'Video bitrate'**
  String get videoPlayerInfoVideoBitrate;

  /// No description provided for @videoPlayerInfoAudioCodec.
  ///
  /// In en, this message translates to:
  /// **'Audio codec'**
  String get videoPlayerInfoAudioCodec;

  /// No description provided for @videoPlayerInfoSampleRate.
  ///
  /// In en, this message translates to:
  /// **'Sample rate'**
  String get videoPlayerInfoSampleRate;

  /// No description provided for @videoPlayerInfoChannels.
  ///
  /// In en, this message translates to:
  /// **'Audio channels'**
  String get videoPlayerInfoChannels;

  /// No description provided for @videoPlayerInfoAudioBitrate.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate'**
  String get videoPlayerInfoAudioBitrate;

  /// No description provided for @videoPlayerPictureInPicture.
  ///
  /// In en, this message translates to:
  /// **'Picture-in-picture'**
  String get videoPlayerPictureInPicture;

  /// No description provided for @videoPlayerNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get videoPlayerNotificationTitle;

  /// No description provided for @videoPlayerQualityFallback.
  ///
  /// In en, this message translates to:
  /// **'Not loading, switched to {quality}'**
  String videoPlayerQualityFallback(String quality);

  /// No description provided for @toolNameXFeed.
  ///
  /// In en, this message translates to:
  /// **'X Feed'**
  String get toolNameXFeed;

  /// No description provided for @toolDescXFeed.
  ///
  /// In en, this message translates to:
  /// **'Your X timeline without ads, with native video playback and sharing'**
  String get toolDescXFeed;

  /// No description provided for @xFeedForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get xFeedForYou;

  /// No description provided for @xFeedFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get xFeedFollowing;

  /// No description provided for @xFeedBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get xFeedBookmarks;

  /// No description provided for @xFeedBookmarksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get xFeedBookmarksEmpty;

  /// No description provided for @xFeedNoMorePosts.
  ///
  /// In en, this message translates to:
  /// **'No more posts'**
  String get xFeedNoMorePosts;

  /// No description provided for @xFeedLoadMoreAgain.
  ///
  /// In en, this message translates to:
  /// **'Try loading more'**
  String get xFeedLoadMoreAgain;

  /// No description provided for @xFeedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get xFeedEmpty;

  /// No description provided for @xFeedRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get xFeedRefresh;

  /// No description provided for @xFeedMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get xFeedMoreActions;

  /// No description provided for @xFeedPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get xFeedPostTitle;

  /// No description provided for @xFeedPosts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get xFeedPosts;

  /// No description provided for @xFeedMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get xFeedMedia;

  /// No description provided for @xFeedNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get xFeedNow;

  /// No description provided for @xFeedMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String xFeedMinutesShort(int minutes);

  /// No description provided for @xFeedHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String xFeedHoursShort(int hours);

  /// No description provided for @xFeedBroadcastReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get xFeedBroadcastReplay;

  /// No description provided for @xFeedBroadcastUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get xFeedBroadcastUpcoming;

  /// No description provided for @xFeedBroadcastTitle.
  ///
  /// In en, this message translates to:
  /// **'Live broadcast'**
  String get xFeedBroadcastTitle;

  /// No description provided for @xFeedBroadcastLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading broadcast…'**
  String get xFeedBroadcastLoading;

  /// No description provided for @xFeedBroadcastFailed.
  ///
  /// In en, this message translates to:
  /// **'This broadcast could not be loaded'**
  String get xFeedBroadcastFailed;

  /// No description provided for @xFeedBroadcastNotStarted.
  ///
  /// In en, this message translates to:
  /// **'This broadcast has not started yet'**
  String get xFeedBroadcastNotStarted;

  /// No description provided for @xFeedBroadcastGeoblocked.
  ///
  /// In en, this message translates to:
  /// **'This broadcast is not available in your region'**
  String get xFeedBroadcastGeoblocked;

  /// No description provided for @xFeedGifBadge.
  ///
  /// In en, this message translates to:
  /// **'GIF'**
  String get xFeedGifBadge;

  /// No description provided for @xFeedReplyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to @{handle}'**
  String xFeedReplyingTo(String handle);

  /// No description provided for @xFeedSeenSent.
  ///
  /// In en, this message translates to:
  /// **'Seen, reported to X'**
  String get xFeedSeenSent;

  /// No description provided for @xFeedSeenPending.
  ///
  /// In en, this message translates to:
  /// **'Seen, not yet sent to X'**
  String get xFeedSeenPending;

  /// No description provided for @xFeedReposted.
  ///
  /// In en, this message translates to:
  /// **'{name} reposted'**
  String xFeedReposted(String name);

  /// No description provided for @xFeedFollowingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} following'**
  String xFeedFollowingCount(String count);

  /// No description provided for @xFeedFollowersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} followers'**
  String xFeedFollowersCount(String count);

  /// No description provided for @xFeedReplies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get xFeedReplies;

  /// No description provided for @xFeedRepost.
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get xFeedRepost;

  /// No description provided for @xFeedUndoRepost.
  ///
  /// In en, this message translates to:
  /// **'Undo repost'**
  String get xFeedUndoRepost;

  /// No description provided for @xFeedLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get xFeedLike;

  /// No description provided for @xFeedUnlike.
  ///
  /// In en, this message translates to:
  /// **'Unlike'**
  String get xFeedUnlike;

  /// No description provided for @xFeedBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get xFeedBookmark;

  /// No description provided for @xFeedRemoveBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get xFeedRemoveBookmark;

  /// No description provided for @xFeedActionFailed.
  ///
  /// In en, this message translates to:
  /// **'X did not accept that action'**
  String get xFeedActionFailed;

  /// No description provided for @xFeedPlayMedia.
  ///
  /// In en, this message translates to:
  /// **'Play video'**
  String get xFeedPlayMedia;

  /// No description provided for @xFeedViewImage.
  ///
  /// In en, this message translates to:
  /// **'View image'**
  String get xFeedViewImage;

  /// No description provided for @xFeedShareMedia.
  ///
  /// In en, this message translates to:
  /// **'Share media'**
  String get xFeedShareMedia;

  /// No description provided for @xFeedSaveMedia.
  ///
  /// In en, this message translates to:
  /// **'Save media'**
  String get xFeedSaveMedia;

  /// No description provided for @xFeedCopyImage.
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get xFeedCopyImage;

  /// No description provided for @xFeedCopyMediaLink.
  ///
  /// In en, this message translates to:
  /// **'Copy video link'**
  String get xFeedCopyMediaLink;

  /// No description provided for @xFeedShareLink.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get xFeedShareLink;

  /// No description provided for @xFeedTranslateTo.
  ///
  /// In en, this message translates to:
  /// **'Translate posts to'**
  String get xFeedTranslateTo;

  /// No description provided for @xFeedTranslateToApp.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get xFeedTranslateToApp;

  /// No description provided for @xFeedAutoTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate automatically'**
  String get xFeedAutoTranslate;

  /// No description provided for @xFeedAutoTranslateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Posts in other languages than English and German, one at a time as they come into view'**
  String get xFeedAutoTranslateSubtitle;

  /// No description provided for @xFeedTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate post'**
  String get xFeedTranslate;

  /// No description provided for @xFeedShowOriginal.
  ///
  /// In en, this message translates to:
  /// **'Show original'**
  String get xFeedShowOriginal;

  /// No description provided for @xFeedTranslatedFrom.
  ///
  /// In en, this message translates to:
  /// **'Translated from {language}'**
  String xFeedTranslatedFrom(String language);

  /// No description provided for @xFeedTranslationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No translation available'**
  String get xFeedTranslationUnavailable;

  /// No description provided for @xFeedCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get xFeedCopyLink;

  /// No description provided for @xFeedLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get xFeedLinkCopied;

  /// No description provided for @xFeedOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get xFeedOpenInBrowser;

  /// No description provided for @xFeedOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'No app can open this link'**
  String get xFeedOpenFailed;

  /// No description provided for @xFeedViewProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile of @{handle}'**
  String xFeedViewProfile(String handle);

  /// No description provided for @xFeedDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get xFeedDownloading;

  /// No description provided for @xFeedDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get xFeedDownloadFailed;

  /// No description provided for @xFeedSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search X'**
  String get xFeedSearchHint;

  /// No description provided for @xFeedSearchTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get xFeedSearchTop;

  /// No description provided for @xFeedSearchLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get xFeedSearchLatest;

  /// No description provided for @xFeedSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get xFeedSearchEmpty;

  /// No description provided for @xFeedErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'X rejected the session. Log in again.'**
  String get xFeedErrorUnauthorized;

  /// No description provided for @xFeedErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'X is rate limiting requests. Try again in a few minutes.'**
  String get xFeedErrorRateLimited;

  /// No description provided for @xFeedErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not reach X. Check the connection.'**
  String get xFeedErrorNetwork;

  /// No description provided for @xFeedErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'X changed its web API. Refresh the API data in settings, or try again later.'**
  String get xFeedErrorUnsupported;

  /// No description provided for @xFeedErrorServer.
  ///
  /// In en, this message translates to:
  /// **'X answered with an error'**
  String get xFeedErrorServer;

  /// No description provided for @xFeedLoginIntro.
  ///
  /// In en, this message translates to:
  /// **'Log in to your X account to see your timeline'**
  String get xFeedLoginIntro;

  /// No description provided for @xFeedLoginPrivacy.
  ///
  /// In en, this message translates to:
  /// **'The session stays on this device in secure storage. The app talks to x.com directly, like a browser would.'**
  String get xFeedLoginPrivacy;

  /// No description provided for @xFeedSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your X session has ended. Log in again.'**
  String get xFeedSessionExpired;

  /// No description provided for @xFeedLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to X'**
  String get xFeedLoginTitle;

  /// No description provided for @xFeedLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get xFeedLogIn;

  /// No description provided for @xFeedLogInAgain.
  ///
  /// In en, this message translates to:
  /// **'Log in again'**
  String get xFeedLogInAgain;

  /// No description provided for @xFeedLogInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Opens x.com\'s own login page inside the app'**
  String get xFeedLogInSubtitle;

  /// No description provided for @xFeedLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Logged in'**
  String get xFeedLoggedIn;

  /// No description provided for @xFeedLoggedInAs.
  ///
  /// In en, this message translates to:
  /// **'Logged in as @{handle}'**
  String xFeedLoggedInAs(String handle);

  /// No description provided for @xFeedLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get xFeedLogOut;

  /// No description provided for @xFeedLogOutBody.
  ///
  /// In en, this message translates to:
  /// **'Removes the X session from this device.'**
  String get xFeedLogOutBody;

  /// No description provided for @xFeedPasteSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter session cookies'**
  String get xFeedPasteSessionTitle;

  /// No description provided for @xFeedPasteSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy auth_token and ct0 from a logged-in browser'**
  String get xFeedPasteSessionSubtitle;

  /// No description provided for @xFeedPasteSessionHint.
  ///
  /// In en, this message translates to:
  /// **'In a browser where you are logged in to x.com, open the developer tools, go to Application (Storage) › Cookies › https://x.com and copy the values of auth_token and ct0.'**
  String get xFeedPasteSessionHint;

  /// No description provided for @xFeedPairReceiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in from your phone'**
  String get xFeedPairReceiveTitle;

  /// No description provided for @xFeedPairReceiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a code here and scan it with ToolLab on a logged-in phone'**
  String get xFeedPairReceiveSubtitle;

  /// No description provided for @xFeedPairReceiveHint.
  ///
  /// In en, this message translates to:
  /// **'On your phone, open ToolLab › X Feed › Settings › Send login to a TV, then scan this code. Both devices must be on the same network.'**
  String get xFeedPairReceiveHint;

  /// No description provided for @xFeedPairNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'This device has no network address to receive the login on.'**
  String get xFeedPairNoNetwork;

  /// No description provided for @xFeedPairFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start receiving the login'**
  String get xFeedPairFailed;

  /// No description provided for @xFeedPairSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send login to a TV'**
  String get xFeedPairSendTitle;

  /// No description provided for @xFeedPairSendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the code a TV shows under Log in from your phone'**
  String get xFeedPairSendSubtitle;

  /// No description provided for @xFeedPairSendHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the code on the TV. The login is sent encrypted over your local network.'**
  String get xFeedPairSendHint;

  /// No description provided for @xFeedPairSent.
  ///
  /// In en, this message translates to:
  /// **'Login sent to the TV'**
  String get xFeedPairSent;

  /// No description provided for @xFeedPairSendFailed.
  ///
  /// In en, this message translates to:
  /// **'The TV could not be reached. Check that both devices are on the same network.'**
  String get xFeedPairSendFailed;

  /// No description provided for @xFeedSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'X Feed settings'**
  String get xFeedSettingsTitle;

  /// No description provided for @xFeedAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get xFeedAccountSection;

  /// No description provided for @xFeedFeedSection.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get xFeedFeedSection;

  /// No description provided for @xFeedStartTab.
  ///
  /// In en, this message translates to:
  /// **'Start with'**
  String get xFeedStartTab;

  /// No description provided for @xFeedHideReposts.
  ///
  /// In en, this message translates to:
  /// **'Hide reposts'**
  String get xFeedHideReposts;

  /// No description provided for @xFeedHideReplies.
  ///
  /// In en, this message translates to:
  /// **'Hide replies'**
  String get xFeedHideReplies;

  /// No description provided for @xFeedCropPortrait.
  ///
  /// In en, this message translates to:
  /// **'Crop tall media'**
  String get xFeedCropPortrait;

  /// No description provided for @xFeedCropPortraitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show tall images and videos wider at 4:5, trimmed at the top and bottom'**
  String get xFeedCropPortraitSubtitle;

  /// No description provided for @xFeedBoost.
  ///
  /// In en, this message translates to:
  /// **'Boost: report as shared'**
  String get xFeedBoost;

  /// No description provided for @xFeedBoosted.
  ///
  /// In en, this message translates to:
  /// **'Boosted'**
  String get xFeedBoosted;

  /// No description provided for @xFeedNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Not interested in this post'**
  String get xFeedNotInterested;

  /// No description provided for @xFeedNotInterestedDone.
  ///
  /// In en, this message translates to:
  /// **'Thanks. You\'ll see fewer posts like this.'**
  String get xFeedNotInterestedDone;

  /// No description provided for @xFeedUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get xFeedUndo;

  /// No description provided for @xFeedTextSize.
  ///
  /// In en, this message translates to:
  /// **'Post text size'**
  String get xFeedTextSize;

  /// No description provided for @xFeedTextSizePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String xFeedTextSizePercent(int percent);

  /// No description provided for @xFeedAdvancedSection.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get xFeedAdvancedSection;

  /// No description provided for @xFeedApiRefreshHint.
  ///
  /// In en, this message translates to:
  /// **'The app reads X\'s query ids and feature flags from x.com and refreshes them every few hours or when a request is rejected.'**
  String get xFeedApiRefreshHint;

  /// No description provided for @xFeedApiRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh API data now'**
  String get xFeedApiRefresh;

  /// No description provided for @xFeedApiRefreshed.
  ///
  /// In en, this message translates to:
  /// **'API data refreshed'**
  String get xFeedApiRefreshed;

  /// No description provided for @xFeedHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get xFeedHistory;

  /// No description provided for @xFeedHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No watched videos yet'**
  String get xFeedHistoryEmpty;

  /// No description provided for @xFeedHistoryToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get xFeedHistoryToday;

  /// No description provided for @xFeedHistoryWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get xFeedHistoryWeek;

  /// No description provided for @xFeedHistoryMonth.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get xFeedHistoryMonth;

  /// No description provided for @xFeedHistoryYear.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get xFeedHistoryYear;

  /// No description provided for @xFeedHistoryOlder.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get xFeedHistoryOlder;

  /// No description provided for @xFeedHistoryVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}}'**
  String xFeedHistoryVideos(int count);

  /// No description provided for @xFeedHistoryPlays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 play} other{{count} plays}}'**
  String xFeedHistoryPlays(int count);

  /// No description provided for @xFeedHistoryWatchedTotal.
  ///
  /// In en, this message translates to:
  /// **'{time} watched'**
  String xFeedHistoryWatchedTotal(String time);

  /// No description provided for @xFeedHistoryWatched.
  ///
  /// In en, this message translates to:
  /// **'watched {time}'**
  String xFeedHistoryWatched(String time);

  /// No description provided for @xFeedHistoryTopAuthor.
  ///
  /// In en, this message translates to:
  /// **'mostly @{name}'**
  String xFeedHistoryTopAuthor(String name);

  /// No description provided for @xFeedHistoryRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from history'**
  String get xFeedHistoryRemove;

  /// No description provided for @xFeedHistoryRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from history'**
  String get xFeedHistoryRemoved;

  /// No description provided for @xFeedHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This video is no longer available'**
  String get xFeedHistoryUnavailable;

  /// No description provided for @xFeedHistoryOpenOnX.
  ///
  /// In en, this message translates to:
  /// **'Open post on X'**
  String get xFeedHistoryOpenOnX;

  /// No description provided for @xFeedHistorySection.
  ///
  /// In en, this message translates to:
  /// **'Watch history'**
  String get xFeedHistorySection;

  /// No description provided for @xFeedHistoryThreshold.
  ///
  /// In en, this message translates to:
  /// **'Counts as watched after'**
  String get xFeedHistoryThreshold;

  /// No description provided for @xFeedHistoryThresholdSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shorter videos count once half of them played'**
  String get xFeedHistoryThresholdSubtitle;

  /// No description provided for @xFeedHistorySeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String xFeedHistorySeconds(int seconds);

  /// No description provided for @xFeedHistoryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear old history'**
  String get xFeedHistoryClear;

  /// No description provided for @xFeedHistoryClearSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove videos last watched before a chosen time'**
  String get xFeedHistoryClearSubtitle;

  /// No description provided for @xFeedHistoryClearAll.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get xFeedHistoryClearAll;

  /// No description provided for @xFeedHistoryOlderThanDays.
  ///
  /// In en, this message translates to:
  /// **'Older than {days, plural, =1{1 day} other{{days} days}}'**
  String xFeedHistoryOlderThanDays(int days);

  /// No description provided for @xFeedHistoryOlderThanMonths.
  ///
  /// In en, this message translates to:
  /// **'Older than {months, plural, =1{1 month} other{{months} months}}'**
  String xFeedHistoryOlderThanMonths(int months);

  /// No description provided for @xFeedHistoryOlderThanYears.
  ///
  /// In en, this message translates to:
  /// **'Older than {years, plural, =1{1 year} other{{years} years}}'**
  String xFeedHistoryOlderThanYears(int years);

  /// No description provided for @xFeedHistoryCleared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing to remove} =1{Removed 1 video} other{Removed {count} videos}}'**
  String xFeedHistoryCleared(int count);

  /// No description provided for @textAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI text tools'**
  String get textAiTitle;

  /// No description provided for @textAiOpen.
  ///
  /// In en, this message translates to:
  /// **'AI text tools'**
  String get textAiOpen;

  /// No description provided for @textAiProofread.
  ///
  /// In en, this message translates to:
  /// **'Proofread'**
  String get textAiProofread;

  /// No description provided for @textAiFormal.
  ///
  /// In en, this message translates to:
  /// **'Formal'**
  String get textAiFormal;

  /// No description provided for @textAiShorter.
  ///
  /// In en, this message translates to:
  /// **'Shorter'**
  String get textAiShorter;

  /// No description provided for @textAiFriendly.
  ///
  /// In en, this message translates to:
  /// **'Friendlier'**
  String get textAiFriendly;

  /// No description provided for @textAiTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get textAiTranslate;

  /// No description provided for @textAiTooLong.
  ///
  /// In en, this message translates to:
  /// **'The text is too long. Select a passage of at most {limit} characters.'**
  String textAiTooLong(int limit);

  /// No description provided for @textAiLanguageUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not detect the language of the text.'**
  String get textAiLanguageUnknown;

  /// No description provided for @textAiDownloadingLanguage.
  ///
  /// In en, this message translates to:
  /// **'Downloading language model…'**
  String get textAiDownloadingLanguage;

  /// No description provided for @textAiTranslatedFrom.
  ///
  /// In en, this message translates to:
  /// **'Translated {source} → {target}'**
  String textAiTranslatedFrom(String source, String target);

  /// No description provided for @textAiCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get textAiCopied;

  /// No description provided for @textAiInsert.
  ///
  /// In en, this message translates to:
  /// **'Insert below'**
  String get textAiInsert;

  /// No description provided for @textAiReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get textAiReplace;

  /// No description provided for @textAiTargetAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get textAiTargetAuto;

  /// No description provided for @stringTransformerTypeTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate (on device)'**
  String get stringTransformerTypeTranslate;

  /// No description provided for @stringTransformerDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected: {language}'**
  String stringTransformerDetected(String language);

  /// No description provided for @stringTransformerTranslating.
  ///
  /// In en, this message translates to:
  /// **'Translating…'**
  String get stringTransformerTranslating;

  /// No description provided for @textAiSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary (AI)'**
  String get textAiSummaryTitle;

  /// No description provided for @imgViewPixelateFaces.
  ///
  /// In en, this message translates to:
  /// **'Pixelate faces'**
  String get imgViewPixelateFaces;

  /// No description provided for @imgViewNoFacesFound.
  ///
  /// In en, this message translates to:
  /// **'No faces found'**
  String get imgViewNoFacesFound;

  /// No description provided for @imgViewFacesPixelated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 face pixelated} other{{count} faces pixelated}}'**
  String imgViewFacesPixelated(int count);

  /// No description provided for @imgViewPixelateFacesFailed.
  ///
  /// In en, this message translates to:
  /// **'Face detection failed: {error}'**
  String imgViewPixelateFacesFailed(String error);

  /// No description provided for @imgViewInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'Image analysis'**
  String get imgViewInsightTitle;

  /// No description provided for @imgViewInsightTooltip.
  ///
  /// In en, this message translates to:
  /// **'Analyze image'**
  String get imgViewInsightTooltip;

  /// No description provided for @imgViewLabels.
  ///
  /// In en, this message translates to:
  /// **'Detected content'**
  String get imgViewLabels;

  /// No description provided for @imgViewNoLabels.
  ///
  /// In en, this message translates to:
  /// **'Nothing recognized'**
  String get imgViewNoLabels;

  /// No description provided for @imgViewLabelsFailed.
  ///
  /// In en, this message translates to:
  /// **'Image labeling failed'**
  String get imgViewLabelsFailed;

  /// No description provided for @imgViewDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (alt text)'**
  String get imgViewDescription;

  /// No description provided for @imgViewDescribe.
  ///
  /// In en, this message translates to:
  /// **'Describe'**
  String get imgViewDescribe;

  /// No description provided for @sketchInkToText.
  ///
  /// In en, this message translates to:
  /// **'Handwriting to text'**
  String get sketchInkToText;

  /// No description provided for @sketchInkToShape.
  ///
  /// In en, this message translates to:
  /// **'Clean up shape'**
  String get sketchInkToShape;

  /// No description provided for @sketchInkRecognizing.
  ///
  /// In en, this message translates to:
  /// **'Recognizing… (the model downloads on first use)'**
  String get sketchInkRecognizing;

  /// No description provided for @sketchInkNothingRecognized.
  ///
  /// In en, this message translates to:
  /// **'Nothing recognized'**
  String get sketchInkNothingRecognized;

  /// No description provided for @sketchInkFailed.
  ///
  /// In en, this message translates to:
  /// **'Recognition failed: {error}'**
  String sketchInkFailed(String error);

  /// No description provided for @groceryVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Add by voice'**
  String get groceryVoiceTitle;

  /// No description provided for @groceryVoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Say the items, e.g. \"two liters of milk, bread and five apples\".'**
  String get groceryVoiceHint;

  /// No description provided for @groceryVoiceExample.
  ///
  /// In en, this message translates to:
  /// **'2 liters milk, bread, 5 apples'**
  String get groceryVoiceExample;

  /// No description provided for @voiceInputUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is not available on this device. You can type instead.'**
  String get voiceInputUnavailable;

  /// No description provided for @voiceInputStart.
  ///
  /// In en, this message translates to:
  /// **'Start listening'**
  String get voiceInputStart;

  /// No description provided for @voiceInputStop.
  ///
  /// In en, this message translates to:
  /// **'Stop listening'**
  String get voiceInputStop;

  /// No description provided for @groceryScanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt'**
  String get groceryScanReceipt;

  /// No description provided for @groceryReadingReceipt.
  ///
  /// In en, this message translates to:
  /// **'Reading receipt…'**
  String get groceryReadingReceipt;

  /// No description provided for @groceryReceiptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the receipt: {error}'**
  String groceryReceiptFailed(String error);

  /// No description provided for @groceryNothingRecognized.
  ///
  /// In en, this message translates to:
  /// **'No items recognized'**
  String get groceryNothingRecognized;

  /// No description provided for @groceryDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item recognized} other{{count} items recognized}}'**
  String groceryDraftsTitle(int count);

  /// No description provided for @groceryDraftsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add {count}'**
  String groceryDraftsAdd(int count);

  /// No description provided for @groceryReceiptFromFile.
  ///
  /// In en, this message translates to:
  /// **'Receipt from file'**
  String get groceryReceiptFromFile;

  /// No description provided for @sfTranscribe.
  ///
  /// In en, this message translates to:
  /// **'Transcribe'**
  String get sfTranscribe;

  /// No description provided for @sfShowTranscript.
  ///
  /// In en, this message translates to:
  /// **'Show transcript'**
  String get sfShowTranscript;

  /// No description provided for @sfTranscriptTitle.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get sfTranscriptTitle;

  /// No description provided for @sfTranscribingHint.
  ///
  /// In en, this message translates to:
  /// **'Runs offline on this device and keeps going when you close this sheet.'**
  String get sfTranscribingHint;

  /// No description provided for @sfTranscriptNotification.
  ///
  /// In en, this message translates to:
  /// **'Transcribing memo'**
  String get sfTranscriptNotification;

  /// No description provided for @sfTranscriptEmpty.
  ///
  /// In en, this message translates to:
  /// **'No speech recognized.'**
  String get sfTranscriptEmpty;

  /// No description provided for @sfTranscriptFailed.
  ///
  /// In en, this message translates to:
  /// **'Transcription failed: {error}'**
  String sfTranscriptFailed(String error);

  /// No description provided for @sfTranscriptSection.
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get sfTranscriptSection;

  /// No description provided for @sfTranscriptModelTitle.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition model'**
  String get sfTranscriptModelTitle;

  /// No description provided for @sfTranscriptModelHint.
  ///
  /// In en, this message translates to:
  /// **'Memos are transcribed offline with Whisper. The model downloads once and stays on this device.'**
  String get sfTranscriptModelHint;

  /// No description provided for @sfTranscriptModelBase.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get sfTranscriptModelBase;

  /// No description provided for @sfTranscriptModelBaseHint.
  ///
  /// In en, this message translates to:
  /// **'{size} MB · faster'**
  String sfTranscriptModelBaseHint(int size);

  /// No description provided for @sfTranscriptModelSmall.
  ///
  /// In en, this message translates to:
  /// **'Small (recommended)'**
  String get sfTranscriptModelSmall;

  /// No description provided for @sfTranscriptModelSmallHint.
  ///
  /// In en, this message translates to:
  /// **'{size} MB · more accurate'**
  String sfTranscriptModelSmallHint(int size);

  /// No description provided for @sfTranscriptLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get sfTranscriptLanguage;

  /// No description provided for @sfTranscriptLanguageAuto.
  ///
  /// In en, this message translates to:
  /// **'Detect automatically'**
  String get sfTranscriptLanguageAuto;

  /// No description provided for @sfTranscriptLanguageDe.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get sfTranscriptLanguageDe;

  /// No description provided for @sfTranscriptLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get sfTranscriptLanguageEn;

  /// No description provided for @sfTranscriptDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get sfTranscriptDownload;

  /// No description provided for @sfTranscriptDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get sfTranscriptDownloading;

  /// No description provided for @sfTranscriptDownloadingPercent.
  ///
  /// In en, this message translates to:
  /// **'Downloading… {percent} %'**
  String sfTranscriptDownloadingPercent(int percent);

  /// No description provided for @sfTranscriptDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check the connection and try again.'**
  String get sfTranscriptDownloadFailed;

  /// No description provided for @sfTranscriptNoModel.
  ///
  /// In en, this message translates to:
  /// **'No model downloaded yet.'**
  String get sfTranscriptNoModel;

  /// No description provided for @sfTranscriptModelInstalled.
  ///
  /// In en, this message translates to:
  /// **'Model: {model} ({size} MB)'**
  String sfTranscriptModelInstalled(String model, int size);

  /// No description provided for @sfTranscriptChooseModel.
  ///
  /// In en, this message translates to:
  /// **'Choose model'**
  String get sfTranscriptChooseModel;

  /// No description provided for @sfTranscriptChangeModel.
  ///
  /// In en, this message translates to:
  /// **'Change model'**
  String get sfTranscriptChangeModel;

  /// No description provided for @sfTranscriptRemoveModel.
  ///
  /// In en, this message translates to:
  /// **'Remove model'**
  String get sfTranscriptRemoveModel;

  /// No description provided for @sfTranscriptSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get sfTranscriptSummary;

  /// No description provided for @sfTranscriptSummarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize'**
  String get sfTranscriptSummarize;

  /// No description provided for @sfTranscriptAsNote.
  ///
  /// In en, this message translates to:
  /// **'As note'**
  String get sfTranscriptAsNote;

  /// No description provided for @sfTranscriptRetranscribe.
  ///
  /// In en, this message translates to:
  /// **'Transcribe again'**
  String get sfTranscriptRetranscribe;

  /// No description provided for @sfTranscriptDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete transcript'**
  String get sfTranscriptDelete;

  /// No description provided for @sfTranscriptCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel transcription'**
  String get sfTranscriptCancel;

  /// No description provided for @sfTranscriptCancelling.
  ///
  /// In en, this message translates to:
  /// **'Stopping after the current section, about {time} more.'**
  String sfTranscriptCancelling(String time);

  /// No description provided for @sfTranscriptPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing audio…'**
  String get sfTranscriptPreparing;

  /// No description provided for @sfTranscriptChunk.
  ///
  /// In en, this message translates to:
  /// **'Section {current} of {total}'**
  String sfTranscriptChunk(int current, int total);

  /// No description provided for @sfTranscriptRemaining.
  ///
  /// In en, this message translates to:
  /// **'about {time} left'**
  String sfTranscriptRemaining(String time);

  /// No description provided for @sfTranscriptSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String sfTranscriptSeconds(int seconds);

  /// No description provided for @sfTranscriptMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sfTranscriptMinutes(int minutes);

  /// No description provided for @sfTranscriptCancellingUnknown.
  ///
  /// In en, this message translates to:
  /// **'Stopping after the current section. This can take a few minutes.'**
  String get sfTranscriptCancellingUnknown;

  /// No description provided for @toolNameTranslator.
  ///
  /// In en, this message translates to:
  /// **'Translator'**
  String get toolNameTranslator;

  /// No description provided for @toolDescTranslator.
  ///
  /// In en, this message translates to:
  /// **'Translate text offline from typing, photos and speech, and read the result aloud.'**
  String get toolDescTranslator;

  /// No description provided for @translatorDetectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Detect language'**
  String get translatorDetectLanguage;

  /// No description provided for @translatorDetected.
  ///
  /// In en, this message translates to:
  /// **'Auto: {language}'**
  String translatorDetected(String language);

  /// No description provided for @translatorSourceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Source language'**
  String get translatorSourceLanguage;

  /// No description provided for @translatorTargetLanguage.
  ///
  /// In en, this message translates to:
  /// **'Target language'**
  String get translatorTargetLanguage;

  /// No description provided for @translatorSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap languages'**
  String get translatorSwap;

  /// No description provided for @translatorInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type or paste text'**
  String get translatorInputHint;

  /// No description provided for @translatorOutputHint.
  ///
  /// In en, this message translates to:
  /// **'The translation appears here.'**
  String get translatorOutputHint;

  /// No description provided for @translatorFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Text from camera'**
  String get translatorFromCamera;

  /// No description provided for @translatorFromImage.
  ///
  /// In en, this message translates to:
  /// **'Text from image'**
  String get translatorFromImage;

  /// No description provided for @translatorNoTextFound.
  ///
  /// In en, this message translates to:
  /// **'No text found in the image.'**
  String get translatorNoTextFound;

  /// No description provided for @translatorImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the image: {error}'**
  String translatorImageFailed(String error);

  /// No description provided for @translatorVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get translatorVoiceTitle;

  /// No description provided for @translatorVoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Speak in the source language. With automatic detection the app language is used.'**
  String get translatorVoiceHint;

  /// No description provided for @translatorSpeak.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get translatorSpeak;

  /// No description provided for @translatorStopSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Stop reading'**
  String get translatorStopSpeaking;

  /// No description provided for @translatorSpeechUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Text-to-speech is not available on this device.'**
  String get translatorSpeechUnavailable;

  /// No description provided for @translatorSpeechLanguageMissing.
  ///
  /// In en, this message translates to:
  /// **'No voice installed for {language}. Add it in the system text-to-speech settings.'**
  String translatorSpeechLanguageMissing(String language);

  /// No description provided for @translatorCopied.
  ///
  /// In en, this message translates to:
  /// **'Translation copied'**
  String get translatorCopied;

  /// No description provided for @translatorDetecting.
  ///
  /// In en, this message translates to:
  /// **'Detecting language…'**
  String get translatorDetecting;

  /// No description provided for @translatorDownloadingModel.
  ///
  /// In en, this message translates to:
  /// **'Downloading language model {language} (about 30 MB, once)…'**
  String translatorDownloadingModel(String language);

  /// No description provided for @translatorTranslating.
  ///
  /// In en, this message translates to:
  /// **'Translating…'**
  String get translatorTranslating;

  /// No description provided for @translatorUndetermined.
  ///
  /// In en, this message translates to:
  /// **'Language not recognized. Pick the source language.'**
  String get translatorUndetermined;

  /// No description provided for @translatorFailed.
  ///
  /// In en, this message translates to:
  /// **'Translation failed: {error}'**
  String translatorFailed(String error);

  /// No description provided for @translatorModelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Language models'**
  String get translatorModelsTitle;

  /// No description provided for @translatorModelsHint.
  ///
  /// In en, this message translates to:
  /// **'Translation runs offline with one model per language (about 30 MB each). Missing models download on first use.'**
  String get translatorModelsHint;

  /// No description provided for @translatorModelBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built in'**
  String get translatorModelBuiltIn;

  /// No description provided for @translatorModelDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get translatorModelDownloaded;

  /// No description provided for @translatorModelNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get translatorModelNotDownloaded;

  /// No description provided for @translatorModelDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get translatorModelDownload;

  /// No description provided for @translatorModelChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the model for {language}.'**
  String translatorModelChangeFailed(String language);

  /// No description provided for @translatorUnsupportedPlatform.
  ///
  /// In en, this message translates to:
  /// **'The offline translator uses ML Kit and is only available on Android.'**
  String get translatorUnsupportedPlatform;

  /// No description provided for @chatAiBackendTooltip.
  ///
  /// In en, this message translates to:
  /// **'AI model'**
  String get chatAiBackendTooltip;

  /// No description provided for @chatAiBackendNano.
  ///
  /// In en, this message translates to:
  /// **'Gemini Nano (on device)'**
  String get chatAiBackendNano;

  /// No description provided for @chatAiBackendDeepSeek.
  ///
  /// In en, this message translates to:
  /// **'DeepSeek (web account)'**
  String get chatAiBackendDeepSeek;

  /// No description provided for @chatAiDeepSeekSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String chatAiDeepSeekSignedInAs(String name);

  /// No description provided for @chatAiDeepSeekSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out of DeepSeek'**
  String get chatAiDeepSeekSignOut;

  /// No description provided for @chatAiDeepSeekLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to DeepSeek'**
  String get chatAiDeepSeekLoginTitle;

  /// No description provided for @chatAiDeepSeekLoginBody.
  ///
  /// In en, this message translates to:
  /// **'Chat with your DeepSeek account, as on chat.deepseek.com. Sign in once; the login stays on this device. This uses DeepSeek\'s unofficial web interface, which can change or block access at any time.'**
  String get chatAiDeepSeekLoginBody;

  /// No description provided for @chatAiDeepSeekLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get chatAiDeepSeekLoginButton;

  /// No description provided for @chatAiDeepSeekPasteToken.
  ///
  /// In en, this message translates to:
  /// **'Paste token'**
  String get chatAiDeepSeekPasteToken;

  /// No description provided for @chatAiDeepSeekTokenHelp.
  ///
  /// In en, this message translates to:
  /// **'In a browser signed in to chat.deepseek.com, open the developer tools and copy the value of userToken from Local Storage.'**
  String get chatAiDeepSeekTokenHelp;

  /// No description provided for @chatAiDeepSeekSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in to DeepSeek'**
  String get chatAiDeepSeekSignedIn;

  /// No description provided for @chatAiDeepThink.
  ///
  /// In en, this message translates to:
  /// **'DeepThink'**
  String get chatAiDeepThink;

  /// No description provided for @chatAiDeepSeekSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get chatAiDeepSeekSearch;

  /// No description provided for @chatAiThoughts.
  ///
  /// In en, this message translates to:
  /// **'Thoughts'**
  String get chatAiThoughts;

  /// No description provided for @chatAiDeepSeekErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The DeepSeek login is no longer valid. Please sign in again.'**
  String get chatAiDeepSeekErrorUnauthorized;

  /// No description provided for @chatAiDeepSeekErrorBanned.
  ///
  /// In en, this message translates to:
  /// **'DeepSeek has blocked this account.'**
  String get chatAiDeepSeekErrorBanned;

  /// No description provided for @chatAiDeepSeekErrorChallenge.
  ///
  /// In en, this message translates to:
  /// **'DeepSeek\'s security check failed. Try again later.'**
  String get chatAiDeepSeekErrorChallenge;

  /// No description provided for @chatAiDeepSeekErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection to DeepSeek.'**
  String get chatAiDeepSeekErrorNetwork;

  /// No description provided for @chatAiDeepSeekErrorServer.
  ///
  /// In en, this message translates to:
  /// **'DeepSeek error: {detail}'**
  String chatAiDeepSeekErrorServer(String detail);

  /// No description provided for @chatAiModeLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get chatAiModeLocal;

  /// No description provided for @chatAiYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatAiYou;

  /// No description provided for @chatAiDeepSeekCopyToken.
  ///
  /// In en, this message translates to:
  /// **'Copy token'**
  String get chatAiDeepSeekCopyToken;

  /// No description provided for @chatAiDeepSeekSetToken.
  ///
  /// In en, this message translates to:
  /// **'Set token'**
  String get chatAiDeepSeekSetToken;

  /// No description provided for @chatAiDeepSeekTokenCopied.
  ///
  /// In en, this message translates to:
  /// **'Token copied. Keep it secret: it gives full access to your DeepSeek account.'**
  String get chatAiDeepSeekTokenCopied;

  /// No description provided for @chatAiDeepSeekSignOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out of DeepSeek on this device? To chat with DeepSeek again you need to sign in or set the token.'**
  String get chatAiDeepSeekSignOutConfirm;

  /// No description provided for @toolNameVideoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Video Player'**
  String get toolNameVideoPlayer;

  /// No description provided for @toolDescVideoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Play video files with gestures, speed and subtitles'**
  String get toolDescVideoPlayer;

  /// No description provided for @videoPlayerToolTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videoPlayerToolTypeLabel;

  /// No description provided for @videoPlayerToolDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a Video'**
  String get videoPlayerToolDropTitle;

  /// No description provided for @videoPlayerToolDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag & drop a video file here'**
  String get videoPlayerToolDropSubtitle;

  /// No description provided for @videoPlayerToolRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent videos'**
  String get videoPlayerToolRecent;

  /// No description provided for @videoPlayerToolClearRecent.
  ///
  /// In en, this message translates to:
  /// **'Clear list'**
  String get videoPlayerToolClearRecent;

  /// No description provided for @videoPlayerToolClearRecentMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove all videos from the list? Saved positions are lost.'**
  String get videoPlayerToolClearRecentMessage;

  /// No description provided for @videoPlayerToolRemoveRecent.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get videoPlayerToolRemoveRecent;

  /// No description provided for @videoPlayerToolWatched.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get videoPlayerToolWatched;

  /// No description provided for @videoPlayerToolMissing.
  ///
  /// In en, this message translates to:
  /// **'File not found'**
  String get videoPlayerToolMissing;

  /// No description provided for @videoPlayerToolProgress.
  ///
  /// In en, this message translates to:
  /// **'{position} of {duration}'**
  String videoPlayerToolProgress(String position, String duration);

  /// No description provided for @toolNameTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get toolNameTodo;

  /// No description provided for @toolDescTodo.
  ///
  /// In en, this message translates to:
  /// **'Tasks with lists, folders, tags, due dates, recurring reminders and alarms'**
  String get toolDescTodo;

  /// No description provided for @todoMyDay.
  ///
  /// In en, this message translates to:
  /// **'My Day'**
  String get todoMyDay;

  /// No description provided for @todoImportant.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get todoImportant;

  /// No description provided for @todoPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get todoPlanned;

  /// No description provided for @todoAllTasks.
  ///
  /// In en, this message translates to:
  /// **'All tasks'**
  String get todoAllTasks;

  /// No description provided for @todoCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get todoCompleted;

  /// No description provided for @todoDefaultList.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get todoDefaultList;

  /// No description provided for @todoTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get todoTags;

  /// No description provided for @todoNewList.
  ///
  /// In en, this message translates to:
  /// **'New list'**
  String get todoNewList;

  /// No description provided for @todoNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get todoNewFolder;

  /// No description provided for @todoFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lists in this folder'**
  String get todoFolderEmpty;

  /// No description provided for @todoFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get todoFolderName;

  /// No description provided for @todoFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get todoFolder;

  /// No description provided for @todoNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get todoNoFolder;

  /// No description provided for @todoRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get todoRenameFolder;

  /// No description provided for @todoDeleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get todoDeleteFolder;

  /// No description provided for @todoDeleteFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Lists inside are kept'**
  String get todoDeleteFolderHint;

  /// No description provided for @todoEditList.
  ///
  /// In en, this message translates to:
  /// **'Edit list'**
  String get todoEditList;

  /// No description provided for @todoListName.
  ///
  /// In en, this message translates to:
  /// **'List name'**
  String get todoListName;

  /// No description provided for @todoEmoji.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get todoEmoji;

  /// No description provided for @todoDeleteListTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete list'**
  String get todoDeleteListTitle;

  /// No description provided for @todoDeleteListMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" and all of its tasks?'**
  String todoDeleteListMessage(String name);

  /// No description provided for @todoList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get todoList;

  /// No description provided for @todoToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todoToday;

  /// No description provided for @todoTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get todoTomorrow;

  /// No description provided for @todoYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get todoYesterday;

  /// No description provided for @todoNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get todoNextWeek;

  /// No description provided for @todoLaterToday.
  ///
  /// In en, this message translates to:
  /// **'Later today'**
  String get todoLaterToday;

  /// No description provided for @todoAddTaskHint.
  ///
  /// In en, this message translates to:
  /// **'Add a task – try \"tomorrow 9:00 #home !\"'**
  String get todoAddTaskHint;

  /// No description provided for @todoSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tasks, notes, steps and tags'**
  String get todoSearchHint;

  /// No description provided for @todoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get todoSearchResults;

  /// No description provided for @todoCompletedCount.
  ///
  /// In en, this message translates to:
  /// **'Completed ({count})'**
  String todoCompletedCount(int count);

  /// No description provided for @todoCompletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Completed \"{title}\"'**
  String todoCompletedSnack(String title);

  /// No description provided for @todoDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{title}\"'**
  String todoDeletedSnack(String title);

  /// No description provided for @todoUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get todoUndo;

  /// No description provided for @todoStepsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String todoStepsProgress(int done, int total);

  /// No description provided for @todoGroupOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get todoGroupOverdue;

  /// No description provided for @todoGroupThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get todoGroupThisWeek;

  /// No description provided for @todoGroupLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get todoGroupLater;

  /// No description provided for @todoEmptyMyDay.
  ///
  /// In en, this message translates to:
  /// **'Focus on your day. Add tasks here or pick them from your lists.'**
  String get todoEmptyMyDay;

  /// No description provided for @todoEmptyImportant.
  ///
  /// In en, this message translates to:
  /// **'Star tasks to see them here.'**
  String get todoEmptyImportant;

  /// No description provided for @todoEmptyPlanned.
  ///
  /// In en, this message translates to:
  /// **'Tasks with a due date show up here.'**
  String get todoEmptyPlanned;

  /// No description provided for @todoEmptyCompleted.
  ///
  /// In en, this message translates to:
  /// **'Nothing completed yet.'**
  String get todoEmptyCompleted;

  /// No description provided for @todoEmptyList.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Add one below.'**
  String get todoEmptyList;

  /// No description provided for @todoEmptySearch.
  ///
  /// In en, this message translates to:
  /// **'No matching tasks.'**
  String get todoEmptySearch;

  /// No description provided for @todoTaskMissing.
  ///
  /// In en, this message translates to:
  /// **'This task no longer exists.'**
  String get todoTaskMissing;

  /// No description provided for @todoAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get todoAddNote;

  /// No description provided for @todoAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get todoAddStep;

  /// No description provided for @todoNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get todoNextStep;

  /// No description provided for @todoAddToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Add to My Day'**
  String get todoAddToMyDay;

  /// No description provided for @todoAddedToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Added to My Day'**
  String get todoAddedToMyDay;

  /// No description provided for @todoRemindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get todoRemindMe;

  /// No description provided for @todoAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Add another reminder'**
  String get todoAddReminder;

  /// No description provided for @todoReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get todoReminder;

  /// No description provided for @todoAlarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get todoAlarm;

  /// No description provided for @todoAlarmHint.
  ///
  /// In en, this message translates to:
  /// **'Rings and shows full screen, even when the phone is locked'**
  String get todoAlarmHint;

  /// No description provided for @todoMakeAlarm.
  ///
  /// In en, this message translates to:
  /// **'Turn into alarm'**
  String get todoMakeAlarm;

  /// No description provided for @todoMakeReminder.
  ///
  /// In en, this message translates to:
  /// **'Turn into reminder'**
  String get todoMakeReminder;

  /// No description provided for @todoAddDueDate.
  ///
  /// In en, this message translates to:
  /// **'Add due date'**
  String get todoAddDueDate;

  /// No description provided for @todoDueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String todoDueOn(String date);

  /// No description provided for @todoDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get todoDue;

  /// No description provided for @todoRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get todoRepeat;

  /// No description provided for @todoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get todoRemove;

  /// No description provided for @todoPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get todoPickDate;

  /// No description provided for @todoPickDateTime.
  ///
  /// In en, this message translates to:
  /// **'Pick date & time'**
  String get todoPickDateTime;

  /// No description provided for @todoAddTimeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add a time?'**
  String get todoAddTimeQuestion;

  /// No description provided for @todoAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get todoAllDay;

  /// No description provided for @todoSetTime.
  ///
  /// In en, this message translates to:
  /// **'Set time'**
  String get todoSetTime;

  /// No description provided for @todoAtDueTime.
  ///
  /// In en, this message translates to:
  /// **'At due time'**
  String get todoAtDueTime;

  /// No description provided for @todoOnDueDate.
  ///
  /// In en, this message translates to:
  /// **'On due date'**
  String get todoOnDueDate;

  /// No description provided for @todoDayBefore.
  ///
  /// In en, this message translates to:
  /// **'Day before'**
  String get todoDayBefore;

  /// No description provided for @todoMinutesBefore.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min before'**
  String todoMinutesBefore(int minutes);

  /// No description provided for @todoHourBefore.
  ///
  /// In en, this message translates to:
  /// **'1 hour before'**
  String get todoHourBefore;

  /// No description provided for @todoRepeatDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get todoRepeatDaily;

  /// No description provided for @todoRepeatWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get todoRepeatWeekdays;

  /// No description provided for @todoRepeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get todoRepeatWeekly;

  /// No description provided for @todoRepeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get todoRepeatMonthly;

  /// No description provided for @todoRepeatYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get todoRepeatYearly;

  /// No description provided for @todoRepeatEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every {count} days'**
  String todoRepeatEveryDays(int count);

  /// No description provided for @todoRepeatEveryWeeks.
  ///
  /// In en, this message translates to:
  /// **'Every {count} weeks'**
  String todoRepeatEveryWeeks(int count);

  /// No description provided for @todoRepeatEveryMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {count} months'**
  String todoRepeatEveryMonths(int count);

  /// No description provided for @todoRepeatEveryYears.
  ///
  /// In en, this message translates to:
  /// **'Every {count} years'**
  String todoRepeatEveryYears(int count);

  /// No description provided for @todoRepeatUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String todoRepeatUntil(String date);

  /// No description provided for @todoRepeatForever.
  ///
  /// In en, this message translates to:
  /// **'Never ends'**
  String get todoRepeatForever;

  /// No description provided for @todoRepeatCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get todoRepeatCustom;

  /// No description provided for @todoRepeatEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get todoRepeatEvery;

  /// No description provided for @todoUnitDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get todoUnitDays;

  /// No description provided for @todoUnitWeeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get todoUnitWeeks;

  /// No description provided for @todoUnitMonths.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get todoUnitMonths;

  /// No description provided for @todoUnitYears.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get todoUnitYears;

  /// No description provided for @todoMonthlyOnDay.
  ///
  /// In en, this message translates to:
  /// **'On day {day}'**
  String todoMonthlyOnDay(int day);

  /// No description provided for @todoNthFirst.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get todoNthFirst;

  /// No description provided for @todoNthSecond.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get todoNthSecond;

  /// No description provided for @todoNthThird.
  ///
  /// In en, this message translates to:
  /// **'Third'**
  String get todoNthThird;

  /// No description provided for @todoNthFourth.
  ///
  /// In en, this message translates to:
  /// **'Fourth'**
  String get todoNthFourth;

  /// No description provided for @todoNthLast.
  ///
  /// In en, this message translates to:
  /// **'Last'**
  String get todoNthLast;

  /// No description provided for @todoAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get todoAddTag;

  /// No description provided for @todoAddFile.
  ///
  /// In en, this message translates to:
  /// **'Add file'**
  String get todoAddFile;

  /// No description provided for @todoTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get todoTakePhoto;

  /// No description provided for @todoShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get todoShare;

  /// No description provided for @todoDeleteAttachment.
  ///
  /// In en, this message translates to:
  /// **'Delete attachment?'**
  String get todoDeleteAttachment;

  /// No description provided for @todoAttachmentTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Attachments can be at most {size}.'**
  String todoAttachmentTooLarge(String size);

  /// No description provided for @todoCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String todoCreatedOn(String date);

  /// No description provided for @todoCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed {date}'**
  String todoCompletedOn(String date);

  /// No description provided for @todoSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get todoSort;

  /// No description provided for @todoSortManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get todoSortManual;

  /// No description provided for @todoSortDue.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get todoSortDue;

  /// No description provided for @todoSortImportance.
  ///
  /// In en, this message translates to:
  /// **'Importance'**
  String get todoSortImportance;

  /// No description provided for @todoSortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get todoSortAlphabetical;

  /// No description provided for @todoSortCreated.
  ///
  /// In en, this message translates to:
  /// **'Creation date'**
  String get todoSortCreated;

  /// No description provided for @todoSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get todoSyncNow;

  /// No description provided for @todoSyncNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sync is off. Set up a server in the sync settings and enable it for Todo.'**
  String get todoSyncNotConfigured;

  /// No description provided for @todoSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. Will retry later.'**
  String get todoSyncFailed;

  /// No description provided for @todoSettings.
  ///
  /// In en, this message translates to:
  /// **'Todo settings'**
  String get todoSettings;

  /// No description provided for @todoPermissionBanner.
  ///
  /// In en, this message translates to:
  /// **'Reminders may arrive late or not at all.'**
  String get todoPermissionBanner;

  /// No description provided for @todoPermissionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get todoPermissionNotifications;

  /// No description provided for @todoPermissionExact.
  ///
  /// In en, this message translates to:
  /// **'Allow exact alarms'**
  String get todoPermissionExact;

  /// No description provided for @todoPermissionFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Allow full-screen alarms'**
  String get todoPermissionFullScreen;

  /// No description provided for @todoPermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get todoPermissionGranted;

  /// No description provided for @todoPermissionMissing.
  ///
  /// In en, this message translates to:
  /// **'Not allowed – tap to open settings'**
  String get todoPermissionMissing;

  /// No description provided for @todoBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background refresh'**
  String get todoBackgroundTitle;

  /// No description provided for @todoBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Syncs, applies widget taps and keeps recurring reminders scheduled'**
  String get todoBackgroundSubtitle;

  /// No description provided for @todoDesktopRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Desktop reminders'**
  String get todoDesktopRemindersTitle;

  /// No description provided for @todoDesktopRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders show as system notifications while ToolLab is running.'**
  String get todoDesktopRemindersSubtitle;

  /// No description provided for @todoQuickAddHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get todoQuickAddHelpTitle;

  /// No description provided for @todoSwipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe gestures'**
  String get todoSwipeTitle;

  /// No description provided for @todoSwipeRight.
  ///
  /// In en, this message translates to:
  /// **'Swipe right'**
  String get todoSwipeRight;

  /// No description provided for @todoSwipeLeft.
  ///
  /// In en, this message translates to:
  /// **'Swipe left'**
  String get todoSwipeLeft;

  /// No description provided for @todoSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipes starting at the screen edge are ignored so the back gesture stays safe.'**
  String get todoSwipeHint;

  /// No description provided for @todoSwipeNone.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get todoSwipeNone;

  /// No description provided for @todoSwipeComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get todoSwipeComplete;

  /// No description provided for @todoSwipeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get todoSwipeDelete;

  /// No description provided for @todoSwipeImportant.
  ///
  /// In en, this message translates to:
  /// **'Toggle important'**
  String get todoSwipeImportant;

  /// No description provided for @todoSwipeMyDay.
  ///
  /// In en, this message translates to:
  /// **'Toggle My Day'**
  String get todoSwipeMyDay;

  /// No description provided for @todoDefaultReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Default reminder time'**
  String get todoDefaultReminderTime;

  /// No description provided for @todoDefaultReminderTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Used for reminders on all-day due dates and for date presets.'**
  String get todoDefaultReminderTimeHint;

  /// No description provided for @todoSwipeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Move to tomorrow'**
  String get todoSwipeTomorrow;

  /// No description provided for @todoSwipeNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Move to next week'**
  String get todoSwipeNextWeek;

  /// No description provided for @todoMovedTomorrowSnack.
  ///
  /// In en, this message translates to:
  /// **'Moved \"{title}\" to tomorrow'**
  String todoMovedTomorrowSnack(String title);

  /// No description provided for @todoMovedNextWeekSnack.
  ///
  /// In en, this message translates to:
  /// **'Moved \"{title}\" to next week'**
  String todoMovedNextWeekSnack(String title);

  /// No description provided for @todoMoveOverdue.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get todoMoveOverdue;

  /// No description provided for @todoMovedOverdueSnack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Moved 1 task} other{Moved {count} tasks}}'**
  String todoMovedOverdueSnack(int count);

  /// No description provided for @todoRepeatAfterCompletion.
  ///
  /// In en, this message translates to:
  /// **'After completion'**
  String get todoRepeatAfterCompletion;

  /// No description provided for @todoRepeatAfterCompletionHint.
  ///
  /// In en, this message translates to:
  /// **'Counts the interval from the day the task is done'**
  String get todoRepeatAfterCompletionHint;

  /// No description provided for @todoEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get todoEditNote;

  /// No description provided for @todoShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get todoShortcutsTitle;

  /// No description provided for @todoShortcutsHelp.
  ///
  /// In en, this message translates to:
  /// **'Ctrl+N new task · Ctrl+F search\n↑ ↓ select · Enter open · Esc deselect\nSpace done · Del delete · I important · M My Day · T tomorrow'**
  String get todoShortcutsHelp;

  /// No description provided for @todoUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming reminders'**
  String get todoUpcomingTitle;

  /// No description provided for @todoUpcomingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What is scheduled to ring next'**
  String get todoUpcomingSubtitle;

  /// No description provided for @todoUpcomingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reminders scheduled'**
  String get todoUpcomingEmpty;

  /// No description provided for @todoSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get todoSnoozed;

  /// No description provided for @todoCalendarView.
  ///
  /// In en, this message translates to:
  /// **'Calendar view'**
  String get todoCalendarView;

  /// No description provided for @todoListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get todoListView;

  /// No description provided for @todoPreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get todoPreviousMonth;

  /// No description provided for @todoNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get todoNextMonth;

  /// No description provided for @todoCalendarEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing due on this day'**
  String get todoCalendarEmptyDay;

  /// No description provided for @todoCalendarDragHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press a task and drop it on a day to move it'**
  String get todoCalendarDragHint;

  /// No description provided for @todoMovedToDaySnack.
  ///
  /// In en, this message translates to:
  /// **'Moved \"{title}\" to {day}'**
  String todoMovedToDaySnack(String title, String day);

  /// No description provided for @todoQuickAddHelp.
  ///
  /// In en, this message translates to:
  /// **'today, tomorrow, friday, 24.12., in 3 days · 9:00, 7pm, at 18 · #tag · ! important · daily, weekdays, every monday, every 2 weeks'**
  String get todoQuickAddHelp;

  /// No description provided for @todoShowLists.
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get todoShowLists;

  /// No description provided for @todoThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get todoThisWeek;

  /// No description provided for @todoNoDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get todoNoDate;

  /// No description provided for @todoDigestTitle.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get todoDigestTitle;

  /// No description provided for @todoDigestDue.
  ///
  /// In en, this message translates to:
  /// **'{count} due today'**
  String todoDigestDue(int count);

  /// No description provided for @todoDigestOverdue.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String todoDigestOverdue(int count);

  /// No description provided for @todoDigestMyDay.
  ///
  /// In en, this message translates to:
  /// **'{count} in My Day'**
  String todoDigestMyDay(int count);

  /// No description provided for @todoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String todoMinutes(int count);

  /// No description provided for @todoDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String todoDays(int count);

  /// No description provided for @todoOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get todoOff;

  /// No description provided for @todoNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get todoNever;

  /// No description provided for @todoSnoozeLength.
  ///
  /// In en, this message translates to:
  /// **'Snooze length'**
  String get todoSnoozeLength;

  /// No description provided for @todoSnoozeLengthHint.
  ///
  /// In en, this message translates to:
  /// **'For the snooze button on reminders and alarms'**
  String get todoSnoozeLengthHint;

  /// No description provided for @todoAlarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm tone'**
  String get todoAlarmSound;

  /// No description provided for @todoAlarmSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the tone in the system settings'**
  String get todoAlarmSoundHint;

  /// No description provided for @todoAlarmPlaySound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get todoAlarmPlaySound;

  /// No description provided for @todoAlarmVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on alarm'**
  String get todoAlarmVibrate;

  /// No description provided for @todoAlarmRingHint.
  ///
  /// In en, this message translates to:
  /// **'Stops after one minute; the notification stays'**
  String get todoAlarmRingHint;

  /// No description provided for @todoRepeatReminders.
  ///
  /// In en, this message translates to:
  /// **'Repeat reminders'**
  String get todoRepeatReminders;

  /// No description provided for @todoRepeatRemindersHint.
  ///
  /// In en, this message translates to:
  /// **'Rings again at this interval until the task is done, snoozed or dismissed'**
  String get todoRepeatRemindersHint;

  /// No description provided for @todoRepeatAllTasks.
  ///
  /// In en, this message translates to:
  /// **'Repeat for all tasks'**
  String get todoRepeatAllTasks;

  /// No description provided for @todoRepeatAllTasksHint.
  ///
  /// In en, this message translates to:
  /// **'Off: only important tasks'**
  String get todoRepeatAllTasksHint;

  /// No description provided for @todoDigest.
  ///
  /// In en, this message translates to:
  /// **'Daily summary'**
  String get todoDigest;

  /// No description provided for @todoDigestHint.
  ///
  /// In en, this message translates to:
  /// **'A notification with what is due and overdue'**
  String get todoDigestHint;

  /// No description provided for @todoDigestTime.
  ///
  /// In en, this message translates to:
  /// **'Summary time'**
  String get todoDigestTime;

  /// No description provided for @todoCleanup.
  ///
  /// In en, this message translates to:
  /// **'Remove completed tasks'**
  String get todoCleanup;

  /// No description provided for @todoCleanupHint.
  ///
  /// In en, this message translates to:
  /// **'Deletes completed tasks after this time'**
  String get todoCleanupHint;

  /// No description provided for @todoTrash.
  ///
  /// In en, this message translates to:
  /// **'Recently deleted'**
  String get todoTrash;

  /// No description provided for @todoTrashHint.
  ///
  /// In en, this message translates to:
  /// **'Deleted tasks are kept on this device for 30 days'**
  String get todoTrashHint;

  /// No description provided for @todoTrashEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing was deleted recently'**
  String get todoTrashEmpty;

  /// No description provided for @todoRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get todoRestore;

  /// No description provided for @todoRestoreAll.
  ///
  /// In en, this message translates to:
  /// **'Restore all'**
  String get todoRestoreAll;

  /// No description provided for @todoEmptyTrash.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get todoEmptyTrash;

  /// No description provided for @todoEmptyTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty recently deleted?'**
  String get todoEmptyTrashTitle;

  /// No description provided for @todoEmptyTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'These tasks can no longer be restored.'**
  String get todoEmptyTrashMessage;

  /// No description provided for @todoRestoredSnack.
  ///
  /// In en, this message translates to:
  /// **'Restored \"{title}\"'**
  String todoRestoredSnack(String title);

  /// No description provided for @todoDeletedOn.
  ///
  /// In en, this message translates to:
  /// **'Deleted {date}'**
  String todoDeletedOn(String date);

  /// No description provided for @todoStartDate.
  ///
  /// In en, this message translates to:
  /// **'Hide until'**
  String get todoStartDate;

  /// No description provided for @todoHiddenUntil.
  ///
  /// In en, this message translates to:
  /// **'Hidden until {date}'**
  String todoHiddenUntil(String date);

  /// No description provided for @todoStartsMeta.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String todoStartsMeta(String date);

  /// No description provided for @todoDeferredCount.
  ///
  /// In en, this message translates to:
  /// **'Later ({count})'**
  String todoDeferredCount(int count);

  /// No description provided for @todoFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get todoFilters;

  /// No description provided for @todoNewFilter.
  ///
  /// In en, this message translates to:
  /// **'New filter'**
  String get todoNewFilter;

  /// No description provided for @todoEditFilter.
  ///
  /// In en, this message translates to:
  /// **'Edit filter'**
  String get todoEditFilter;

  /// No description provided for @todoDeleteFilter.
  ///
  /// In en, this message translates to:
  /// **'Delete filter'**
  String get todoDeleteFilter;

  /// No description provided for @todoDeleteFilterMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete the filter \"{title}\"? Its tasks are kept.'**
  String todoDeleteFilterMessage(String title);

  /// No description provided for @todoFilterName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get todoFilterName;

  /// No description provided for @todoFilterList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get todoFilterList;

  /// No description provided for @todoFilterTag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get todoFilterTag;

  /// No description provided for @todoFilterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get todoFilterAny;

  /// No description provided for @todoFilterDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get todoFilterDue;

  /// No description provided for @todoFilterDueOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get todoFilterDueOverdue;

  /// No description provided for @todoFilterDueToday.
  ///
  /// In en, this message translates to:
  /// **'Today or earlier'**
  String get todoFilterDueToday;

  /// No description provided for @todoFilterDueNext7.
  ///
  /// In en, this message translates to:
  /// **'Next 7 days'**
  String get todoFilterDueNext7;

  /// No description provided for @todoFilterImportantOnly.
  ///
  /// In en, this message translates to:
  /// **'Only important'**
  String get todoFilterImportantOnly;

  /// No description provided for @todoEmptyFilter.
  ///
  /// In en, this message translates to:
  /// **'No task matches this filter'**
  String get todoEmptyFilter;

  /// No description provided for @toolNameWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get toolNameWeather;

  /// No description provided for @toolDescWeather.
  ///
  /// In en, this message translates to:
  /// **'DWD forecast, live measurements, warnings and rain radar'**
  String get toolDescWeather;

  /// No description provided for @weatherMyLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get weatherMyLocation;

  /// No description provided for @weatherAddPlace.
  ///
  /// In en, this message translates to:
  /// **'Add place'**
  String get weatherAddPlace;

  /// No description provided for @weatherSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search city or place'**
  String get weatherSearchHint;

  /// No description provided for @weatherSearchPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get weatherSearchPlaces;

  /// No description provided for @weatherSearchStations.
  ///
  /// In en, this message translates to:
  /// **'Weather stations'**
  String get weatherSearchStations;

  /// No description provided for @weatherSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No places found'**
  String get weatherSearchNoResults;

  /// No description provided for @weatherSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search failed. Check your connection.'**
  String get weatherSearchFailed;

  /// No description provided for @weatherSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Press Enter to search'**
  String get weatherSearchPrompt;

  /// No description provided for @weatherUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get weatherUseMyLocation;

  /// No description provided for @weatherLocalStation.
  ///
  /// In en, this message translates to:
  /// **'Local weather station'**
  String get weatherLocalStation;

  /// No description provided for @weatherLocalStationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Query your own station server by its address'**
  String get weatherLocalStationSubtitle;

  /// No description provided for @weatherLocalStationAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get weatherLocalStationAddress;

  /// No description provided for @weatherLocalStationHelper.
  ///
  /// In en, this message translates to:
  /// **'The app reads weather-station.json at this address'**
  String get weatherLocalStationHelper;

  /// No description provided for @weatherLocalStationCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get weatherLocalStationCheck;

  /// No description provided for @weatherLocalStationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get weatherLocalStationAdd;

  /// No description provided for @weatherLocalStationInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter an http or https address'**
  String get weatherLocalStationInvalidAddress;

  /// No description provided for @weatherLocalStationUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The server cannot be reached'**
  String get weatherLocalStationUnreachable;

  /// No description provided for @weatherLocalStationNotFound.
  ///
  /// In en, this message translates to:
  /// **'No weather-station.json at this address'**
  String get weatherLocalStationNotFound;

  /// No description provided for @weatherLocalStationInvalid.
  ///
  /// In en, this message translates to:
  /// **'The answer is not a valid station description'**
  String get weatherLocalStationInvalid;

  /// No description provided for @weatherLocalStationVersion.
  ///
  /// In en, this message translates to:
  /// **'The station uses interface version {version}, which this app does not support yet'**
  String weatherLocalStationVersion(int version);

  /// No description provided for @weatherLocalStationOffers.
  ///
  /// In en, this message translates to:
  /// **'Delivers'**
  String get weatherLocalStationOffers;

  /// No description provided for @weatherLocalStationMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get weatherLocalStationMeasurements;

  /// No description provided for @weatherLocalStationForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get weatherLocalStationForecast;

  /// No description provided for @weatherLocalStationWarnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get weatherLocalStationWarnings;

  /// No description provided for @weatherLocalStationDays.
  ///
  /// In en, this message translates to:
  /// **'Sunrise and sunset'**
  String get weatherLocalStationDays;

  /// No description provided for @weatherLocalStationFields.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 value} other{{count} values}}'**
  String weatherLocalStationFields(int count);

  /// No description provided for @weatherLocalStationFallback.
  ///
  /// In en, this message translates to:
  /// **'Whatever the station does not deliver comes from the DWD for its location.'**
  String get weatherLocalStationFallback;

  /// No description provided for @weatherSourceLocal.
  ///
  /// In en, this message translates to:
  /// **'{station} (local)'**
  String weatherSourceLocal(String station);

  /// No description provided for @weatherSearchAttribution.
  ///
  /// In en, this message translates to:
  /// **'Place search © OpenStreetMap contributors'**
  String get weatherSearchAttribution;

  /// No description provided for @weatherEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather for your places'**
  String get weatherEmptyTitle;

  /// No description provided for @weatherEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a place to see the DWD forecast, live measurements and warnings.'**
  String get weatherEmptyMessage;

  /// No description provided for @weatherPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get weatherPlaces;

  /// No description provided for @weatherDefaultPlace.
  ///
  /// In en, this message translates to:
  /// **'Default place'**
  String get weatherDefaultPlace;

  /// No description provided for @weatherSetDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get weatherSetDefault;

  /// No description provided for @weatherRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get weatherRename;

  /// No description provided for @weatherRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename place'**
  String get weatherRenameTitle;

  /// No description provided for @weatherStations.
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get weatherStations;

  /// No description provided for @weatherDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get weatherDelete;

  /// No description provided for @weatherRemovedSnack.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{name}\"'**
  String weatherRemovedSnack(String name);

  /// No description provided for @weatherUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get weatherUndo;

  /// No description provided for @weatherRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get weatherRefresh;

  /// No description provided for @weatherSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get weatherSettings;

  /// No description provided for @weatherFeelsLike.
  ///
  /// In en, this message translates to:
  /// **'Feels like {temp}'**
  String weatherFeelsLike(String temp);

  /// No description provided for @weatherMeasuredAt.
  ///
  /// In en, this message translates to:
  /// **'Measured {time} · {station}'**
  String weatherMeasuredAt(String time, String station);

  /// No description provided for @weatherForecastValue.
  ///
  /// In en, this message translates to:
  /// **'Forecast for this hour'**
  String get weatherForecastValue;

  /// No description provided for @weatherUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String weatherUpdated(String time);

  /// No description provided for @weatherOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline – showing saved data'**
  String get weatherOffline;

  /// No description provided for @weatherLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Weather data could not be loaded.'**
  String get weatherLoadFailed;

  /// No description provided for @weatherRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get weatherRetry;

  /// No description provided for @weatherHourly.
  ///
  /// In en, this message translates to:
  /// **'Next 48 hours'**
  String get weatherHourly;

  /// No description provided for @weatherDaily.
  ///
  /// In en, this message translates to:
  /// **'10-day forecast'**
  String get weatherDaily;

  /// No description provided for @weatherDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get weatherDetails;

  /// No description provided for @weatherTrend.
  ///
  /// In en, this message translates to:
  /// **'10-day trend'**
  String get weatherTrend;

  /// No description provided for @weatherNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get weatherNow;

  /// No description provided for @weatherToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get weatherToday;

  /// No description provided for @weatherTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get weatherTomorrow;

  /// No description provided for @weatherTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get weatherTemperature;

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get weatherWind;

  /// No description provided for @weatherGusts.
  ///
  /// In en, this message translates to:
  /// **'Gusts {value}'**
  String weatherGusts(String value);

  /// No description provided for @weatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherHumidity;

  /// No description provided for @weatherDewPoint.
  ///
  /// In en, this message translates to:
  /// **'Dew point'**
  String get weatherDewPoint;

  /// No description provided for @weatherPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get weatherPressure;

  /// No description provided for @weatherVisibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get weatherVisibility;

  /// No description provided for @weatherCloudCover.
  ///
  /// In en, this message translates to:
  /// **'Cloud cover'**
  String get weatherCloudCover;

  /// No description provided for @weatherPrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get weatherPrecipitation;

  /// No description provided for @weatherPrecipitation24h.
  ///
  /// In en, this message translates to:
  /// **'{value} in the last 24 h'**
  String weatherPrecipitation24h(String value);

  /// No description provided for @weatherPrecipitationProbability.
  ///
  /// In en, this message translates to:
  /// **'Chance of rain'**
  String get weatherPrecipitationProbability;

  /// No description provided for @weatherSunshine.
  ///
  /// In en, this message translates to:
  /// **'Sunshine'**
  String get weatherSunshine;

  /// No description provided for @weatherSunshineHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String weatherSunshineHours(String hours);

  /// No description provided for @weatherSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weatherSun;

  /// No description provided for @weatherSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get weatherSunrise;

  /// No description provided for @weatherSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get weatherSunset;

  /// No description provided for @weatherDaylight.
  ///
  /// In en, this message translates to:
  /// **'{duration} of daylight'**
  String weatherDaylight(String duration);

  /// No description provided for @weatherMoon.
  ///
  /// In en, this message translates to:
  /// **'Moon'**
  String get weatherMoon;

  /// No description provided for @weatherMoonPhase0.
  ///
  /// In en, this message translates to:
  /// **'New moon'**
  String get weatherMoonPhase0;

  /// No description provided for @weatherMoonPhase1.
  ///
  /// In en, this message translates to:
  /// **'Waxing crescent'**
  String get weatherMoonPhase1;

  /// No description provided for @weatherMoonPhase2.
  ///
  /// In en, this message translates to:
  /// **'First quarter'**
  String get weatherMoonPhase2;

  /// No description provided for @weatherMoonPhase3.
  ///
  /// In en, this message translates to:
  /// **'Waxing gibbous'**
  String get weatherMoonPhase3;

  /// No description provided for @weatherMoonPhase4.
  ///
  /// In en, this message translates to:
  /// **'Full moon'**
  String get weatherMoonPhase4;

  /// No description provided for @weatherMoonPhase5.
  ///
  /// In en, this message translates to:
  /// **'Waning gibbous'**
  String get weatherMoonPhase5;

  /// No description provided for @weatherMoonPhase6.
  ///
  /// In en, this message translates to:
  /// **'Last quarter'**
  String get weatherMoonPhase6;

  /// No description provided for @weatherMoonPhase7.
  ///
  /// In en, this message translates to:
  /// **'Waning crescent'**
  String get weatherMoonPhase7;

  /// No description provided for @weatherCondClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get weatherCondClear;

  /// No description provided for @weatherCondMostlyClear.
  ///
  /// In en, this message translates to:
  /// **'Mostly clear'**
  String get weatherCondMostlyClear;

  /// No description provided for @weatherCondPartlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherCondPartlyCloudy;

  /// No description provided for @weatherCondCloudy.
  ///
  /// In en, this message translates to:
  /// **'Mostly cloudy'**
  String get weatherCondCloudy;

  /// No description provided for @weatherCondOvercast.
  ///
  /// In en, this message translates to:
  /// **'Overcast'**
  String get weatherCondOvercast;

  /// No description provided for @weatherCondFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get weatherCondFog;

  /// No description provided for @weatherCondDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get weatherCondDrizzle;

  /// No description provided for @weatherCondFreezingDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Freezing drizzle'**
  String get weatherCondFreezingDrizzle;

  /// No description provided for @weatherCondLightRain.
  ///
  /// In en, this message translates to:
  /// **'Light rain'**
  String get weatherCondLightRain;

  /// No description provided for @weatherCondRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherCondRain;

  /// No description provided for @weatherCondHeavyRain.
  ///
  /// In en, this message translates to:
  /// **'Heavy rain'**
  String get weatherCondHeavyRain;

  /// No description provided for @weatherCondFreezingRain.
  ///
  /// In en, this message translates to:
  /// **'Freezing rain'**
  String get weatherCondFreezingRain;

  /// No description provided for @weatherCondSleet.
  ///
  /// In en, this message translates to:
  /// **'Sleet'**
  String get weatherCondSleet;

  /// No description provided for @weatherCondLightSnow.
  ///
  /// In en, this message translates to:
  /// **'Light snow'**
  String get weatherCondLightSnow;

  /// No description provided for @weatherCondSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherCondSnow;

  /// No description provided for @weatherCondHeavySnow.
  ///
  /// In en, this message translates to:
  /// **'Heavy snow'**
  String get weatherCondHeavySnow;

  /// No description provided for @weatherCondHail.
  ///
  /// In en, this message translates to:
  /// **'Hail'**
  String get weatherCondHail;

  /// No description provided for @weatherCondRainShower.
  ///
  /// In en, this message translates to:
  /// **'Rain showers'**
  String get weatherCondRainShower;

  /// No description provided for @weatherCondSleetShower.
  ///
  /// In en, this message translates to:
  /// **'Sleet showers'**
  String get weatherCondSleetShower;

  /// No description provided for @weatherCondSnowShower.
  ///
  /// In en, this message translates to:
  /// **'Snow showers'**
  String get weatherCondSnowShower;

  /// No description provided for @weatherCondThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherCondThunderstorm;

  /// No description provided for @weatherDir0.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get weatherDir0;

  /// No description provided for @weatherDir1.
  ///
  /// In en, this message translates to:
  /// **'NNE'**
  String get weatherDir1;

  /// No description provided for @weatherDir2.
  ///
  /// In en, this message translates to:
  /// **'NE'**
  String get weatherDir2;

  /// No description provided for @weatherDir3.
  ///
  /// In en, this message translates to:
  /// **'ENE'**
  String get weatherDir3;

  /// No description provided for @weatherDir4.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get weatherDir4;

  /// No description provided for @weatherDir5.
  ///
  /// In en, this message translates to:
  /// **'ESE'**
  String get weatherDir5;

  /// No description provided for @weatherDir6.
  ///
  /// In en, this message translates to:
  /// **'SE'**
  String get weatherDir6;

  /// No description provided for @weatherDir7.
  ///
  /// In en, this message translates to:
  /// **'SSE'**
  String get weatherDir7;

  /// No description provided for @weatherDir8.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weatherDir8;

  /// No description provided for @weatherDir9.
  ///
  /// In en, this message translates to:
  /// **'SSW'**
  String get weatherDir9;

  /// No description provided for @weatherDir10.
  ///
  /// In en, this message translates to:
  /// **'SW'**
  String get weatherDir10;

  /// No description provided for @weatherDir11.
  ///
  /// In en, this message translates to:
  /// **'WSW'**
  String get weatherDir11;

  /// No description provided for @weatherDir12.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weatherDir12;

  /// No description provided for @weatherDir13.
  ///
  /// In en, this message translates to:
  /// **'WNW'**
  String get weatherDir13;

  /// No description provided for @weatherDir14.
  ///
  /// In en, this message translates to:
  /// **'NW'**
  String get weatherDir14;

  /// No description provided for @weatherDir15.
  ///
  /// In en, this message translates to:
  /// **'NNW'**
  String get weatherDir15;

  /// No description provided for @weatherWarningLevel1.
  ///
  /// In en, this message translates to:
  /// **'Weather warning'**
  String get weatherWarningLevel1;

  /// No description provided for @weatherWarningLevel2.
  ///
  /// In en, this message translates to:
  /// **'Severe weather'**
  String get weatherWarningLevel2;

  /// No description provided for @weatherWarningLevel3.
  ///
  /// In en, this message translates to:
  /// **'Storm warning'**
  String get weatherWarningLevel3;

  /// No description provided for @weatherWarningLevel4.
  ///
  /// In en, this message translates to:
  /// **'Extreme weather'**
  String get weatherWarningLevel4;

  /// No description provided for @weatherWarningFrom.
  ///
  /// In en, this message translates to:
  /// **'from {time}'**
  String weatherWarningFrom(String time);

  /// No description provided for @weatherWarningUntil.
  ///
  /// In en, this message translates to:
  /// **'until {time}'**
  String weatherWarningUntil(String time);

  /// No description provided for @weatherWarningInstruction.
  ///
  /// In en, this message translates to:
  /// **'What to do'**
  String get weatherWarningInstruction;

  /// No description provided for @weatherWarningNowcast.
  ///
  /// In en, this message translates to:
  /// **'Short-term warning'**
  String get weatherWarningNowcast;

  /// No description provided for @weatherWarningSource.
  ///
  /// In en, this message translates to:
  /// **'Source: Deutscher Wetterdienst'**
  String get weatherWarningSource;

  /// No description provided for @weatherWarningsMore.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String weatherWarningsMore(int count);

  /// No description provided for @weatherStationForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast station'**
  String get weatherStationForecast;

  /// No description provided for @weatherStationObservation.
  ///
  /// In en, this message translates to:
  /// **'Measuring station'**
  String get weatherStationObservation;

  /// No description provided for @weatherStationAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (nearest)'**
  String get weatherStationAuto;

  /// No description provided for @weatherStationDistance.
  ///
  /// In en, this message translates to:
  /// **'{distance} km · {elevation} m'**
  String weatherStationDistance(String distance, String elevation);

  /// No description provided for @weatherSourceForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast: {station}'**
  String weatherSourceForecast(String station);

  /// No description provided for @weatherSourceObservation.
  ///
  /// In en, this message translates to:
  /// **'Measurements: {station}'**
  String weatherSourceObservation(String station);

  /// No description provided for @weatherSourceAttribution.
  ///
  /// In en, this message translates to:
  /// **'Data: Deutscher Wetterdienst (DWD)'**
  String get weatherSourceAttribution;

  /// No description provided for @weatherUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get weatherUnits;

  /// No description provided for @weatherAutoRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh while open'**
  String get weatherAutoRefresh;

  /// No description provided for @weatherRefreshOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get weatherRefreshOff;

  /// No description provided for @weatherRefreshMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String weatherRefreshMinutes(int minutes);

  /// No description provided for @weatherNotifyLevel.
  ///
  /// In en, this message translates to:
  /// **'Notify from'**
  String get weatherNotifyLevel;

  /// No description provided for @weatherNotifyLevelHint.
  ///
  /// In en, this message translates to:
  /// **'Each choice counts from that level up. Notifications are for the default place; while the app is closed they need background updates.'**
  String get weatherNotifyLevelHint;

  /// No description provided for @weatherNotificationsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for ToolLab'**
  String get weatherNotificationsBlocked;

  /// No description provided for @weatherNotificationsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get weatherNotificationsAllow;

  /// No description provided for @weatherAnimatedIcons.
  ///
  /// In en, this message translates to:
  /// **'Animated weather icons'**
  String get weatherAnimatedIcons;

  /// No description provided for @weatherSettingsPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get weatherSettingsPlaces;

  /// No description provided for @weatherDefaultPlaceHint.
  ///
  /// In en, this message translates to:
  /// **'Opens first and is used for background updates and warnings'**
  String get weatherDefaultPlaceHint;

  /// No description provided for @weatherDefaultPlaceFirst.
  ///
  /// In en, this message translates to:
  /// **'First place in the list'**
  String get weatherDefaultPlaceFirst;

  /// No description provided for @weatherSettingsDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get weatherSettingsDisplay;

  /// No description provided for @weatherSettingsWarnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get weatherSettingsWarnings;

  /// No description provided for @weatherShowLevel.
  ///
  /// In en, this message translates to:
  /// **'Show in the overview and widget from'**
  String get weatherShowLevel;

  /// No description provided for @weatherSettingsWidget.
  ///
  /// In en, this message translates to:
  /// **'Home screen widget'**
  String get weatherSettingsWidget;

  /// No description provided for @weatherWidgetDetails.
  ///
  /// In en, this message translates to:
  /// **'Extra details'**
  String get weatherWidgetDetails;

  /// No description provided for @weatherWidgetDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Lines a wide widget shows beside the temperature when there is room.'**
  String get weatherWidgetDetailsHint;

  /// No description provided for @weatherFeelsLikeLabel.
  ///
  /// In en, this message translates to:
  /// **'Feels like'**
  String get weatherFeelsLikeLabel;

  /// No description provided for @weatherMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get weatherMoveUp;

  /// No description provided for @weatherMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get weatherMoveDown;

  /// No description provided for @weatherOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get weatherOpenMap;

  /// No description provided for @weatherSettingsBackground.
  ///
  /// In en, this message translates to:
  /// **'Background updates'**
  String get weatherSettingsBackground;

  /// No description provided for @weatherSettingsBackgroundHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps the weather current while the app is closed. Android decides the exact time and bundles runs with other apps to save battery.'**
  String get weatherSettingsBackgroundHint;

  /// No description provided for @weatherBackgroundTask.
  ///
  /// In en, this message translates to:
  /// **'Refresh weather'**
  String get weatherBackgroundTask;

  /// No description provided for @weatherBackgroundTaskHint.
  ///
  /// In en, this message translates to:
  /// **'Loads only data that is out of date'**
  String get weatherBackgroundTaskHint;

  /// No description provided for @weatherBackgroundScope.
  ///
  /// In en, this message translates to:
  /// **'Places to refresh'**
  String get weatherBackgroundScope;

  /// No description provided for @weatherBackgroundScopeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default place'**
  String get weatherBackgroundScopeDefault;

  /// No description provided for @weatherBackgroundScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All places'**
  String get weatherBackgroundScopeAll;

  /// No description provided for @weatherQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Pause at night'**
  String get weatherQuietHours;

  /// No description provided for @weatherQuietHoursHint.
  ///
  /// In en, this message translates to:
  /// **'No background updates in this time'**
  String get weatherQuietHoursHint;

  /// No description provided for @weatherQuietFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get weatherQuietFrom;

  /// No description provided for @weatherQuietTo.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get weatherQuietTo;

  /// No description provided for @weatherWifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Only on Wi-Fi'**
  String get weatherWifiOnly;

  /// No description provided for @weatherWifiOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Saves mobile data'**
  String get weatherWifiOnlyHint;

  /// No description provided for @weatherBatteryNotLow.
  ///
  /// In en, this message translates to:
  /// **'Pause when the battery is low'**
  String get weatherBatteryNotLow;

  /// No description provided for @weatherBatteryNotLowHint.
  ///
  /// In en, this message translates to:
  /// **'Waits until the battery has recovered'**
  String get weatherBatteryNotLowHint;

  /// No description provided for @weatherSettingsRadar.
  ///
  /// In en, this message translates to:
  /// **'Rain radar'**
  String get weatherSettingsRadar;

  /// No description provided for @weatherRadarBaseMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get weatherRadarBaseMap;

  /// No description provided for @weatherRadarPanelSetting.
  ///
  /// In en, this message translates to:
  /// **'Radar beside the forecast'**
  String get weatherRadarPanelSetting;

  /// No description provided for @weatherRadarPanelSettingHint.
  ///
  /// In en, this message translates to:
  /// **'On wide screens instead of the preview card'**
  String get weatherRadarPanelSettingHint;

  /// No description provided for @weatherSettingsData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get weatherSettingsData;

  /// No description provided for @weatherClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear saved weather data'**
  String get weatherClearCache;

  /// No description provided for @weatherClearCacheHint.
  ///
  /// In en, this message translates to:
  /// **'Forecasts, measurements and radar maps load again; places stay'**
  String get weatherClearCacheHint;

  /// No description provided for @weatherCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Saved weather data cleared'**
  String get weatherCacheCleared;

  /// No description provided for @weatherHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get weatherHistory;

  /// No description provided for @weatherHistoryOpen.
  ///
  /// In en, this message translates to:
  /// **'Open history'**
  String get weatherHistoryOpen;

  /// No description provided for @weatherHistoryDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get weatherHistoryDay;

  /// No description provided for @weatherHistoryWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weatherHistoryWeek;

  /// No description provided for @weatherHistoryMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get weatherHistoryMonth;

  /// No description provided for @weatherHistoryYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get weatherHistoryYear;

  /// No description provided for @weatherHistoryPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get weatherHistoryPrevious;

  /// No description provided for @weatherHistoryNext.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get weatherHistoryNext;

  /// No description provided for @weatherHistoryPickDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get weatherHistoryPickDate;

  /// No description provided for @weatherHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No weather recorded for this period.'**
  String get weatherHistoryEmpty;

  /// No description provided for @weatherHistoryStartsNow.
  ///
  /// In en, this message translates to:
  /// **'History is recorded from now on with every update; background updates fill the gaps.'**
  String get weatherHistoryStartsNow;

  /// No description provided for @weatherHistoryLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get weatherHistoryLast7;

  /// No description provided for @weatherHistoryLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get weatherHistoryLowest;

  /// No description provided for @weatherHistoryHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get weatherHistoryHighest;

  /// No description provided for @weatherHistoryAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get weatherHistoryAverage;

  /// No description provided for @weatherHistoryRainDays.
  ///
  /// In en, this message translates to:
  /// **'Rain days (≥ 1 mm)'**
  String get weatherHistoryRainDays;

  /// No description provided for @weatherHistoryMaxGust.
  ///
  /// In en, this message translates to:
  /// **'Strongest gust'**
  String get weatherHistoryMaxGust;

  /// No description provided for @weatherHistoryWarmestDay.
  ///
  /// In en, this message translates to:
  /// **'Warmest day'**
  String get weatherHistoryWarmestDay;

  /// No description provided for @weatherHistoryColdestDay.
  ///
  /// In en, this message translates to:
  /// **'Coldest day'**
  String get weatherHistoryColdestDay;

  /// No description provided for @weatherHistoryWettestDay.
  ///
  /// In en, this message translates to:
  /// **'Wettest day'**
  String get weatherHistoryWettestDay;

  /// No description provided for @weatherHistoryCoverage.
  ///
  /// In en, this message translates to:
  /// **'{recorded} % of hours recorded · {measured} % measured'**
  String weatherHistoryCoverage(int recorded, int measured);

  /// No description provided for @weatherHistoryCompare.
  ///
  /// In en, this message translates to:
  /// **'Compared with {year}'**
  String weatherHistoryCompare(String year);

  /// No description provided for @weatherHistoryWarmer.
  ///
  /// In en, this message translates to:
  /// **'{value} warmer on average'**
  String weatherHistoryWarmer(String value);

  /// No description provided for @weatherHistoryColder.
  ///
  /// In en, this message translates to:
  /// **'{value} colder on average'**
  String weatherHistoryColder(String value);

  /// No description provided for @weatherHistorySameTemperature.
  ///
  /// In en, this message translates to:
  /// **'Same average temperature'**
  String get weatherHistorySameTemperature;

  /// No description provided for @weatherHistoryMoreRain.
  ///
  /// In en, this message translates to:
  /// **'{value} more precipitation'**
  String weatherHistoryMoreRain(String value);

  /// No description provided for @weatherHistoryLessRain.
  ///
  /// In en, this message translates to:
  /// **'{value} less precipitation'**
  String weatherHistoryLessRain(String value);

  /// No description provided for @weatherHistoryTemperatureChart.
  ///
  /// In en, this message translates to:
  /// **'Temperature: low, average, high'**
  String get weatherHistoryTemperatureChart;

  /// No description provided for @weatherHistoryKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep history'**
  String get weatherHistoryKeep;

  /// No description provided for @weatherHistoryKeepMonths.
  ///
  /// In en, this message translates to:
  /// **'{months} months'**
  String weatherHistoryKeepMonths(int months);

  /// No description provided for @weatherHistoryKeepForever.
  ///
  /// In en, this message translates to:
  /// **'Forever'**
  String get weatherHistoryKeepForever;

  /// No description provided for @weatherHistorySize.
  ///
  /// In en, this message translates to:
  /// **'{count} hours stored, about {size}'**
  String weatherHistorySize(int count, String size);

  /// No description provided for @weatherHistoryClear.
  ///
  /// In en, this message translates to:
  /// **'Delete history'**
  String get weatherHistoryClear;

  /// No description provided for @weatherHistoryClearHint.
  ///
  /// In en, this message translates to:
  /// **'Deletes the recorded weather of all places'**
  String get weatherHistoryClearHint;

  /// No description provided for @weatherHistoryCleared.
  ///
  /// In en, this message translates to:
  /// **'History deleted'**
  String get weatherHistoryCleared;

  /// No description provided for @weatherLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get weatherLocationDenied;

  /// No description provided for @weatherLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off'**
  String get weatherLocationOff;

  /// No description provided for @weatherLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Location could not be determined'**
  String get weatherLocationFailed;

  /// No description provided for @weatherLocationUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Location is not available on this device'**
  String get weatherLocationUnsupported;

  /// No description provided for @weatherDayDetails.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get weatherDayDetails;

  /// No description provided for @weatherRadarTitle.
  ///
  /// In en, this message translates to:
  /// **'Rain radar'**
  String get weatherRadarTitle;

  /// No description provided for @weatherRadarOpen.
  ///
  /// In en, this message translates to:
  /// **'Open rain radar'**
  String get weatherRadarOpen;

  /// No description provided for @weatherRadarForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get weatherRadarForecast;

  /// No description provided for @weatherRadarObserved.
  ///
  /// In en, this message translates to:
  /// **'Radar'**
  String get weatherRadarObserved;

  /// No description provided for @weatherRadarNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get weatherRadarNowLabel;

  /// No description provided for @weatherRadarInMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {minutes} min'**
  String weatherRadarInMinutes(int minutes);

  /// No description provided for @weatherRadarMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String weatherRadarMinutesAgo(int minutes);

  /// No description provided for @weatherRadarRainIn.
  ///
  /// In en, this message translates to:
  /// **'Rain in about {minutes} min'**
  String weatherRadarRainIn(int minutes);

  /// No description provided for @weatherRadarRainNow.
  ///
  /// In en, this message translates to:
  /// **'Raining now'**
  String get weatherRadarRainNow;

  /// No description provided for @weatherRadarRainStops.
  ///
  /// In en, this message translates to:
  /// **'Rain eases in about {minutes} min'**
  String weatherRadarRainStops(int minutes);

  /// No description provided for @weatherRadarNoRain.
  ///
  /// In en, this message translates to:
  /// **'No rain expected in the next 2 hours'**
  String get weatherRadarNoRain;

  /// No description provided for @weatherRadarLoadingShort.
  ///
  /// In en, this message translates to:
  /// **'Loading radar…'**
  String get weatherRadarLoadingShort;

  /// No description provided for @weatherRadarNoRainNow.
  ///
  /// In en, this message translates to:
  /// **'No rain right now'**
  String get weatherRadarNoRainNow;

  /// No description provided for @weatherRadarLayers.
  ///
  /// In en, this message translates to:
  /// **'Map layers'**
  String get weatherRadarLayers;

  /// No description provided for @weatherRadarBaseLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get weatherRadarBaseLight;

  /// No description provided for @weatherRadarBaseDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get weatherRadarBaseDark;

  /// No description provided for @weatherRadarBaseSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get weatherRadarBaseSatellite;

  /// No description provided for @weatherRadarLightning.
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get weatherRadarLightning;

  /// No description provided for @weatherRadarWarnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get weatherRadarWarnings;

  /// No description provided for @weatherRadarLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get weatherRadarLegend;

  /// No description provided for @weatherRadarPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get weatherRadarPlay;

  /// No description provided for @weatherRadarPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get weatherRadarPause;

  /// No description provided for @weatherRadarStepBack.
  ///
  /// In en, this message translates to:
  /// **'5 minutes back'**
  String get weatherRadarStepBack;

  /// No description provided for @weatherRadarStepForward.
  ///
  /// In en, this message translates to:
  /// **'5 minutes forward'**
  String get weatherRadarStepForward;

  /// No description provided for @weatherRadarSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get weatherRadarSpeed;

  /// No description provided for @weatherRadarLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading radar {loaded}/{total}'**
  String weatherRadarLoading(int loaded, int total);

  /// No description provided for @weatherRadarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Rain radar could not be loaded'**
  String get weatherRadarUnavailable;

  /// No description provided for @weatherRadarCenter.
  ///
  /// In en, this message translates to:
  /// **'Center on place'**
  String get weatherRadarCenter;

  /// No description provided for @weatherRadarZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get weatherRadarZoomIn;

  /// No description provided for @weatherRadarZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get weatherRadarZoomOut;

  /// No description provided for @weatherRadarAttribution.
  ///
  /// In en, this message translates to:
  /// **'Radar © Deutscher Wetterdienst'**
  String get weatherRadarAttribution;

  /// No description provided for @weatherRadarClose.
  ///
  /// In en, this message translates to:
  /// **'Hide rain radar'**
  String get weatherRadarClose;

  /// No description provided for @depotTabSimulation.
  ///
  /// In en, this message translates to:
  /// **'Retirement'**
  String get depotTabSimulation;

  /// No description provided for @depotSimNavInputs.
  ///
  /// In en, this message translates to:
  /// **'Assumptions'**
  String get depotSimNavInputs;

  /// No description provided for @depotSimNavResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get depotSimNavResult;

  /// No description provided for @depotSimNavChart.
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get depotSimNavChart;

  /// No description provided for @depotSimNavStrategies.
  ///
  /// In en, this message translates to:
  /// **'Strategies'**
  String get depotSimNavStrategies;

  /// No description provided for @depotSimNavDividends.
  ///
  /// In en, this message translates to:
  /// **'Dividends'**
  String get depotSimNavDividends;

  /// No description provided for @depotSimInputsTitle.
  ///
  /// In en, this message translates to:
  /// **'Assumptions'**
  String get depotSimInputsTitle;

  /// No description provided for @depotSimInputsHint.
  ///
  /// In en, this message translates to:
  /// **'Empty fields use the depot\'s figures. Amounts in today\'s money.'**
  String get depotSimInputsHint;

  /// No description provided for @depotSimGroupPerson.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get depotSimGroupPerson;

  /// No description provided for @depotSimGroupMoney.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get depotSimGroupMoney;

  /// No description provided for @depotSimGroupMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get depotSimGroupMarket;

  /// No description provided for @depotSimGroupTax.
  ///
  /// In en, this message translates to:
  /// **'Tax and goal'**
  String get depotSimGroupTax;

  /// No description provided for @depotSimAge.
  ///
  /// In en, this message translates to:
  /// **'Age today'**
  String get depotSimAge;

  /// No description provided for @depotSimRetireAge.
  ///
  /// In en, this message translates to:
  /// **'Retire at'**
  String get depotSimRetireAge;

  /// No description provided for @depotSimPensionAge.
  ///
  /// In en, this message translates to:
  /// **'State pension at'**
  String get depotSimPensionAge;

  /// No description provided for @depotSimEndAge.
  ///
  /// In en, this message translates to:
  /// **'Plan until age'**
  String get depotSimEndAge;

  /// No description provided for @depotSimUnitYears.
  ///
  /// In en, this message translates to:
  /// **'yrs'**
  String get depotSimUnitYears;

  /// No description provided for @depotSimUnitPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{currency}/mo'**
  String depotSimUnitPerMonth(String currency);

  /// No description provided for @depotSimExpenses.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get depotSimExpenses;

  /// No description provided for @depotSimPension.
  ///
  /// In en, this message translates to:
  /// **'Pension (net)'**
  String get depotSimPension;

  /// No description provided for @depotSimSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get depotSimSavings;

  /// No description provided for @depotSimStartValue.
  ///
  /// In en, this message translates to:
  /// **'Depot value'**
  String get depotSimStartValue;

  /// No description provided for @depotSimInflation.
  ///
  /// In en, this message translates to:
  /// **'Inflation'**
  String get depotSimInflation;

  /// No description provided for @depotSimDividendYield.
  ///
  /// In en, this message translates to:
  /// **'Dividend yield'**
  String get depotSimDividendYield;

  /// No description provided for @depotSimReturnAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Return adjustment'**
  String get depotSimReturnAdjustment;

  /// No description provided for @depotSimManualReturn.
  ///
  /// In en, this message translates to:
  /// **'Return p.a.'**
  String get depotSimManualReturn;

  /// No description provided for @depotSimManualVolatility.
  ///
  /// In en, this message translates to:
  /// **'Volatility p.a.'**
  String get depotSimManualVolatility;

  /// No description provided for @depotSimTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Tax rate'**
  String get depotSimTaxRate;

  /// No description provided for @depotSimPartialExemption.
  ///
  /// In en, this message translates to:
  /// **'Partial exemption'**
  String get depotSimPartialExemption;

  /// No description provided for @depotSimTargetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Target success'**
  String get depotSimTargetSuccess;

  /// No description provided for @depotSimSource.
  ///
  /// In en, this message translates to:
  /// **'Returns from'**
  String get depotSimSource;

  /// No description provided for @depotSimSourceWorld.
  ///
  /// In en, this message translates to:
  /// **'MSCI World'**
  String get depotSimSourceWorld;

  /// No description provided for @depotSimSourceSp500.
  ///
  /// In en, this message translates to:
  /// **'S&P 500'**
  String get depotSimSourceSp500;

  /// No description provided for @depotSimSourceDepot.
  ///
  /// In en, this message translates to:
  /// **'My depot'**
  String get depotSimSourceDepot;

  /// No description provided for @depotSimSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get depotSimSourceManual;

  /// No description provided for @depotSimSourceIndexHint.
  ///
  /// In en, this message translates to:
  /// **'Random years from the index\'s monthly history since 1985 (price index in US dollars); the dividend yield is added on top.'**
  String get depotSimSourceIndexHint;

  /// No description provided for @depotSimSourceDepotHint.
  ///
  /// In en, this message translates to:
  /// **'Random years from your own time-weighted monthly returns. Needs a long history to say much.'**
  String get depotSimSourceDepotHint;

  /// No description provided for @depotSimSourceManualHint.
  ///
  /// In en, this message translates to:
  /// **'Yearly returns drawn from a log-normal distribution with the entered return and volatility.'**
  String get depotSimSourceManualHint;

  /// No description provided for @depotSimSuccess.
  ///
  /// In en, this message translates to:
  /// **'Money lasts (retiring at {age})'**
  String depotSimSuccess(int age);

  /// No description provided for @depotSimEarliestAge.
  ///
  /// In en, this message translates to:
  /// **'Earliest retirement at {target}'**
  String depotSimEarliestAge(String target);

  /// No description provided for @depotSimAtRetirement.
  ///
  /// In en, this message translates to:
  /// **'Depot at retirement (median)'**
  String get depotSimAtRetirement;

  /// No description provided for @depotSimLastsUntil.
  ///
  /// In en, this message translates to:
  /// **'Lasts at least until (worst 10 %)'**
  String get depotSimLastsUntil;

  /// No description provided for @depotSimAgeValue.
  ///
  /// In en, this message translates to:
  /// **'age {age}'**
  String depotSimAgeValue(int age);

  /// No description provided for @depotSimAgeBeyond.
  ///
  /// In en, this message translates to:
  /// **'beyond {age}'**
  String depotSimAgeBeyond(int age);

  /// No description provided for @depotSimResultHint.
  ///
  /// In en, this message translates to:
  /// **'{runs} simulated lives{history}. Values in today\'s money, after tax. A model, not a forecast.'**
  String depotSimResultHint(int runs, String history);

  /// No description provided for @depotSimHistoryYears.
  ///
  /// In en, this message translates to:
  /// **', drawn from {years} years of history'**
  String depotSimHistoryYears(int years);

  /// No description provided for @depotSimShortHistory.
  ///
  /// In en, this message translates to:
  /// **'Your depot history covers only {years} years, too short to stand for decades. Prefer an index.'**
  String depotSimShortHistory(int years);

  /// No description provided for @depotSimIndexFailed.
  ///
  /// In en, this message translates to:
  /// **'The index history could not be loaded. Check the connection or choose your depot or manual returns.'**
  String get depotSimIndexFailed;

  /// No description provided for @depotSimNoHistory.
  ///
  /// In en, this message translates to:
  /// **'Not enough monthly returns for a simulation yet.'**
  String get depotSimNoHistory;

  /// No description provided for @depotSimChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Depot value by age'**
  String get depotSimChartTitle;

  /// No description provided for @depotSimChartHint.
  ///
  /// In en, this message translates to:
  /// **'Dashed lines: retirement and state pension.'**
  String get depotSimChartHint;

  /// No description provided for @depotSimChartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Age {age}: {low} · {median} · {high}'**
  String depotSimChartTooltip(int age, String low, String median, String high);

  /// No description provided for @depotSimLegendOuter.
  ///
  /// In en, this message translates to:
  /// **'10–90 %'**
  String get depotSimLegendOuter;

  /// No description provided for @depotSimLegendInner.
  ///
  /// In en, this message translates to:
  /// **'25–75 %'**
  String get depotSimLegendInner;

  /// No description provided for @depotSimLegendMedian.
  ///
  /// In en, this message translates to:
  /// **'Median'**
  String get depotSimLegendMedian;

  /// No description provided for @depotSimLegendExpected.
  ///
  /// In en, this message translates to:
  /// **'Constant {rate} p.a.'**
  String depotSimLegendExpected(String rate);

  /// No description provided for @depotSimStrategiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal strategies'**
  String get depotSimStrategiesTitle;

  /// No description provided for @depotSimStrategyFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get depotSimStrategyFixed;

  /// No description provided for @depotSimStrategyGuardrails.
  ///
  /// In en, this message translates to:
  /// **'Guardrails'**
  String get depotSimStrategyGuardrails;

  /// No description provided for @depotSimRowSuccess.
  ///
  /// In en, this message translates to:
  /// **'Money lasts'**
  String get depotSimRowSuccess;

  /// No description provided for @depotSimRowLastsUntil.
  ///
  /// In en, this message translates to:
  /// **'Worst 10 % until'**
  String get depotSimRowLastsUntil;

  /// No description provided for @depotSimRowMedianEnd.
  ///
  /// In en, this message translates to:
  /// **'Median at {age}'**
  String depotSimRowMedianEnd(int age);

  /// No description provided for @depotSimRowWorstSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending in bad times'**
  String get depotSimRowWorstSpending;

  /// No description provided for @depotSimStrategyFixedHint.
  ///
  /// In en, this message translates to:
  /// **'Fixed: the planned spending every year, rising with inflation, whatever the market does.'**
  String get depotSimStrategyFixedHint;

  /// No description provided for @depotSimStrategyGuardrailsHint.
  ///
  /// In en, this message translates to:
  /// **'Guardrails: withdrawals drop by 10 % when they climb 20 % above the starting rate and recover when the depot does. Money lasts more often, at the cost of leaner years.'**
  String get depotSimStrategyGuardrailsHint;

  /// No description provided for @depotSimDividendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Living off dividends'**
  String get depotSimDividendsTitle;

  /// No description provided for @depotSimDividendsNow.
  ///
  /// In en, this message translates to:
  /// **'Net dividends today per month'**
  String get depotSimDividendsNow;

  /// No description provided for @depotSimDividendsCoverage.
  ///
  /// In en, this message translates to:
  /// **'Share of the spending gap'**
  String get depotSimDividendsCoverage;

  /// No description provided for @depotSimDividendsAgeMedian.
  ///
  /// In en, this message translates to:
  /// **'Cover the gap from (median)'**
  String get depotSimDividendsAgeMedian;

  /// No description provided for @depotSimDividendsAgeLate.
  ///
  /// In en, this message translates to:
  /// **'Cover the gap from (9 in 10 runs)'**
  String get depotSimDividendsAgeLate;

  /// No description provided for @depotSimDividendsHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps saving and reinvesting until net dividends pay spending minus pension, without selling a share. Uses the dividend yield above.'**
  String get depotSimDividendsHint;

  /// No description provided for @toolNameTrimz.
  ///
  /// In en, this message translates to:
  /// **'Trimz'**
  String get toolNameTrimz;

  /// No description provided for @toolDescTrimz.
  ///
  /// In en, this message translates to:
  /// **'Browse and watch AI-made series from trimz.tv'**
  String get toolDescTrimz;

  /// No description provided for @trimzRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get trimzRefresh;

  /// No description provided for @trimzSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search series'**
  String get trimzSearchHint;

  /// No description provided for @trimzSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search by title or creator.'**
  String get trimzSearchPrompt;

  /// No description provided for @trimzNoResults.
  ///
  /// In en, this message translates to:
  /// **'No series found for “{query}”.'**
  String trimzNoResults(String query);

  /// No description provided for @trimzAllGenres.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get trimzAllGenres;

  /// No description provided for @trimzContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue watching'**
  String get trimzContinueWatching;

  /// No description provided for @trimzMyList.
  ///
  /// In en, this message translates to:
  /// **'My list'**
  String get trimzMyList;

  /// No description provided for @trimzLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load trimz.tv. Check your connection.'**
  String get trimzLoadFailed;

  /// No description provided for @trimzEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get trimzEmpty;

  /// No description provided for @trimzEpisodeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String trimzEpisodeCount(int count);

  /// No description provided for @trimzViews.
  ///
  /// In en, this message translates to:
  /// **'{views} views'**
  String trimzViews(String views);

  /// No description provided for @trimzEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String trimzEpisode(int number);

  /// No description provided for @trimzEpisodeOf.
  ///
  /// In en, this message translates to:
  /// **'Episode {number} of {count}'**
  String trimzEpisodeOf(int number, int count);

  /// No description provided for @trimzEpisodeTitle.
  ///
  /// In en, this message translates to:
  /// **'{series} · Episode {number}/{count}'**
  String trimzEpisodeTitle(String series, int number, int count);

  /// No description provided for @trimzRuntimeHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String trimzRuntimeHours(int hours, int minutes);

  /// No description provided for @trimzRuntimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String trimzRuntimeMinutes(int minutes);

  /// No description provided for @trimzBy.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String trimzBy(String name);

  /// No description provided for @trimzPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get trimzPlay;

  /// No description provided for @trimzContinueEpisode.
  ///
  /// In en, this message translates to:
  /// **'Continue episode {number}'**
  String trimzContinueEpisode(int number);

  /// No description provided for @trimzStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get trimzStartOver;

  /// No description provided for @trimzAddToList.
  ///
  /// In en, this message translates to:
  /// **'Add to my list'**
  String get trimzAddToList;

  /// No description provided for @trimzOnList.
  ///
  /// In en, this message translates to:
  /// **'On my list'**
  String get trimzOnList;

  /// No description provided for @trimzWatched.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get trimzWatched;

  /// No description provided for @trimzMarkWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as watched'**
  String get trimzMarkWatched;

  /// No description provided for @trimzMarkUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as unwatched'**
  String get trimzMarkUnwatched;

  /// No description provided for @trimzNoEpisodes.
  ///
  /// In en, this message translates to:
  /// **'This series has no playable episodes.'**
  String get trimzNoEpisodes;

  /// No description provided for @trimzOpenOnWeb.
  ///
  /// In en, this message translates to:
  /// **'Open on trimz.tv'**
  String get trimzOpenOnWeb;

  /// No description provided for @trimzOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get trimzOpenFailed;

  /// No description provided for @trimzRemoveFromContinue.
  ///
  /// In en, this message translates to:
  /// **'Remove from Continue watching?'**
  String get trimzRemoveFromContinue;

  /// No description provided for @trimzSettingsPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get trimzSettingsPlayback;

  /// No description provided for @trimzAdaptiveStream.
  ///
  /// In en, this message translates to:
  /// **'Adaptive streaming'**
  String get trimzAdaptiveStream;

  /// No description provided for @trimzAdaptiveStreamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjusts the quality to your connection. Off plays the original file in full quality, about 60 MB per minute.'**
  String get trimzAdaptiveStreamSubtitle;

  /// No description provided for @trimzAutoplayNext.
  ///
  /// In en, this message translates to:
  /// **'Play next episode automatically'**
  String get trimzAutoplayNext;

  /// No description provided for @trimzAutoplayNextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Episodes run one after another like one long show'**
  String get trimzAutoplayNextSubtitle;

  /// No description provided for @trimzPlayerSettings.
  ///
  /// In en, this message translates to:
  /// **'Player settings'**
  String get trimzPlayerSettings;

  /// No description provided for @trimzPlayerSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gestures, speed, resume and more'**
  String get trimzPlayerSettingsSubtitle;

  /// No description provided for @trimzSettingsCatalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get trimzSettingsCatalog;

  /// No description provided for @trimzTranslatedTitles.
  ///
  /// In en, this message translates to:
  /// **'Translated titles'**
  String get trimzTranslatedTitles;

  /// No description provided for @trimzTranslatedTitlesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rows and titles in the app language where trimz.tv offers them'**
  String get trimzTranslatedTitlesSubtitle;

  /// No description provided for @trimzSettingsData.
  ///
  /// In en, this message translates to:
  /// **'Stored data'**
  String get trimzSettingsData;

  /// No description provided for @trimzClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear watch history'**
  String get trimzClearHistory;

  /// No description provided for @trimzClearHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Forget where you left each series'**
  String get trimzClearHistorySubtitle;

  /// No description provided for @trimzClearHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Continue watching will be empty and every series starts at episode 1 again.'**
  String get trimzClearHistoryBody;

  /// No description provided for @trimzClearList.
  ///
  /// In en, this message translates to:
  /// **'Clear my list'**
  String get trimzClearList;

  /// No description provided for @trimzClearListBody.
  ///
  /// In en, this message translates to:
  /// **'Removes every series from your list.'**
  String get trimzClearListBody;

  /// No description provided for @trimzCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get trimzCleared;

  /// No description provided for @trimzAbout.
  ///
  /// In en, this message translates to:
  /// **'The series come from trimz.tv, where its users make them with AI.'**
  String get trimzAbout;

  /// No description provided for @toolNameCaseLog.
  ///
  /// In en, this message translates to:
  /// **'Case Log'**
  String get toolNameCaseLog;

  /// No description provided for @toolDescCaseLog.
  ///
  /// In en, this message translates to:
  /// **'Track ongoing correspondence, deadlines and evidence chronologically'**
  String get toolDescCaseLog;

  /// No description provided for @caseLogSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cases, contacts, notes...'**
  String get caseLogSearchHint;

  /// No description provided for @caseLogFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get caseLogFilterAll;

  /// No description provided for @caseLogFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get caseLogFilterActive;

  /// No description provided for @caseLogStatusActionNeeded.
  ///
  /// In en, this message translates to:
  /// **'My turn'**
  String get caseLogStatusActionNeeded;

  /// No description provided for @caseLogStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get caseLogStatusWaiting;

  /// No description provided for @caseLogStatusDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get caseLogStatusDeadline;

  /// No description provided for @caseLogStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get caseLogStatusClosed;

  /// No description provided for @caseLogDirOutgoing.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get caseLogDirOutgoing;

  /// No description provided for @caseLogDirIncoming.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get caseLogDirIncoming;

  /// No description provided for @caseLogDirCall.
  ///
  /// In en, this message translates to:
  /// **'Call / Meeting'**
  String get caseLogDirCall;

  /// No description provided for @caseLogDirNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get caseLogDirNote;

  /// No description provided for @caseLogChannelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get caseLogChannelEmail;

  /// No description provided for @caseLogChannelLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get caseLogChannelLetter;

  /// No description provided for @caseLogChannelPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get caseLogChannelPhone;

  /// No description provided for @caseLogChannelChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get caseLogChannelChat;

  /// No description provided for @caseLogChannelInPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get caseLogChannelInPerson;

  /// No description provided for @caseLogChannelOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get caseLogChannelOther;

  /// No description provided for @caseLogNewCase.
  ///
  /// In en, this message translates to:
  /// **'New case'**
  String get caseLogNewCase;

  /// No description provided for @caseLogEditCase.
  ///
  /// In en, this message translates to:
  /// **'Edit case'**
  String get caseLogEditCase;

  /// No description provided for @caseLogDeleteCase.
  ///
  /// In en, this message translates to:
  /// **'Delete case'**
  String get caseLogDeleteCase;

  /// No description provided for @caseLogDeleteCaseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\" and all its log entries and attachments?'**
  String caseLogDeleteCaseConfirm(String title);

  /// No description provided for @caseLogEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No cases yet'**
  String get caseLogEmptyTitle;

  /// No description provided for @caseLogEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log long-running issues like landlord defects, warranties or claims with a clear timeline and proof export.'**
  String get caseLogEmptySubtitle;

  /// No description provided for @caseLogSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Select a case to view its status and timeline'**
  String get caseLogSelectHint;

  /// No description provided for @caseLogFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get caseLogFieldTitle;

  /// No description provided for @caseLogFieldTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Heating defect in bedroom'**
  String get caseLogFieldTitleHint;

  /// No description provided for @caseLogFieldCounterparty.
  ///
  /// In en, this message translates to:
  /// **'Counterparty / Contact'**
  String get caseLogFieldCounterparty;

  /// No description provided for @caseLogFieldCounterpartyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Property management'**
  String get caseLogFieldCounterpartyHint;

  /// No description provided for @caseLogFieldReference.
  ///
  /// In en, this message translates to:
  /// **'Reference / Ticket ID'**
  String get caseLogFieldReference;

  /// No description provided for @caseLogFieldReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ref. 2026-441'**
  String get caseLogFieldReferenceHint;

  /// No description provided for @caseLogFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get caseLogFieldStatus;

  /// No description provided for @caseLogFieldSummary.
  ///
  /// In en, this message translates to:
  /// **'Current status / Summary'**
  String get caseLogFieldSummary;

  /// No description provided for @caseLogFieldSummaryHint.
  ///
  /// In en, this message translates to:
  /// **'Where things stand right now...'**
  String get caseLogFieldSummaryHint;

  /// No description provided for @caseLogFieldNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get caseLogFieldNextStep;

  /// No description provided for @caseLogFieldNextStepHint.
  ///
  /// In en, this message translates to:
  /// **'What happens next or if deadline expires...'**
  String get caseLogFieldNextStepHint;

  /// No description provided for @caseLogFieldDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get caseLogFieldDeadline;

  /// No description provided for @caseLogNoDeadline.
  ///
  /// In en, this message translates to:
  /// **'No deadline'**
  String get caseLogNoDeadline;

  /// No description provided for @caseLogDeadlineOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue: {date}'**
  String caseLogDeadlineOverdue(String date);

  /// No description provided for @caseLogDeadlineDue.
  ///
  /// In en, this message translates to:
  /// **'Deadline: {date}'**
  String caseLogDeadlineDue(String date);

  /// No description provided for @caseLogTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Chronological Log'**
  String get caseLogTimelineTitle;

  /// No description provided for @caseLogTimelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries yet. Add the first email, call or note.'**
  String get caseLogTimelineEmpty;

  /// No description provided for @caseLogAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get caseLogAddEntry;

  /// No description provided for @caseLogEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get caseLogEditEntry;

  /// No description provided for @caseLogDeleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get caseLogDeleteEntry;

  /// No description provided for @caseLogDeleteEntryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this log entry and its attachments?'**
  String get caseLogDeleteEntryConfirm;

  /// No description provided for @caseLogEntryDirection.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get caseLogEntryDirection;

  /// No description provided for @caseLogEntryChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get caseLogEntryChannel;

  /// No description provided for @caseLogEntryDate.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get caseLogEntryDate;

  /// No description provided for @caseLogEntrySubject.
  ///
  /// In en, this message translates to:
  /// **'Summary / Subject'**
  String get caseLogEntrySubject;

  /// No description provided for @caseLogEntrySubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sent defect notice with 14-day deadline'**
  String get caseLogEntrySubjectHint;

  /// No description provided for @caseLogEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Details / Quote'**
  String get caseLogEntryBody;

  /// No description provided for @caseLogEntryBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Key points, pasted email text or call notes...'**
  String get caseLogEntryBodyHint;

  /// No description provided for @caseLogAttachments.
  ///
  /// In en, this message translates to:
  /// **'Evidence / Attachments'**
  String get caseLogAttachments;

  /// No description provided for @caseLogAddFile.
  ///
  /// In en, this message translates to:
  /// **'Add file'**
  String get caseLogAddFile;

  /// No description provided for @caseLogTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get caseLogTakePhoto;

  /// No description provided for @caseLogAttachmentTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File exceeds {limit} limit'**
  String caseLogAttachmentTooLarge(String limit);

  /// No description provided for @caseLogSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get caseLogSortNewest;

  /// No description provided for @caseLogSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get caseLogSortOldest;

  /// No description provided for @caseLogEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No entries} =1{1 entry} other{{count} entries}}'**
  String caseLogEntryCount(int count);

  /// No description provided for @caseLogExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF protocol'**
  String get caseLogExportPdf;

  /// No description provided for @caseLogExportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export Markdown'**
  String get caseLogExportMarkdown;

  /// No description provided for @caseLogExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String caseLogExportFailed(String error);

  /// No description provided for @caseLogTodoSection.
  ///
  /// In en, this message translates to:
  /// **'Todo follow-up'**
  String get caseLogTodoSection;

  /// No description provided for @caseLogTodoCreate.
  ///
  /// In en, this message translates to:
  /// **'Create follow-up in Todo'**
  String get caseLogTodoCreate;

  /// No description provided for @caseLogTodoOpen.
  ///
  /// In en, this message translates to:
  /// **'Open in Todo'**
  String get caseLogTodoOpen;

  /// No description provided for @caseLogTodoSyncDeadline.
  ///
  /// In en, this message translates to:
  /// **'Sync deadline to Todo'**
  String get caseLogTodoSyncDeadline;

  /// No description provided for @caseLogTodoLinkedDone.
  ///
  /// In en, this message translates to:
  /// **'Follow-up completed'**
  String get caseLogTodoLinkedDone;

  /// No description provided for @caseLogTodoLinkedDue.
  ///
  /// In en, this message translates to:
  /// **'Follow-up due {date}'**
  String caseLogTodoLinkedDue(String date);

  /// No description provided for @caseLogTodoLinkedOpen.
  ///
  /// In en, this message translates to:
  /// **'Linked follow-up open'**
  String get caseLogTodoLinkedOpen;

  /// No description provided for @caseLogTodoCreatedSnack.
  ///
  /// In en, this message translates to:
  /// **'Follow-up added to Todo'**
  String get caseLogTodoCreatedSnack;

  /// No description provided for @caseLogTodoSyncedSnack.
  ///
  /// In en, this message translates to:
  /// **'Deadline synced to Todo'**
  String get caseLogTodoSyncedSnack;

  /// No description provided for @caseLogTodoPrefix.
  ///
  /// In en, this message translates to:
  /// **'Follow-up: {title}'**
  String caseLogTodoPrefix(String title);

  /// No description provided for @caseLogPdfGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated on {date}'**
  String caseLogPdfGenerated(String date);

  /// No description provided for @caseLogTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get caseLogTitleRequired;

  /// No description provided for @caseLogMissing.
  ///
  /// In en, this message translates to:
  /// **'Case not found'**
  String get caseLogMissing;

  /// No description provided for @todoCaseSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Case Log'**
  String get todoCaseSectionTitle;

  /// No description provided for @todoCaseConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert to Case Log'**
  String get todoCaseConvert;

  /// No description provided for @todoCaseConvertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track correspondence, status and evidence chronologically'**
  String get todoCaseConvertSubtitle;

  /// No description provided for @todoCaseOpen.
  ///
  /// In en, this message translates to:
  /// **'Open case'**
  String get todoCaseOpen;

  /// No description provided for @todoCaseUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get todoCaseUnlink;

  /// No description provided for @todoCaseConvertedSnack.
  ///
  /// In en, this message translates to:
  /// **'Case created and linked'**
  String get todoCaseConvertedSnack;

  /// No description provided for @todoCaseBadge.
  ///
  /// In en, this message translates to:
  /// **'Case'**
  String get todoCaseBadge;

  /// No description provided for @caseLogContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts / Involved parties'**
  String get caseLogContacts;

  /// No description provided for @caseLogAddContactHint.
  ///
  /// In en, this message translates to:
  /// **'Add contact (e.g. Landlord, CC: Lawyer)...'**
  String get caseLogAddContactHint;

  /// No description provided for @caseLogAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get caseLogAddContact;

  /// No description provided for @caseLogEntryParticipants.
  ///
  /// In en, this message translates to:
  /// **'Recipients / Involved (To, CC, From)'**
  String get caseLogEntryParticipants;

  /// No description provided for @caseLogEntryParticipantsHint.
  ///
  /// In en, this message translates to:
  /// **'Add recipient or CC...'**
  String get caseLogEntryParticipantsHint;

  /// No description provided for @caseLogLogNextStep.
  ///
  /// In en, this message translates to:
  /// **'Log as entry'**
  String get caseLogLogNextStep;

  /// No description provided for @caseLogTodoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Todo'**
  String get caseLogTodoAdd;

  /// No description provided for @caseLogTodoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No follow-up todos linked yet'**
  String get caseLogTodoEmpty;

  /// No description provided for @caseLogMarkdownPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get caseLogMarkdownPreview;

  /// No description provided for @caseLogMarkdownEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get caseLogMarkdownEdit;

  /// No description provided for @caseLogToolbarQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get caseLogToolbarQuote;

  /// No description provided for @caseLogImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from Markdown'**
  String get caseLogImportTitle;

  /// No description provided for @caseLogImportMenu.
  ///
  /// In en, this message translates to:
  /// **'Import Markdown'**
  String get caseLogImportMenu;

  /// No description provided for @caseLogImportLoadFile.
  ///
  /// In en, this message translates to:
  /// **'Load .md file'**
  String get caseLogImportLoadFile;

  /// No description provided for @caseLogImportPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste clipboard'**
  String get caseLogImportPaste;

  /// No description provided for @caseLogImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import case'**
  String get caseLogImportButton;

  /// No description provided for @caseLogImportInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Markdown content'**
  String get caseLogImportInputLabel;

  /// No description provided for @caseLogImportInputHint.
  ///
  /// In en, this message translates to:
  /// **'Paste Markdown with YAML frontmatter here or load a .md file...'**
  String get caseLogImportInputHint;

  /// No description provided for @caseLogImportPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import preview'**
  String get caseLogImportPreviewTitle;

  /// No description provided for @caseLogImportEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Paste or load Markdown content first.'**
  String get caseLogImportEmptyError;

  /// No description provided for @caseLogImportNoTitleError.
  ///
  /// In en, this message translates to:
  /// **'Missing title (set `title:` in YAML frontmatter or a `# Title` heading).'**
  String get caseLogImportNoTitleError;

  /// No description provided for @caseLogImportSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'Imported \"{title}\" ({count} entries)'**
  String caseLogImportSuccessSnack(String title, int count);

  /// No description provided for @caseLogImportGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Format & AI Prompt'**
  String get caseLogImportGuideTitle;

  /// No description provided for @caseLogImportGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How to structure Markdown so all fields & timeline entries import cleanly'**
  String get caseLogImportGuideSubtitle;

  /// No description provided for @caseLogImportCopyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Copy AI prompt'**
  String get caseLogImportCopyPrompt;

  /// No description provided for @caseLogImportPromptCopied.
  ///
  /// In en, this message translates to:
  /// **'AI prompt copied to clipboard'**
  String get caseLogImportPromptCopied;

  /// No description provided for @caseLogImportAiPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-use AI prompt'**
  String get caseLogImportAiPromptTitle;

  /// No description provided for @caseLogImportFormatSummary.
  ///
  /// In en, this message translates to:
  /// **'Start the file with YAML frontmatter (`---`) for title, status, contacts, reference, deadline, next_step and tags. Put the current status under `## Summary` and each chronological event under `## Timeline` as a `### YYYY-MM-DD HH:MM | direction | channel | subject` heading (optional `Participants: ...` line right below, then Markdown body).'**
  String get caseLogImportFormatSummary;

  /// No description provided for @caseLogFieldTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get caseLogFieldTags;

  /// No description provided for @caseLogAddTagHint.
  ///
  /// In en, this message translates to:
  /// **'Add tag (e.g. housing, warranty)...'**
  String get caseLogAddTagHint;

  /// No description provided for @caseLogDeleteAttachmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete attachment \"{name}\"?'**
  String caseLogDeleteAttachmentConfirm(String name);

  /// No description provided for @caseLogNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching cases'**
  String get caseLogNoMatches;

  /// No description provided for @caseLogFileReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read file: {error}'**
  String caseLogFileReadError(String error);

  /// No description provided for @caseLogAiContextCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy AI context'**
  String get caseLogAiContextCopy;

  /// No description provided for @caseLogAiContextCopied.
  ///
  /// In en, this message translates to:
  /// **'Case context & AI prompt copied to clipboard'**
  String get caseLogAiContextCopied;

  /// No description provided for @caseLogAiContextSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Save AI context (.md)'**
  String get caseLogAiContextSaveFile;

  /// No description provided for @caseLogAppendMenu.
  ///
  /// In en, this message translates to:
  /// **'Append from Markdown'**
  String get caseLogAppendMenu;

  /// No description provided for @caseLogAppendTitle.
  ///
  /// In en, this message translates to:
  /// **'Update case from Markdown'**
  String get caseLogAppendTitle;

  /// No description provided for @caseLogAppendButton.
  ///
  /// In en, this message translates to:
  /// **'Apply update'**
  String get caseLogAppendButton;

  /// No description provided for @caseLogAppendNothingError.
  ///
  /// In en, this message translates to:
  /// **'No new entries or changed fields detected.'**
  String get caseLogAppendNothingError;

  /// No description provided for @caseLogAppendSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'Updated \"{title}\" (+{count} new entries)'**
  String caseLogAppendSuccessSnack(String title, int count);

  /// No description provided for @caseLogAppendDuplicatesSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 existing entry skipped} other{{count} existing entries skipped}}'**
  String caseLogAppendDuplicatesSkipped(int count);

  /// No description provided for @caseLogAppendNewEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new entries} =1{1 new entry} other{{count} new entries}}'**
  String caseLogAppendNewEntries(int count);

  /// No description provided for @caseLogAppendUpdateSummary.
  ///
  /// In en, this message translates to:
  /// **'Update summary'**
  String get caseLogAppendUpdateSummary;

  /// No description provided for @caseLogAppendUpdateMeta.
  ///
  /// In en, this message translates to:
  /// **'Update case metadata (status, deadline, next step, contacts/tags)'**
  String get caseLogAppendUpdateMeta;

  /// No description provided for @caseLogAppendGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste new timeline entries or status updates from your AI chat to append to this case'**
  String get caseLogAppendGuideSubtitle;

  /// No description provided for @caseLogAppendFormatSummary.
  ///
  /// In en, this message translates to:
  /// **'Paste new `### YYYY-MM-DD HH:MM | direction | channel | subject` entries (with or without `## Timeline`). Optionally include YAML frontmatter (`status`, `deadline`, `next_step`, `contacts`, `tags`) or `## Summary` to update the case. Already existing entries are skipped automatically.'**
  String get caseLogAppendFormatSummary;

  /// No description provided for @caseLogPdfAttachmentIndex.
  ///
  /// In en, this message translates to:
  /// **'Attachment Index'**
  String get caseLogPdfAttachmentIndex;

  /// No description provided for @caseLogPdfAttachmentCaseLevel.
  ///
  /// In en, this message translates to:
  /// **'General case file'**
  String get caseLogPdfAttachmentCaseLevel;

  /// No description provided for @markdownPasteAsMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Paste Markdown'**
  String get markdownPasteAsMarkdown;

  /// No description provided for @markdownPasteEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty'**
  String get markdownPasteEmpty;

  /// No description provided for @markdownRawSyntax.
  ///
  /// In en, this message translates to:
  /// **'Markdown syntax'**
  String get markdownRawSyntax;

  /// No description provided for @unsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsavedChangesTitle;

  /// No description provided for @unsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Save before leaving?'**
  String get unsavedChangesMessage;

  /// No description provided for @unsavedChangesDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get unsavedChangesDiscard;

  /// No description provided for @unsavedChangesKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get unsavedChangesKeepEditing;

  /// No description provided for @toolNameFileHub.
  ///
  /// In en, this message translates to:
  /// **'File Hub'**
  String get toolNameFileHub;

  /// No description provided for @toolDescFileHub.
  ///
  /// In en, this message translates to:
  /// **'Open any file: hands it to the right tool or shows it itself'**
  String get toolDescFileHub;

  /// No description provided for @fileHubTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Any file'**
  String get fileHubTypeLabel;

  /// No description provided for @fileHubDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Open files'**
  String get fileHubDropTitle;

  /// No description provided for @fileHubDropSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drop, pick or share files here — mail, archives, calendars, contacts, certificates and more'**
  String get fileHubDropSubtitle;

  /// No description provided for @fileHubClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get fileHubClearAll;

  /// No description provided for @fileHubSettings.
  ///
  /// In en, this message translates to:
  /// **'File Hub settings'**
  String get fileHubSettings;

  /// No description provided for @fileHubOpenWith.
  ///
  /// In en, this message translates to:
  /// **'Open with'**
  String get fileHubOpenWith;

  /// No description provided for @fileHubBuiltInViewer.
  ///
  /// In en, this message translates to:
  /// **'Built-in viewer'**
  String get fileHubBuiltInViewer;

  /// No description provided for @fileHubSetDefault.
  ///
  /// In en, this message translates to:
  /// **'Always open {mime} with this'**
  String fileHubSetDefault(String mime);

  /// No description provided for @fileHubClearDefault.
  ///
  /// In en, this message translates to:
  /// **'Remove default'**
  String get fileHubClearDefault;

  /// No description provided for @fileHubShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get fileHubShare;

  /// No description provided for @fileHubOpenExternally.
  ///
  /// In en, this message translates to:
  /// **'Other app'**
  String get fileHubOpenExternally;

  /// No description provided for @fileHubSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save copy'**
  String get fileHubSaveCopy;

  /// No description provided for @fileHubRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get fileHubRemove;

  /// No description provided for @fileHubCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get fileHubCopy;

  /// No description provided for @fileHubCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read \"{name}\"'**
  String fileHubCopyFailed(String name);

  /// No description provided for @fileHubSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get fileHubSize;

  /// No description provided for @fileHubDeclaredType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get fileHubDeclaredType;

  /// No description provided for @fileHubDetectedType.
  ///
  /// In en, this message translates to:
  /// **'Detected from content'**
  String get fileHubDetectedType;

  /// No description provided for @fileHubFrom.
  ///
  /// In en, this message translates to:
  /// **'Taken from'**
  String get fileHubFrom;

  /// No description provided for @fileHubSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get fileHubSource;

  /// No description provided for @fileHubSourceStream.
  ///
  /// In en, this message translates to:
  /// **'Streamed, not copied'**
  String get fileHubSourceStream;

  /// No description provided for @fileHubSourceLocal.
  ///
  /// In en, this message translates to:
  /// **'Local file'**
  String get fileHubSourceLocal;

  /// No description provided for @fileHubMimeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Name and content disagree: this looks like {mime}'**
  String fileHubMimeMismatch(String mime);

  /// No description provided for @fileHubComputeHash.
  ///
  /// In en, this message translates to:
  /// **'Compute SHA-256'**
  String get fileHubComputeHash;

  /// No description provided for @fileHubParseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read this file: {error}'**
  String fileHubParseFailed(String error);

  /// No description provided for @fileHubTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Too large for the built-in viewer ({size}). Open it with another tool.'**
  String fileHubTooLarge(String size);

  /// No description provided for @fileHubViewerEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fileHubViewerEmail;

  /// No description provided for @fileHubViewerArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get fileHubViewerArchive;

  /// No description provided for @fileHubViewerCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get fileHubViewerCalendar;

  /// No description provided for @fileHubViewerContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get fileHubViewerContacts;

  /// No description provided for @fileHubViewerCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get fileHubViewerCertificate;

  /// No description provided for @fileHubViewerTrack.
  ///
  /// In en, this message translates to:
  /// **'GPS track'**
  String get fileHubViewerTrack;

  /// No description provided for @fileHubViewerTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get fileHubViewerTable;

  /// No description provided for @fileHubViewerJson.
  ///
  /// In en, this message translates to:
  /// **'JSON tree'**
  String get fileHubViewerJson;

  /// No description provided for @fileHubNoSubject.
  ///
  /// In en, this message translates to:
  /// **'(no subject)'**
  String get fileHubNoSubject;

  /// No description provided for @fileHubMailFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fileHubMailFrom;

  /// No description provided for @fileHubMailTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get fileHubMailTo;

  /// No description provided for @fileHubMailCc.
  ///
  /// In en, this message translates to:
  /// **'Cc'**
  String get fileHubMailCc;

  /// No description provided for @fileHubMailReplyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to'**
  String get fileHubMailReplyTo;

  /// No description provided for @fileHubMailDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get fileHubMailDate;

  /// No description provided for @fileHubMailHtml.
  ///
  /// In en, this message translates to:
  /// **'Formatted'**
  String get fileHubMailHtml;

  /// No description provided for @fileHubMailText.
  ///
  /// In en, this message translates to:
  /// **'Plain text'**
  String get fileHubMailText;

  /// No description provided for @fileHubMailNoBody.
  ///
  /// In en, this message translates to:
  /// **'This message has no text'**
  String get fileHubMailNoBody;

  /// No description provided for @fileHubMailHeaders.
  ///
  /// In en, this message translates to:
  /// **'All headers'**
  String get fileHubMailHeaders;

  /// No description provided for @fileHubAttachments.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 attachment} other{{count} attachments}}'**
  String fileHubAttachments(int count);

  /// No description provided for @fileHubRemoteImagesBlocked.
  ///
  /// In en, this message translates to:
  /// **'Remote images are blocked'**
  String get fileHubRemoteImagesBlocked;

  /// No description provided for @fileHubLoadImages.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get fileHubLoadImages;

  /// No description provided for @fileHubArchiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String fileHubArchiveCount(int count);

  /// No description provided for @fileHubArchivePassword.
  ///
  /// In en, this message translates to:
  /// **'This archive needs a password'**
  String get fileHubArchivePassword;

  /// No description provided for @fileHubDecompressed.
  ///
  /// In en, this message translates to:
  /// **'Decompressed file'**
  String get fileHubDecompressed;

  /// No description provided for @fileHubExtractFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not extract \"{name}\"'**
  String fileHubExtractFailed(String name);

  /// No description provided for @fileHubFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get fileHubFilter;

  /// No description provided for @fileHubCalendarEmpty.
  ///
  /// In en, this message translates to:
  /// **'No events in this calendar'**
  String get fileHubCalendarEmpty;

  /// No description provided for @fileHubCalendarInvitation.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get fileHubCalendarInvitation;

  /// No description provided for @fileHubCalendarCancellation.
  ///
  /// In en, this message translates to:
  /// **'Cancellation'**
  String get fileHubCalendarCancellation;

  /// No description provided for @fileHubCalendarEventCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String fileHubCalendarEventCount(int count);

  /// No description provided for @fileHubCalendarWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get fileHubCalendarWhen;

  /// No description provided for @fileHubCalendarWhere.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get fileHubCalendarWhere;

  /// No description provided for @fileHubCalendarOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get fileHubCalendarOrganizer;

  /// No description provided for @fileHubCalendarAttendees.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 attendee} other{{count} attendees}}'**
  String fileHubCalendarAttendees(int count);

  /// No description provided for @fileHubCalendarRepeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get fileHubCalendarRepeats;

  /// No description provided for @fileHubCalendarStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get fileHubCalendarStatus;

  /// No description provided for @fileHubCalendarDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get fileHubCalendarDescription;

  /// No description provided for @fileHubContactsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts in this file'**
  String get fileHubContactsEmpty;

  /// No description provided for @fileHubContactsUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get fileHubContactsUnnamed;

  /// No description provided for @fileHubContactsPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get fileHubContactsPhone;

  /// No description provided for @fileHubContactsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fileHubContactsEmail;

  /// No description provided for @fileHubContactsAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get fileHubContactsAddress;

  /// No description provided for @fileHubContactsBirthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get fileHubContactsBirthday;

  /// No description provided for @fileHubContactsNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get fileHubContactsNote;

  /// No description provided for @fileHubCertValid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get fileHubCertValid;

  /// No description provided for @fileHubCertExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get fileHubCertExpired;

  /// No description provided for @fileHubCertNotYetValid.
  ///
  /// In en, this message translates to:
  /// **'Not yet valid'**
  String get fileHubCertNotYetValid;

  /// No description provided for @fileHubCertSelfSigned.
  ///
  /// In en, this message translates to:
  /// **'Self-signed'**
  String get fileHubCertSelfSigned;

  /// No description provided for @fileHubCertSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get fileHubCertSubject;

  /// No description provided for @fileHubCertIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issuer'**
  String get fileHubCertIssuer;

  /// No description provided for @fileHubCertValidity.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get fileHubCertValidity;

  /// No description provided for @fileHubCertAltNames.
  ///
  /// In en, this message translates to:
  /// **'Alternative names'**
  String get fileHubCertAltNames;

  /// No description provided for @fileHubCertKey.
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get fileHubCertKey;

  /// No description provided for @fileHubCertSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get fileHubCertSignature;

  /// No description provided for @fileHubCertSerial.
  ///
  /// In en, this message translates to:
  /// **'Serial number'**
  String get fileHubCertSerial;

  /// No description provided for @fileHubCertBlockHidden.
  ///
  /// In en, this message translates to:
  /// **'{size}, not displayed'**
  String fileHubCertBlockHidden(String size);

  /// No description provided for @fileHubTrackEmpty.
  ///
  /// In en, this message translates to:
  /// **'No track or waypoint in this file'**
  String get fileHubTrackEmpty;

  /// No description provided for @fileHubTrackDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get fileHubTrackDistance;

  /// No description provided for @fileHubTrackDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get fileHubTrackDuration;

  /// No description provided for @fileHubTrackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg. speed'**
  String get fileHubTrackSpeed;

  /// No description provided for @fileHubTrackElevation.
  ///
  /// In en, this message translates to:
  /// **'Climb / descent'**
  String get fileHubTrackElevation;

  /// No description provided for @fileHubTrackPoints.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get fileHubTrackPoints;

  /// No description provided for @fileHubTableEmpty.
  ///
  /// In en, this message translates to:
  /// **'This table is empty'**
  String get fileHubTableEmpty;

  /// No description provided for @fileHubTableHeaderRow.
  ///
  /// In en, this message translates to:
  /// **'First row is header'**
  String get fileHubTableHeaderRow;

  /// No description provided for @fileHubTableSummary.
  ///
  /// In en, this message translates to:
  /// **'{rows} rows · {columns} columns · separator {delimiter}'**
  String fileHubTableSummary(int rows, int columns, String delimiter);

  /// No description provided for @fileHubJsonExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand all'**
  String get fileHubJsonExpandAll;

  /// No description provided for @fileHubJsonCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse all'**
  String get fileHubJsonCollapseAll;

  /// No description provided for @fileHubSettingsOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get fileHubSettingsOpening;

  /// No description provided for @fileHubSettingsAutoOpen.
  ///
  /// In en, this message translates to:
  /// **'Open with the default right away'**
  String get fileHubSettingsAutoOpen;

  /// No description provided for @fileHubSettingsAutoOpenHint.
  ///
  /// In en, this message translates to:
  /// **'A single file with a starred default skips the hub page'**
  String get fileHubSettingsAutoOpenHint;

  /// No description provided for @fileHubSettingsRemoteImages.
  ///
  /// In en, this message translates to:
  /// **'Load remote images in emails'**
  String get fileHubSettingsRemoteImages;

  /// No description provided for @fileHubSettingsRemoteImagesHint.
  ///
  /// In en, this message translates to:
  /// **'Off keeps senders from seeing when you open a mail'**
  String get fileHubSettingsRemoteImagesHint;

  /// No description provided for @fileHubSettingsDefaults.
  ///
  /// In en, this message translates to:
  /// **'Defaults by type'**
  String get fileHubSettingsDefaults;

  /// No description provided for @fileHubSettingsDefaultsHint.
  ///
  /// In en, this message translates to:
  /// **'Set with the star next to a handler'**
  String get fileHubSettingsDefaultsHint;

  /// No description provided for @fileHubSettingsNoDefaults.
  ///
  /// In en, this message translates to:
  /// **'No defaults yet'**
  String get fileHubSettingsNoDefaults;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
