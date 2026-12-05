// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appearanceTitle => 'Darstellung';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageEnglish => 'Englisch';

  @override
  String get settingsLanguageGerman => 'Deutsch';

  @override
  String get settingsCompactView => 'Kompakte Ansicht';

  @override
  String get settingsCompactViewSubtitle =>
      'Kleinere Karten, mehr Tools pro Zeile';

  @override
  String get settingsTvMode => 'TV-Modus';

  @override
  String get settingsTvModeSubtitle =>
      'Pfeiltasten verlassen Eingabefelder, Fokus wird hervorgehoben';

  @override
  String get settingsTvModeAuto => 'Automatisch';

  @override
  String get settingsTvModeOn => 'An';

  @override
  String get settingsTvModeOff => 'Aus';

  @override
  String get settingsSystemNotifications => 'Systembenachrichtigungen';

  @override
  String get settingsSystemNotificationsSubtitle =>
      'Systembenachrichtigungen aktivieren oder deaktivieren';

  @override
  String get settingsLowLatencyAudio => 'Audio mit geringer Latenz';

  @override
  String get settingsLowLatencyAudioSubtitle =>
      'Ermöglicht eine schnellere Audiowiedergabe. Deaktivieren, wenn die Bildschirmaufnahme stumm ist';

  @override
  String get settingsSortBy => 'Sortieren nach';

  @override
  String get settingsSortRecent => 'Zuletzt verwendet';

  @override
  String get settingsSortDefaultOrder => 'Standardreihenfolge';

  @override
  String get settingsSortName => 'Name';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonYes => 'Ja';

  @override
  String get commonNo => 'Nein';

  @override
  String get commonClear => 'Leeren';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonShare => 'Teilen';

  @override
  String get commonExport => 'Exportieren';

  @override
  String get commonImport => 'Importieren';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonError => 'Fehler';

  @override
  String get commonLoading => 'Wird geladen…';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonRemove => 'Entfernen';

  @override
  String get commonReset => 'Zurücksetzen';

  @override
  String get commonDecreaseTextSize => 'Text verkleinern';

  @override
  String get commonIncreaseTextSize => 'Text vergrößern';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonApply => 'Anwenden';

  @override
  String get commonOpen => 'Öffnen';

  @override
  String get commonSettings => 'Einstellungen';

  @override
  String get commonSearch => 'Suchen';

  @override
  String get commonConfirm => 'Bestätigen';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonHome => 'Startseite';

  @override
  String get commonBrowseFiles => 'Dateien durchsuchen';

  @override
  String get backgroundTaskOff => 'Aus';

  @override
  String backgroundTaskEveryMinutes(int minutes) {
    return 'Alle $minutes Minuten';
  }

  @override
  String backgroundTaskEveryHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Alle $hours Stunden',
      one: 'Jede Stunde',
    );
    return '$_temp0';
  }

  @override
  String get backgroundTaskEveryDay => 'Einmal täglich';

  @override
  String get backgroundTaskRunNow => 'Jetzt ausführen';

  @override
  String get backgroundTaskNeverRun => 'Noch nicht gelaufen';

  @override
  String backgroundTaskLastRun(String when, String detail) {
    return 'Letzter Lauf $when: $detail';
  }

  @override
  String get backgroundTaskDozeHint =>
      'Wann ein Hintergrundlauf wirklich stattfindet, entscheidet Android. Das Intervall ist eine Obergrenze, keine Zusage - im Tiefschlaf kann ein Lauf Stunden zu spät kommen.';

  @override
  String chipFailedToParseModule(Object error) {
    return 'Modul konnte nicht geladen werden: $error';
  }

  @override
  String chipFailedToOpenSharedFile(Object error) {
    return 'Geteilte Datei konnte nicht geöffnet werden: $error';
  }

  @override
  String get chipUnsupportedAudioOpenedInternally =>
      'Mit dem internen Audioplayer geöffnet';

  @override
  String get chipUnsupportedAudioFormat =>
      'Dieses Audioformat kann auf diesem Gerät nicht abgespielt werden';

  @override
  String chipAudioPlaybackFailed(Object error) {
    return 'Audiowiedergabe fehlgeschlagen: $error';
  }

  @override
  String get chipHideVisualizer => 'Visualisierung ausblenden';

  @override
  String get chipShowVisualizer => 'Visualisierung einblenden';

  @override
  String get chipLoadFiles => 'Dateien laden';

  @override
  String get chipModuleArchived => 'Modul archiviert';

  @override
  String get chipAlreadyInArchive => 'Bereits im Archiv';

  @override
  String get chipArchivedModuleNotFound => 'Archiviertes Modul nicht gefunden';

  @override
  String get chipModuleDataNotAvailable => 'Moduldaten nicht verfügbar';

  @override
  String get chipDeleteModuleTitle => 'Modul löschen';

  @override
  String get chipDeleteModuleMessage =>
      'Dieses Modul aus dem Archiv entfernen?';

  @override
  String chipSyncedResult(Object pulled, Object pushed) {
    return 'Synchronisiert: $pulled empfangen, $pushed gesendet';
  }

  @override
  String chipSyncFailed(Object error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String chipArchiveTitle(Object count) {
    return 'Archiv ($count)';
  }

  @override
  String get chipSyncTooltip => 'Synchronisieren';

  @override
  String get chipNoArchivedModules => 'Keine archivierten Module';

  @override
  String get chipDownloadTooltip => 'Herunterladen';

  @override
  String get chipUntitled => 'Ohne Titel';

  @override
  String get chipMetricChannels => 'Kanäle';

  @override
  String get chipMetricPatterns => 'Muster';

  @override
  String get chipMetricOrders => 'Positionen';

  @override
  String get chipMetricInstruments => 'Instrumente';

  @override
  String get chipMetricBpm => 'BPM';

  @override
  String get chipMetricSpeed => 'Tempo';

  @override
  String get chipEmptyDropTitle => 'Tracker-Modul hier ablegen';

  @override
  String get chipEmptyDropSubtitle => 'MOD- · XM- · IT-Dateien';

  @override
  String get chipEmptyTypeLabel => 'Tracker-Modul';

  @override
  String get chipNotificationTitle => 'Chiptune-Wiedergabe aktiv';

  @override
  String get chipNotificationText =>
      'ToolLab hält die Audiowiedergabe im Hintergrund aufrecht';

  @override
  String get treadmillNotificationTitle => 'Laufband-Training aktiv';

  @override
  String get treadmillNotificationText =>
      'ToolLab zeichnet deine Sitzung weiter auf';

  @override
  String get chipPauseTooltip => 'Pause';

  @override
  String get chipPlayTooltip => 'Abspielen';

  @override
  String get chipStopTooltip => 'Stopp';

  @override
  String get chipLoopingTooltip => 'Schleife aktiv';

  @override
  String get chipLoopOffTooltip => 'Schleife aus';

  @override
  String get chipRandomTooltip => 'Zufälliges Stück von The Mod Archive';

  @override
  String get chipNextRandomTooltip => 'Nächstes Zufallsstück';

  @override
  String get chipNextTrackTooltip => 'Nächster Titel';

  @override
  String get chipMiniPlayerTooltip => 'Läuft gerade';

  @override
  String get chipMiniOpenPlayer => 'Player öffnen';

  @override
  String get chipRandomMenuTooltip => 'Zufälliges Stück';

  @override
  String get chipRandomSourceLabel => 'Quelle';

  @override
  String get chipRandomSourceModArchive => 'The Mod Archive';

  @override
  String get chipRandomSourceServer => 'Meine Sammlung (Server)';

  @override
  String chipServerRandomFailed(Object error) {
    return 'Sammlung konnte nicht geladen werden: $error';
  }

  @override
  String chipPlaylistTitle(Object count) {
    return 'Wiedergabeliste ($count)';
  }

  @override
  String get chipFolderTooltip => 'Ordner abspielen';

  @override
  String get chipFolderEmpty =>
      'Keine abspielbaren Moduldateien in diesem Ordner';

  @override
  String get chipPlaylistNoSupported =>
      'Keine unterstützten Moduldateien ausgewählt';

  @override
  String get chipSelectOutputDevice => 'Ausgabegerät auswählen';

  @override
  String get chipTweaks => 'Feineinstellungen';

  @override
  String get chipInterpolation => 'Interpolation';

  @override
  String get chipInterpolationSinc => 'Sinc (am klarsten)';

  @override
  String get chipInterpolationCubic => 'Kubisch (weich)';

  @override
  String get chipInterpolationLinear => 'Linear (hell)';

  @override
  String get chipInterpolationNone => 'Keine (roh)';

  @override
  String get chipPreAmp => 'Vorverstärkung';

  @override
  String get chipAmigaFilter => 'Amiga-Filter';

  @override
  String get chipAmigaFilterAuto => 'Auto';

  @override
  String get chipAmigaFilterOn => 'An';

  @override
  String get chipAmigaFilterOff => 'Aus';

  @override
  String get chipVolumeRamping => 'Lautstärke-Rampe';

  @override
  String get chipRampOff => 'Aus';

  @override
  String get chipRampFast => 'Schnell';

  @override
  String get chipRampSmooth => 'Weich';

  @override
  String get chipStereoSeparation => 'Stereo-Trennung';

  @override
  String get chipDefaultDevice => 'Standardgerät';

  @override
  String chipOutputDeviceChanged(Object name) {
    return 'Ausgabegerät geändert auf $name';
  }

  @override
  String get chipRandomTitle => 'Zufälliges Stück';

  @override
  String get chipRandomFetching =>
      'Zufälliges Stück von The Mod Archive wird geladen…';

  @override
  String chipRandomFetchFailed(Object error) {
    return 'Zufälliges Stück konnte nicht geladen werden: $error';
  }

  @override
  String get chipRandomRetry => 'Erneut versuchen';

  @override
  String get chipRandomShuffleAgain => 'Neu mischen';

  @override
  String get chipRandomCredits =>
      'Quelle: The Mod Archive — eine freie Sammlung von Tracker-Musik. Alle Rechte liegen bei den ursprünglichen Künstlern.';

  @override
  String chipRandomSourceLink(Object moduleId) {
    return 'Modul #$moduleId auf modarchive.org ansehen';
  }

  @override
  String get chipMetricFormat => 'Format';

  @override
  String get chipMetricGenre => 'Genre';

  @override
  String get chipMetricSize => 'Größe';

  @override
  String get chipMetricDuration => 'Dauer';

  @override
  String get chipAudioFile => 'Audiodatei';

  @override
  String get chipStereoWidth => 'Stereobreite';

  @override
  String get chipExportToWav => 'Nach WAV exportieren';

  @override
  String get chipExportingToWav => 'Nach WAV exportieren…';

  @override
  String get chipExportSuccess => 'WAV-Datei erfolgreich exportiert';

  @override
  String chipExportFailed(String error) {
    return 'WAV-Export fehlgeschlagen: $error';
  }

  @override
  String coreNoToolsFoundToOpen(String name) {
    return 'Keine Tools gefunden zum Öffnen von \"$name\"';
  }

  @override
  String get coreAboutTitle => 'Über';

  @override
  String coreAboutVersion(String version) {
    return 'v$version';
  }

  @override
  String get coreAboutDescription =>
      'ToolLab ist eine Sammlung von Dienstprogrammen für Ihr Gerät. Es umfasst Sensoren, Rechner, Geräteinformationen, NFC-Tag-Lesen/-Schreiben, PDF-Anzeige, Notizen und vieles mehr – alles in einer App.';

  @override
  String get coreAboutDisclaimer => 'Haftungsausschluss';

  @override
  String get coreAboutDisclaimerText =>
      'Diese App wird ohne jegliche Gewährleistung bereitgestellt. Der Entwickler haftet nicht für Schäden, Datenverluste oder Probleme, die aus der Nutzung dieser Software entstehen.';

  @override
  String get coreAboutThirdPartyLicenses => 'Drittanbieter-Lizenzen';

  @override
  String get coreMaintenanceTitle => 'Wartungseinstellungen';

  @override
  String get coreDatabaseExportedAndroid =>
      'Datenbank erfolgreich in den Downloads-Ordner exportiert.';

  @override
  String coreDatabaseExportedGeneral(String path) {
    return 'Datenbank erfolgreich nach $path exportiert.';
  }

  @override
  String coreDatabaseExportFailed(String error) {
    return 'Datenbankexport fehlgeschlagen: $error';
  }

  @override
  String get coreSettingsExportedAndroid =>
      'Einstellungen erfolgreich in den Downloads-Ordner exportiert.';

  @override
  String coreSettingsExportedGeneral(String path) {
    return 'Einstellungen erfolgreich nach $path exportiert.';
  }

  @override
  String coreSettingsExportFailed(String error) {
    return 'Einstellungsexport fehlgeschlagen: $error';
  }

  @override
  String get coreDangerZoneTitle => 'Gefahrenzone';

  @override
  String get coreDatabaseImportButton => 'Datenbank importieren (.db)';

  @override
  String get coreDatabaseImportDescription =>
      'Stellt eine zuvor exportierte Datenbank wieder her. Dabei werden alle aktuellen Tool-Daten und Einstellungen unwiderruflich überschrieben.';

  @override
  String get coreDatabaseImportConfirmTitle => 'Datenbank importieren?';

  @override
  String get coreDatabaseImportConfirmMessage =>
      'Dadurch werden alle aktuellen Daten und Einstellungen unwiderruflich durch den Inhalt des ausgewählten Backups überschrieben und die App wird neu geladen. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String coreDatabaseImportInvalid(String error) {
    return 'Ungültige oder inkompatible Datenbankdatei: $error';
  }

  @override
  String get coreDatabaseImportSuccess =>
      'Datenbank erfolgreich importiert. Deine Daten und Einstellungen wurden wiederhergestellt.';

  @override
  String coreDatabaseImportFailed(String error) {
    return 'Datenbankimport fehlgeschlagen: $error';
  }

  @override
  String coreDatabaseSize(String size) {
    return 'Aktuelle Datenbankgröße: $size';
  }

  @override
  String get coreDatabaseSizeLoading =>
      'Aktuelle Datenbankgröße: Wird geladen...';

  @override
  String get coreTempFilesTitle => 'Temporäre Dateien';

  @override
  String coreTempFilesUsage(int count, String size) {
    return '$count Datei(en), $size belegt';
  }

  @override
  String get coreTempFilesCleanUp => 'Temporäre Dateien bereinigen';

  @override
  String get coreTempFilesCleanedUp => 'Temporäre Dateien wurden bereinigt';

  @override
  String get coreStorageTitle => 'Speichernutzung';

  @override
  String get coreStorageDescription =>
      'Was die App auf diesem Gerät speichert, größte zuerst. Tippe auf einen Ordner, um den Inhalt zu sehen.';

  @override
  String get coreStorageLoading => 'Speicher wird gemessen...';

  @override
  String coreStorageTotal(String size) {
    return 'Gesamt: $size';
  }

  @override
  String coreStorageFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0';
  }

  @override
  String get coreStorageEmpty => 'Dieser Ordner ist leer.';

  @override
  String get coreStorageRefresh => 'Aktualisieren';

  @override
  String get coreStorageRootAppData => 'App-Daten';

  @override
  String get coreStorageRootExternal => 'Externe App-Daten';

  @override
  String get coreStorageRootSupport => 'App-Support';

  @override
  String get coreStorageRootCache => 'Cache';

  @override
  String get coreStorageRootTemp => 'Temporäre Dateien';

  @override
  String get coreStorageHintDocuments =>
      'Dokumente: Aufnahmen und von Tools gespeicherte Dateien';

  @override
  String get coreStorageHintAppFiles => 'App-Dateien: Datenbank und Tool-Daten';

  @override
  String get coreStorageHintCache => 'Cache: kann bereinigt werden';

  @override
  String get coreStorageHintCodeCache => 'Cache für kompilierten Code';

  @override
  String get coreStorageHintDatabases => 'Systemdatenbanken';

  @override
  String get coreStorageHintPrefs => 'Einstellungen';

  @override
  String get coreStorageHintWebView =>
      'Web-View-Daten: Logins, Cookies, Seiten-Cache';

  @override
  String get coreShortcutsTitle => 'Tool-Verknüpfungen';

  @override
  String get coreShortcutsDirectAccessSubtitle =>
      'Startbildschirm-Verknüpfung anheften oder ein separates App-Drawer-Symbol anzeigen. Eine Verknüpfung öffnet die App direkt im jeweiligen Tool.';

  @override
  String get coreShortcutsAndroidRequired =>
      'Android wird benötigt, um native Verknüpfungen anzuheften oder App-Drawer-Symbole zu verwalten. Änderungen werden lokal gespeichert, aber keine nativen Symbole verändert.';

  @override
  String get coreShortcutsSearchHint => 'Tools filtern';

  @override
  String get coreShortcutsFilterAll => 'Alle';

  @override
  String get coreShortcutsFilterHomeScreen => 'Startbildschirm';

  @override
  String get coreShortcutsFilterDrawer => 'App-Drawer';

  @override
  String get coreShortcutsNoMatches => 'Keine Tools passen zu diesem Filter';

  @override
  String get coreShortcutsPinTooltip =>
      'Startbildschirm-Verknüpfung hinzufügen';

  @override
  String get coreShortcutsPinnedTooltip => 'Verknüpfung angefordert';

  @override
  String get coreShortcutsDrawerTooltip => 'App-Drawer-Symbol anzeigen';

  @override
  String get coreShortcutsPinFailed =>
      'Dieser Launcher unterstützt keine angehefteten Verknüpfungen';

  @override
  String coreShortcutsPinRequested(String name) {
    return 'Verknüpfung für $name angefordert! Systemmeldung bestätigen.';
  }

  @override
  String coreShortcutsDrawerDisabled(String name) {
    return 'App-Drawer-Symbol für $name deaktiviert';
  }

  @override
  String coreShortcutsDrawerEnabled(String name) {
    return 'App-Drawer-Symbol für $name aktiviert (Aktualisierung in wenigen Sekunden).';
  }

  @override
  String get coreSyncTitle => 'Cloud-Synchronisierung';

  @override
  String get coreSyncAcrossDevicesTitle =>
      'Daten geräteübergreifend synchronisieren';

  @override
  String get coreSyncAcrossDevicesSubtitle =>
      'Mit der Cloud-Synchronisierung können Sie Ihre Tool-Daten sichern und nahtlos mit einem zentralen Server abgleichen.';

  @override
  String get coreSyncEnableTitle => 'Synchronisierung aktivieren';

  @override
  String get coreSyncActive => 'Synchronisierung aktiv';

  @override
  String get coreSyncDisabled => 'Synchronisierung deaktiviert';

  @override
  String get coreSyncStatsTitle => 'Server-Statistik';

  @override
  String get coreSyncStatsSubtitle => 'Was das Backend pro Tool speichert';

  @override
  String get coreSyncStatsRefresh => 'Aktualisieren';

  @override
  String get coreSyncStatsItems => 'Einträge';

  @override
  String get coreSyncStatsDeleted => 'Grabsteine';

  @override
  String get coreSyncStatsData => 'Daten';

  @override
  String get coreSyncStatsTotalSize => 'Gesamt';

  @override
  String get coreSyncStatsEmpty => 'Der Server speichert noch nichts.';

  @override
  String get coreSyncStatsUnsupported =>
      'Dieser Server liefert keine Statistik. Aktualisiere das Backend auf eine Version mit /api/sync/stats.';

  @override
  String coreSyncStatsBinary(int count) {
    return 'Binär ($count)';
  }

  @override
  String coreSyncStatsTotals(int count) {
    return '$count Tools auf dem Server';
  }

  @override
  String get coreSyncToolsTitle => 'Zu synchronisierende Tools';

  @override
  String get coreSyncToolsSubtitle =>
      'Wähle aus, welche Tools teilnehmen. Neue Tools sind aktiviert.';

  @override
  String get coreSyncToolsDisabledHint =>
      'Ein deaktiviertes Tool synchronisiert nicht mehr, behält seine Daten auf dem Server aber.';

  @override
  String get coreSyncToolDisabled =>
      'Die Synchronisierung ist für dieses Tool in den Sync-Einstellungen deaktiviert.';

  @override
  String get coreSyncBackgroundTitle => 'Hintergrund-Synchronisierung';

  @override
  String get coreSyncBackgroundSubtitle =>
      'Wie oft im Hintergrund eine vollständige Synchronisierung aller aktivierten Tools läuft, während die App geschlossen ist.';

  @override
  String get coreSyncServerCredentials => 'Server-Zugangsdaten';

  @override
  String get coreSyncServerBaseUrl => 'Server-Basis-URL';

  @override
  String get coreSyncServerUrlRequired =>
      'Server-URL ist erforderlich, wenn die Synchronisierung aktiviert ist';

  @override
  String get coreSyncUserId => 'Benutzer-ID (optional)';

  @override
  String get coreSyncUserIdHint =>
      'Benutzername oder Benutzer-ID eingeben (optional)';

  @override
  String get coreSyncStatusTitle => 'Synchronisierungsstatus';

  @override
  String get coreSyncNeverSynced => 'Noch nie synchronisiert';

  @override
  String coreSyncLastSynced(String dateTime) {
    return 'Zuletzt synchronisiert: $dateTime';
  }

  @override
  String get coreSyncSyncing => 'Synchronisierung läuft...';

  @override
  String get coreSyncNow => 'Jetzt synchronisieren';

  @override
  String coreSyncCompleted(String pulled, String pushed, String deleted) {
    return 'Synchronisierung abgeschlossen. Empfangen: $pulled, Gesendet: $pushed, Gelöscht: $deleted.';
  }

  @override
  String get coreSyncFailedNoUrl =>
      'Synchronisierung fehlgeschlagen. Server-URL ist leer.';

  @override
  String coreSyncFailed(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get coreSyncSaveConfiguration => 'Konfiguration speichern';

  @override
  String get coreSyncSettingsSaved => 'Einstellungen erfolgreich gespeichert';

  @override
  String coreSyncSettingsSaveFailed(String error) {
    return 'Einstellungen konnten nicht gespeichert werden: $error';
  }

  @override
  String get coreOverviewSearchHint => 'Tools suchen...';

  @override
  String get coreOverviewNoToolsFound => 'Keine Tools gefunden';

  @override
  String get coreSettingsDialogTitle => 'Übersichtseinstellungen';

  @override
  String get coreSettingsDialogSyncSubtitle =>
      'Tool-Daten sichern und mit der Cloud synchronisieren';

  @override
  String get coreSettingsDialogMaintenanceSubtitle =>
      'Datenbank-Backups und Einstellungen als JSON herunterladen';

  @override
  String get coreSettingsDialogShortcutsSubtitle =>
      'Verknüpfungen anheften oder App-Drawer-Symbole verwalten';

  @override
  String get coreSettingsDialogOpenWithSubtitle =>
      'Standard-Toolzuordnungen für geteilte Dateien verwalten';

  @override
  String get coreSettingsDialogAppearanceSubtitle =>
      'Design, kompakte Ansicht, Benachrichtigungen, Sortierung';

  @override
  String get coreSettingsDialogAboutSubtitle =>
      'Version, Lizenzen und App-Informationen';

  @override
  String get coreOpenWithDefaultsTitle => 'Standardmäßig öffnen mit';

  @override
  String get coreOpenWithResetTitle => 'Alle Standards zurücksetzen?';

  @override
  String get coreOpenWithResetContent =>
      'Dadurch werden alle „Immer öffnen mit“-Zuordnungen gelöscht. Beim nächsten Öffnen einer geteilten Datei erscheint wieder der Auswahldialog.';

  @override
  String get coreOpenWithNoDefaults => 'Keine Standardzuordnungen festgelegt.';

  @override
  String get coreOpenWithAssociationsLabel =>
      'Standard-Toolzuordnungen für geteilte Dateien:';

  @override
  String get coreOpenWithResetButton => 'Alle Standards zurücksetzen';

  @override
  String get coreOpenWithResetting => 'Wird zurückgesetzt...';

  @override
  String get coreOpenWithCleared => 'Standardzuordnungen wurden gelöscht';

  @override
  String get emfStartScanning => 'SCAN STARTEN';

  @override
  String get emfStopScanning => 'SCAN STOPPEN';

  @override
  String get emfAudioTick => 'AUDIO-TICK';

  @override
  String get emfScreenOn => 'DISPLAY AN';

  @override
  String get emfCableTriggerThreshold => 'KABEL-AUSLÖSESCHWELLE';

  @override
  String get emfScannerTitle => 'EMF-SCANNER';

  @override
  String get emfPro => 'PRO';

  @override
  String get emfWallCurrentSubtitle => 'STROMLEITUNGSORTUNG & FELDMESSUNG';

  @override
  String get emfSimulator => 'SIMULATOR';

  @override
  String get emfHardwareSensor => 'HARDWARE-SENSOR';

  @override
  String get emfOpenVirtualSensorToolbox =>
      'VIRTUELLES SENSOR-TOOLBOX ÖFFNEN (ENTWICKLER)';

  @override
  String get emfDeveloperSimulationLab => '🛠️ ENTWICKLER-SIMULATIONSLABOR';

  @override
  String get emfExitSim => 'SIM BEENDEN';

  @override
  String get emfSelectFieldScenarioPreset => 'FELDSZENARIO AUSWÄHLEN';

  @override
  String get emfPresetEarthNormal => 'Erdfeld Normal';

  @override
  String get emfPresetMainsWire => 'Stromleitung (AC)';

  @override
  String get emfPresetMagnetProximity => 'Magnetannäherung';

  @override
  String get emfPresetWalkDrift => 'Bewegungsdrift (Drift)';

  @override
  String get emfManualVectorAdjustments => 'MANUELLE X,Y,Z-VEKTORANPASSUNGEN';

  @override
  String get emfManualActive => 'MANUELL AKTIV';

  @override
  String get emfXOffset => 'X Versatz';

  @override
  String get emfYOffset => 'Y Versatz';

  @override
  String get emfZOffset => 'Z Versatz';

  @override
  String get emfThreeAxisVectorReadout => '3-ACHSEN-VEKTORANZEIGE';

  @override
  String get emfLiveSensors => 'LIVE-SENSOREN';

  @override
  String get emfPaused => 'PAUSIERT';

  @override
  String get fastDropPastingText => 'Text aus Zwischenablage wird eingefügt...';

  @override
  String get fastDropPastingImage =>
      'Bild aus Zwischenablage wird eingefügt...';

  @override
  String get fastDropClipboardEmpty =>
      'Kein Text- oder Bildinhalt in der Zwischenablage gefunden';

  @override
  String get fastDropUploadedSuccessfully => 'Erfolgreich hochgeladen!';

  @override
  String fastDropUploadingFiles(int count) {
    return '$count Dateien werden hochgeladen...';
  }

  @override
  String fastDropUploadingFileProgress(int current, int total, String name) {
    return '$current von $total wird hochgeladen: $name...';
  }

  @override
  String get fastDropSharedFilesUploaded =>
      'Geteilte Dateien erfolgreich hochgeladen!';

  @override
  String get fastDropDeleteTitle => 'Drop löschen';

  @override
  String fastDropDeleteMessage(String filename) {
    return 'Möchten Sie \"$filename\" wirklich löschen?';
  }

  @override
  String get fastDropDeletedSuccessfully => 'Erfolgreich gelöscht';

  @override
  String fastDropDeleteFailed(String error) {
    return 'Drop konnte nicht gelöscht werden: $error';
  }

  @override
  String fastDropDownloadingFile(String filename) {
    return '$filename wird heruntergeladen...';
  }

  @override
  String fastDropDownloadingFileToOpen(String filename) {
    return '$filename wird zum Öffnen heruntergeladen...';
  }

  @override
  String get fastDropDescriptionUpdated => 'Beschreibung aktualisiert';

  @override
  String get fastDropRetentionUpdated => 'Aufbewahrungsdauer aktualisiert';

  @override
  String get fastDropRetentionPeriod => 'Aufbewahrungsdauer';

  @override
  String get fastDropRetention1Hour => '1 Std.';

  @override
  String get fastDropRetention8Hours => '8 Std.';

  @override
  String get fastDropRetention24Hours => '24 Std.';

  @override
  String get fastDropRetention7Days => '7 Tage';

  @override
  String get fastDropRetentionIndefinite => 'Unbegrenzt';

  @override
  String get fastDropTitle => 'Fast Drop';

  @override
  String get fastDropStatusOnline => 'Online';

  @override
  String get fastDropStatusOffline => 'Offline';

  @override
  String get fastDropStatusSyncDisabled => 'Sync deaktiviert';

  @override
  String get fastDropStatusNotConfigured => 'Nicht konfiguriert';

  @override
  String get fastDropRefreshList => 'Liste aktualisieren';

  @override
  String get fastDropProgressUploading => 'Wird hochgeladen';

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
  String get fastDropProgressDownloading => 'Wird heruntergeladen';

  @override
  String get fastDropSectionTitle => 'ABGELEGTE DATEIEN';

  @override
  String get fastDropEditRetentionTitle => 'Aufbewahrungsdauer bearbeiten';

  @override
  String get fastDropEditDescriptionTitle => 'Beschreibung bearbeiten';

  @override
  String get fastDropDescriptionHint => 'Beschreibung hinzufügen...';

  @override
  String fastDropExpires(String date) {
    return 'Läuft ab: $date';
  }

  @override
  String get fastDropIndefiniteRetention => 'Unbegrenzte Aufbewahrung';

  @override
  String get fastDropClipboardBadge => 'ZWISCHENABLAGE';

  @override
  String fastDropUploaded(String date) {
    return 'Hochgeladen: $date';
  }

  @override
  String get fastDropAddDescriptionPlaceholder => 'Beschreibung hinzufügen...';

  @override
  String get fastDropPreviewTooltip => 'Vorschau';

  @override
  String get fastDropOpenShare => 'Öffnen / Teilen';

  @override
  String get fastDropDownload => 'Herunterladen';

  @override
  String get fastDropCopied => 'In die Zwischenablage kopiert';

  @override
  String get fastDropCopyFailed =>
      'Kopieren in die Zwischenablage fehlgeschlagen';

  @override
  String get fastDropConnectionStatus => 'Verbindungsstatus';

  @override
  String get fastDropRetryConnection => 'Verbindung erneut versuchen';

  @override
  String get fastDropNoDropsTitle => 'Noch keine Drops';

  @override
  String get fastDropNoDropsSubtitle =>
      'Dateien hierher ziehen oder Inhalt aus der Zwischenablage einfügen, um ihn vorübergehend zu speichern.';

  @override
  String get fastDropDownloadingForPreview =>
      'Datei für Vorschau wird heruntergeladen...';

  @override
  String fastDropPreviewFailed(String error) {
    return 'Vorschau konnte nicht geladen werden:\n$error';
  }

  @override
  String fastDropReadFileFailed(String error) {
    return 'Fehler beim Lesen der Datei: $error';
  }

  @override
  String get fastDropPreviewNotAvailable =>
      'Für diesen Dateityp ist keine Vorschau verfügbar.';

  @override
  String get fastDropOpenWithApp => 'Mit App öffnen';

  @override
  String get fastDropNotConfiguredTitle => 'Sync-Server nicht konfiguriert';

  @override
  String get fastDropNotConfiguredBody =>
      'Fast Drop benötigt eine Verbindung zum Backend-Server. Bitte konfigurieren Sie die Sync-Server-URL in den Einstellungen, um Dateien zu teilen.';

  @override
  String get fastDropConfigureServer => 'Server konfigurieren';

  @override
  String get fastDropSyncDisabledTitle => 'Cloud-Sync ist deaktiviert';

  @override
  String get fastDropSyncDisabledBody =>
      'Fast Drop erfordert, dass Cloud-Sync in den Einstellungen aktiviert ist.';

  @override
  String get fastDropEnableButton => 'Aktivieren';

  @override
  String get fastDropConfigureServerBody =>
      'Bitte zuerst die Server-URL in den Cloud-Einstellungen konfigurieren.';

  @override
  String get fastDropServerUnreachable => 'Sync-Server nicht erreichbar';

  @override
  String get fastDropAllFiles => 'Alle Dateien';

  @override
  String get fastDropSelectFilesAndroid => 'Dateien zum Hochladen auswählen';

  @override
  String get fastDropDropFilesHere => 'Dateien hier ablegen';

  @override
  String get fastDropOrClickToBrowse => 'oder tippen, um zu durchsuchen';

  @override
  String get fastDropPasteClipboard => 'Zwischenablage einfügen';

  @override
  String get fastDropOpenFile => 'Öffnen';

  @override
  String get fastDropDownloadFile => 'Speichern';

  @override
  String get fastDropModeCloud => 'Cloud';

  @override
  String get fastDropModeNearby => 'In der Nähe';

  @override
  String get fastDropP2pStartReceiving => 'Empfang starten';

  @override
  String get fastDropP2pStopReceiving => 'Empfang stoppen';

  @override
  String get fastDropP2pWaitingForSender =>
      'Warte auf ein Gerät in der Nähe, das eine Datei sendet...';

  @override
  String get fastDropP2pAbortSend => 'Senden abbrechen';

  @override
  String get fastDropP2pWaitingForReceiver =>
      'Warte auf ein Gerät in der Nähe, das den Empfang startet...';

  @override
  String get fastDropP2pPeersFoundPickOne =>
      'Gerät gefunden — zum Senden unten auswählen';

  @override
  String fastDropP2pEstimateWifi(String duration) {
    return 'WLAN: $duration';
  }

  @override
  String fastDropP2pEstimateBluetooth(String duration) {
    return 'Bluetooth: $duration';
  }

  @override
  String get fastDropP2pSendSectionTitle => 'DATEI SENDEN';

  @override
  String get fastDropP2pReceivedSectionTitle => 'EMPFANGENE DATEIEN';

  @override
  String get fastDropP2pPickFileToSend => 'Datei zum Senden auswählen';

  @override
  String get fastDropP2pScanningForPeers => 'Suche nach Geräten in der Nähe...';

  @override
  String get fastDropP2pNoPeersFound =>
      'Noch keine Geräte gefunden. Stelle sicher, dass das andere Gerät auf \"Empfang starten\" getippt hat.';

  @override
  String fastDropP2pSignalStrength(int rssi) {
    return 'Signal: $rssi dBm';
  }

  @override
  String get fastDropP2pLocalNetwork => 'Lokales Netzwerk';

  @override
  String get fastDropP2pSend => 'Senden';

  @override
  String get fastDropP2pTransferringLan => 'Übertragung über WLAN';

  @override
  String get fastDropP2pTransferringBle => 'Übertragung über Bluetooth';

  @override
  String get fastDropP2pBleFallbackWarning =>
      'Kein gemeinsames Netzwerk gefunden — Übertragung über Bluetooth, was deutlich langsamer ist. Verbinde beide Geräte mit demselben WLAN für schnellere Übertragungen.';

  @override
  String get fastDropP2pIncomingTitle => 'Eingehende Datei';

  @override
  String fastDropP2pIncomingMessage(
    String sender,
    String filename,
    String size,
  ) {
    return '$sender möchte dir \"$filename\" ($size) senden. Übertragung annehmen?';
  }

  @override
  String get fastDropP2pAccept => 'Annehmen';

  @override
  String get fastDropP2pDecline => 'Ablehnen';

  @override
  String get fastDropP2pErrorBleConnect =>
      'Bluetooth-Verbindung zum Gerät konnte nicht aufgebaut werden. Bringe die Geräte näher zusammen, stelle sicher, dass das andere Gerät noch auf einen Sender wartet, und versuche es erneut.';

  @override
  String get fastDropP2pErrorDeclined =>
      'Das andere Gerät hat die Übertragung abgelehnt.';

  @override
  String get fastDropP2pErrorStalled =>
      'Die Bluetooth-Übertragung kam nicht mehr voran und wurde abgebrochen. Halte beide Geräte nah beieinander und wach, und starte die Übertragung erneut.';

  @override
  String get fastDropP2pDismissFile => 'Verwerfen';

  @override
  String get focusAutoStopTimer => 'Auto-Stopp-Timer';

  @override
  String get focusStartPlaybackToEnableTimer =>
      'Wiedergabe starten, um Timer zu aktivieren';

  @override
  String focusCustomMinutes(int minutes) {
    return 'Benutzerdefiniert: $minutes Min.';
  }

  @override
  String get focusSetTimer => 'Festlegen';

  @override
  String get focusCancelTimer => 'Timer abbrechen';

  @override
  String get focusBreathingGuide => 'Atemführung';

  @override
  String get focusStartBreathing => 'Atmung starten';

  @override
  String get focusStopBreathing => 'Atmung stoppen';

  @override
  String get focusSoundLibrary => 'Klangbibliothek';

  @override
  String get focusPlayback => 'Wiedergabe';

  @override
  String get focusStart => 'Start';

  @override
  String get focusStop => 'Stopp';

  @override
  String get focusNotificationTitle => 'Fokus-Geräusch aktiv';

  @override
  String get focusNotificationText =>
      'ToolLab hält die Hintergrundgeräusche aktiv';

  @override
  String get focusNoTimerSet => 'Kein Timer gesetzt';

  @override
  String get focusStopping => 'Wird gestoppt …';

  @override
  String focusWillStopIn(String time) {
    return 'Stoppt in $time';
  }

  @override
  String focusPlayingSound(String name) {
    return '$name wird abgespielt';
  }

  @override
  String focusPausedSound(String name) {
    return '$name pausiert';
  }

  @override
  String focusSelectedSound(String name) {
    return '$name ausgewählt';
  }

  @override
  String get img2pdfNoImageInClipboard =>
      'Kein Bild in der Zwischenablage gefunden';

  @override
  String img2pdfFailedReadClipboard(String error) {
    return 'Fehler beim Lesen der Zwischenablage: $error';
  }

  @override
  String get img2pdfSettingsTooltip => 'PDF-Einstellungen';

  @override
  String get img2pdfImagesLabel => 'Bilder';

  @override
  String get img2pdfDropTitle => 'Bilder hier ablegen';

  @override
  String get img2pdfDropSubtitle => 'Unterstützt PNG, JPEG, WebP, BMP, GIF';

  @override
  String get img2pdfBrowseFiles => 'Dateien durchsuchen';

  @override
  String get img2pdfPasteFromClipboard => 'Aus Zwischenablage einfügen';

  @override
  String get img2pdfPickFromGallery => 'Aus Galerie auswählen';

  @override
  String get img2pdfNoImagesYet => 'Noch keine Bilder hinzugefügt';

  @override
  String get img2pdfNoImagesHint =>
      'Bilder hier ablegen oder „Weitere hinzufügen“ wählen';

  @override
  String img2pdfPageNumber(int page) {
    return 'Seite $page';
  }

  @override
  String get img2pdfPdfSettings => 'PDF-Einstellungen';

  @override
  String get img2pdfPageSize => 'Seitengröße';

  @override
  String get img2pdfFitToImage => 'An Bild anpassen';

  @override
  String get img2pdfOrientation => 'Ausrichtung';

  @override
  String get img2pdfLandscape => 'Querformat';

  @override
  String get img2pdfJpegQuality => 'JPEG-Qualität';

  @override
  String get img2pdfImageCountSingle => '1 Bild';

  @override
  String img2pdfImageCountPlural(int count) {
    return '$count Bilder';
  }

  @override
  String get img2pdfAddMore => 'Weitere hinzufügen';

  @override
  String get img2pdfCreatePdf => 'PDF erstellen';

  @override
  String get img2pdfPreparing => 'Wird vorbereitet…';

  @override
  String img2pdfProcessingImage(int done, int total) {
    return 'Bild $done von $total wird verarbeitet…';
  }

  @override
  String get img2pdfSavingPdf => 'PDF wird gespeichert…';

  @override
  String img2pdfSavedTo(String path) {
    return 'PDF gespeichert unter $path';
  }

  @override
  String img2pdfSaveFailed(String error) {
    return 'PDF konnte nicht gespeichert werden: $error';
  }

  @override
  String img2pdfCreateFailed(String error) {
    return 'PDF konnte nicht erstellt werden: $error';
  }

  @override
  String get imgViewDiscardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get imgViewDiscardChangesMessage =>
      'Dieses Bild hat ungespeicherte Änderungen. Beim Verlassen werden sie verworfen.';

  @override
  String get imgViewDiscard => 'Verwerfen';

  @override
  String get imgViewKeepEditing => 'Weiter bearbeiten';

  @override
  String get imgViewImageCopied => 'Bild in Zwischenablage kopiert';

  @override
  String get imgViewHideSettings => 'Einstellungen ausblenden';

  @override
  String get imgViewShowSettings => 'Einstellungen einblenden';

  @override
  String get imgViewEditImageTooltip => 'Bild bearbeiten';

  @override
  String get imgViewCloseImage => 'Bild schließen';

  @override
  String get imgViewEditImageDrawerTitle => 'Bild bearbeiten';

  @override
  String get imgViewUndo => 'Rückgängig';

  @override
  String get imgViewRedo => 'Wiederholen';

  @override
  String get imgViewCopyToClipboard => 'In Zwischenablage kopieren';

  @override
  String get imgViewDropZoneTitle => 'Bild hier ablegen';

  @override
  String get imgViewDropZoneSubtitle =>
      'Unterstützt PNG, JPEG, WebP, BMP, GIF, TIFF, ICO';

  @override
  String get imgViewTypeLabel => 'Bilder';

  @override
  String get imgViewBrowseFiles => 'Dateien durchsuchen';

  @override
  String get imgViewPasteFromClipboard => 'Aus Zwischenablage einfügen';

  @override
  String get imgViewUnsupportedTitle => 'Format kann nicht angezeigt werden';

  @override
  String imgViewUnsupportedMessage(String name) {
    return '„$name“ verwendet ein Bildformat, das der Betrachter nicht dekodieren kann. Öffne es stattdessen mit einer System-App.';
  }

  @override
  String get imgViewOpenExternally => 'Mit System-App öffnen';

  @override
  String get imgViewChooseAnother => 'Anderes Bild wählen';

  @override
  String get imgViewOriginalFileDetails => 'Originaldatei-Details';

  @override
  String get imgViewMoreInformation => 'Weitere Informationen';

  @override
  String get imgViewTransform => 'Transformieren';

  @override
  String get imgViewCroppingActive =>
      'Zuschneiden aktiv. Steuerung auf dem Bild anpassen.';

  @override
  String get imgViewRedactingActive =>
      'Schwärzen aktiv. Steuerung auf dem Bild anpassen.';

  @override
  String get imgViewRotateLeft => '90° nach links drehen';

  @override
  String get imgViewRotateRight => '90° nach rechts drehen';

  @override
  String get imgViewFlipHorizontal => 'Horizontal spiegeln';

  @override
  String get imgViewFlipVertical => 'Vertikal spiegeln';

  @override
  String get imgViewCrop => 'Zuschneiden';

  @override
  String get imgViewRedact => 'Schwärzen';

  @override
  String get imgViewResizeImage => 'Bild skalieren';

  @override
  String get imgViewWidthLabel => 'Breite (px)';

  @override
  String get imgViewAspectRatioLocked => 'Seitenverhältnis gesperrt';

  @override
  String get imgViewAspectRatioUnlocked => 'Seitenverhältnis entsperrt';

  @override
  String get imgViewHeightLabel => 'Höhe (px)';

  @override
  String get imgViewPreviewResize => 'Vorschau anzeigen';

  @override
  String get imgViewOutputFormat => 'Ausgabeformat';

  @override
  String get imgViewPreserveExif => 'EXIF-Metadaten beibehalten';

  @override
  String get imgViewPreserveExifSubtitle =>
      'GPS, Kamera-Tags und Datum beibehalten (nur JPEG)';

  @override
  String imgViewCompressionQuality(int quality) {
    return 'Kompressionsqualität: $quality%';
  }

  @override
  String get imgViewSaveImage => 'Bild speichern';

  @override
  String get imgViewShareImage => 'Bild teilen';

  @override
  String get imgViewDimensions => 'Abmessungen';

  @override
  String get imgViewFileSize => 'Dateigröße';

  @override
  String get imgViewRedactStyleHeader => 'Schwärzungsstil und Form';

  @override
  String get imgViewShapeLabel => 'Form: ';

  @override
  String get imgViewShapeRectangle => 'Rechteck';

  @override
  String get imgViewShapeFreehand => 'Freihand';

  @override
  String get imgViewRedraw => 'Neu zeichnen';

  @override
  String get imgViewStyleSolid => 'Einfarbig';

  @override
  String get imgViewStylePixelate => 'Verpixeln';

  @override
  String get imgViewStyleBlur => 'Weichzeichnen';

  @override
  String get imgViewColorLabel => 'Farbe: ';

  @override
  String imgViewBlockSize(int size) {
    return 'Blockgröße: $size px';
  }

  @override
  String imgViewBlurRadius(int radius) {
    return 'Unschärferadius: $radius px';
  }

  @override
  String get imgViewRedactHint =>
      'Pfad über den zu schwärzenden Bereich zeichnen';

  @override
  String get imgViewApplyRedaction => 'Schwärzung anwenden';

  @override
  String get imgViewCropPresetsHeader => 'Zuschnitt-Vorlagen';

  @override
  String get imgViewCropPresetFree => 'Frei';

  @override
  String get imgViewCropPreset1x1 => '1:1 Quadrat';

  @override
  String get imgViewCropPreset16x9 => '16:9 Breitbild';

  @override
  String get imgViewCropPreset4x3 => '4:3 Standard';

  @override
  String get imgViewCropPreset3x2 => '3:2 Foto';

  @override
  String get imgViewApplyCrop => 'Zuschnitt anwenden';

  @override
  String get imgViewZoomOut => 'Herauszoomen';

  @override
  String get imgViewZoomIn => 'Hineinzoomen';

  @override
  String get imgViewPreviousImage => 'Vorheriges Bild';

  @override
  String get imgViewNextImage => 'Nächstes Bild';

  @override
  String get imgViewGpsTitle => 'GPS-Standortinformationen';

  @override
  String get imgViewGpsLatitude => 'Breitengrad';

  @override
  String get imgViewGpsLongitude => 'Längengrad';

  @override
  String get imgViewGpsCoordinatesDms => 'Koordinaten (DMS)';

  @override
  String get imgViewOpenInMaps => 'In Karte öffnen';

  @override
  String get imgViewBrowseGallery => 'Galerie durchsuchen';

  @override
  String get imgViewTakePhoto => 'Foto aufnehmen';

  @override
  String get imgViewExifThumbnailTitle => 'Eingebettetes EXIF-Vorschaubild';

  @override
  String get imgViewMetadataDialogTitle => 'Metadaten & EXIF-Informationen';

  @override
  String get imgViewNoExifData =>
      'Keine EXIF-Metadaten in diesem Bild gefunden.';

  @override
  String get imgViewSegmentSubject => 'Motiv ausschneiden';

  @override
  String get imgViewSegmentSubjectTooltip =>
      'Isoliert das Motiv mithilfe von ML vom Hintergrund';

  @override
  String get imgViewSegmentSubjectUnsupported =>
      'Motiv-Segmentierung wird nur auf Android unterstützt';

  @override
  String imgViewSegmentSubjectFailed(String error) {
    return 'Fehler beim Ausschneiden des Motivs: $error';
  }

  @override
  String get imgViewSegmentSubjectDownloading =>
      'Google Play Services lädt das benötigte Machine-Learning-Modell herunter. Bitte warte eine Minute und versuche es erneut.';

  @override
  String get imgViewExtractText => 'Text extrahieren';

  @override
  String get imgViewExtractTextTooltip =>
      'Text mithilfe von ML aus dem Bild extrahieren';

  @override
  String get imgViewExtractTextTitle => 'Extrahierter Text';

  @override
  String get imgViewExtractTextNoText => 'Kein Text im Bild erkannt.';

  @override
  String imgViewExtractTextFailed(String error) {
    return 'Fehler beim Extrahieren des Textes: $error';
  }

  @override
  String get imgViewTextCopied => 'Text in die Zwischenablage kopiert';

  @override
  String get levelSensorsUnavailable =>
      'Sensoren auf diesem Gerät nicht verfügbar.';

  @override
  String get levelCalibratedToZero => 'Oberfläche auf null kalibriert.';

  @override
  String get levelCalibrationReset => 'Kalibrierung zurückgesetzt.';

  @override
  String get levelMode2Axis => '2-Achsen';

  @override
  String get levelModeBeam => 'Strahl';

  @override
  String get levelRuler => 'Lineal';

  @override
  String get levelCalibrateRuler => 'Lineal kalibrieren';

  @override
  String get levelRotationLocked => 'Gesperrt';

  @override
  String get levelLockRotation => 'Rot. sperren';

  @override
  String get levelWakeLock => 'Display aktiv';

  @override
  String get levelTolerance => 'TOLERANZ';

  @override
  String get levelSetZero => 'Null setzen';

  @override
  String get levelRulerCalibration => 'Lineal kalibrieren';

  @override
  String get levelRulerCalibrationHint =>
      'Halte ein physisches Lineal an den Bildschirmrand. Passe die Skala an, bis die Markierungen genau übereinstimmen.';

  @override
  String get levelPitch => 'Neigung';

  @override
  String get levelRoll => 'Rolle';

  @override
  String get miscCalculatorCopied => 'Kopiert';

  @override
  String get miscCalculatorSciLabel => 'SCI';

  @override
  String get miscCalculatorHistLabel => 'HIST';

  @override
  String get miscCalculatorCopyResultTooltip => 'Ergebnis kopieren';

  @override
  String get miscCalculatorPasteTooltip => 'Aus Zwischenablage einfügen';

  @override
  String get miscCalculatorPasteInvalid =>
      'Zwischenablage enthält keine nutzbare Zahl';

  @override
  String get miscCalculatorBackspaceTooltip => 'Rücktaste';

  @override
  String get miscCalculatorHistoryTitle => 'Verlauf';

  @override
  String get miscCalculatorNoHistory => 'Noch keine Berechnungen';

  @override
  String get miscBatteryPowerStatus => 'Energiestatus';

  @override
  String get miscBatteryFullyCharged => 'Vollständig geladen';

  @override
  String get miscBatteryCharging => 'Wird geladen';

  @override
  String get miscBatteryDischarging => 'Entlädt sich';

  @override
  String get miscBatterySaverActive => 'Energiesparen aktiv';

  @override
  String get miscBatteryChargingSlow => 'Langsames Laden';

  @override
  String get miscBatteryChargingNormal => 'Laden';

  @override
  String get miscBatteryChargingFast => 'Schnellladen';

  @override
  String get miscBatteryVoltage => 'Spannung';

  @override
  String get miscBatteryCurrent => 'Stromstärke';

  @override
  String get miscBatteryPower => 'Leistung';

  @override
  String get miscDeviceInfoSystemOs => 'System & Betriebssystem';

  @override
  String get miscDeviceInfoHardwareSpecs => 'Hardware-Details';

  @override
  String get miscDeviceInfoDisplayDetails => 'Anzeige-Details';

  @override
  String get miscDeviceInfoWindowsDisplayResolution =>
      'Aktuelle Anzeigeauflösung';

  @override
  String get miscDeviceInfoAppViewSize => 'App-Ansichtsgröße';

  @override
  String get miscDeviceInfoAppViewPixels => 'App-Ansichtspixel';

  @override
  String get miscDeviceInfoDisplayScale => 'Anzeigeskalierung';

  @override
  String get miscDeviceInfoOrientation => 'Ausrichtung';

  @override
  String get miscDeviceInfoRefreshRate => 'Bildwiederholrate';

  @override
  String get miscDeviceInfoCpuModel => 'CPU-Modell';

  @override
  String get miscDeviceInfoCpuArchitecture => 'CPU-Architektur';

  @override
  String get miscDeviceInfoGpuModel => 'GPU-Modell';

  @override
  String get miscDeviceInfoGpuVram => 'GPU-VRAM';

  @override
  String get miscDeviceInfoSystemUptime => 'Systemlaufzeit';

  @override
  String get miscDeviceInfoWindowsUptime =>
      'Laufzeit seit letztem vollständigen Neustart';

  @override
  String miscDeviceInfoUptimeDays(int days, int hours) {
    return '$days T. $hours Std.';
  }

  @override
  String miscDeviceInfoUptimeHours(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String miscDeviceInfoStorageVolume(Object name) {
    return 'Speicher: $name';
  }

  @override
  String get miscDeviceInfoFree => 'frei';

  @override
  String get miscDeviceInfoWifiSsid => 'WLAN-SSID';

  @override
  String get miscDeviceInfoWifiSignal => 'Signal';

  @override
  String get miscDeviceInfoWifiLinkSpeed => 'Verbindungsrate';

  @override
  String get miscDeviceInfoWifiFrequency => 'Frequenz';

  @override
  String get miscDeviceInfoGeneralSettings => 'Allgemeine Einstellungen';

  @override
  String get miscDeviceInfoStorage => 'Speicher & Arbeitsspeicher';

  @override
  String get miscDeviceInfoNetwork => 'Netzwerkverbindung';

  @override
  String get miscDeviceInfoSensors => 'Verfügbare Sensoren';

  @override
  String get miscDeviceInfoAppInfo => 'Anwendungsinformationen';

  @override
  String miscMarkdownFailedToLoad(String error) {
    return 'Datei konnte nicht geladen werden: $error';
  }

  @override
  String miscMarkdownFailedToRead(String error) {
    return 'Datei konnte nicht gelesen werden: $error';
  }

  @override
  String get miscMarkdownOpenTitle => 'Markdown-Datei öffnen';

  @override
  String get miscMarkdownDropSubtitle =>
      'Lege eine .md- oder .txt-Datei hier ab';

  @override
  String get miscMarkdownTypeLabel => 'Markdown';

  @override
  String get miscMarkdownReloaded => 'Neu geladen';

  @override
  String get miscMarkdownReloadNoChange => 'Datei unverändert';

  @override
  String get miscMarkdownReloadMissing => 'Datei existiert nicht mehr';

  @override
  String get widgetMermaidOpen => 'Diagramm öffnen';

  @override
  String get widgetMermaidTitle => 'Diagramm';

  @override
  String widgetMermaidOpenFailed(String error) {
    return 'Diagramm konnte nicht geöffnet werden: $error';
  }

  @override
  String miscMarkdownLinkUnreachable(String link) {
    return 'Verlinkte Datei nicht erreichbar: $link';
  }

  @override
  String get nfcEditorFormTitle => 'NDEF-Datensatz erstellen';

  @override
  String get nfcTemplatePreset => 'Vorlage';

  @override
  String get nfcTemplateCustomRecord => 'Benutzerdefiniert';

  @override
  String get nfcTemplateUrlHomepage => 'URL: Homepage-Link';

  @override
  String get nfcTemplateTextNote => 'Text: Einfache Notiz';

  @override
  String get nfcTemplateMimeJson => 'MIME: JSON-Konfiguration';

  @override
  String get nfcTemplateMimeVcard => 'MIME: vCard-Kontakt';

  @override
  String get nfcRecordType => 'Datensatztyp (NDEF-Format)';

  @override
  String get nfcRecordTypeUri => 'Bekannte URI (URL)';

  @override
  String get nfcRecordTypeText => 'Bekannter Text';

  @override
  String get nfcRecordTypeMime => 'MIME-Medieninhalt';

  @override
  String get nfcUriTargetLink => 'URI-Ziellink';

  @override
  String get nfcUriHelperText =>
      'Erkennt gängige Präfixe automatisch (https://, http://, mailto:, file://), um Tag-Speicher zu sparen.';

  @override
  String get nfcUriRequired => 'URI-Ziellink ist erforderlich';

  @override
  String get nfcTextContent => 'Textinhalt';

  @override
  String get nfcTextContentHint => 'Notizinhalt eingeben...';

  @override
  String get nfcTextContentRequired => 'Textinhalt ist erforderlich';

  @override
  String get nfcLanguageCode => 'Sprachcode';

  @override
  String get nfcLanguageCodeHelper =>
      'Standardmäßiger BCP-47-Sprachbezeichner (z. B. en, fr, de, es).';

  @override
  String get nfcLanguageCodeRequired => 'Sprachcode ist erforderlich';

  @override
  String get nfcMimeType => 'MIME-Typ';

  @override
  String get nfcMimeTypeHelper =>
      'Offizieller Medientyp (z. B. application/json, text/vcard, image/png).';

  @override
  String get nfcMimeTypeRequired =>
      'Ein gültiger MIME-Typ (z. B. typ/subtyp) ist erforderlich';

  @override
  String get nfcMimePayloadData => 'MIME-Nutzlastdaten';

  @override
  String get nfcMimePayloadHint =>
      'JSON, vCard oder benutzerdefinierte Rohdaten eingeben...';

  @override
  String get nfcPayloadRequired => 'Nutzlastdaten sind erforderlich';

  @override
  String get nfcGetHex => 'Hex erzeugen';

  @override
  String get nfcWriteTag => 'Tag schreiben';

  @override
  String get nfcWriteTagHint =>
      '\"Tag schreiben\" ist nur beim Scannen eines beschreibbaren Tags aktiv.';

  @override
  String get nfcHexInspectorTitle => 'NDEF-Hex-Inspektor';

  @override
  String get nfcHexInspectorSubtitle =>
      'Rohe NDEF-Hex-Codes validieren, parsen oder erzeugen.';

  @override
  String get nfcPasteHexData => 'NDEF-Hex-Daten einfügen';

  @override
  String get nfcClearInput => 'Eingabe löschen';

  @override
  String get nfcPasteHexToParsePrompt =>
      'Bitte NDEF-Hex-Daten zum Parsen einfügen.';

  @override
  String get nfcParseHex => 'Hex parsen';

  @override
  String get nfcGeneratedHex => 'Erzeugter NDEF-Hex';

  @override
  String get nfcCopyGeneratedHex => 'Erzeugten Hex kopieren';

  @override
  String get nfcHexCopied =>
      'Erzeugter NDEF-Hex in die Zwischenablage kopiert.';

  @override
  String get nfcNoRecordsFound => 'Keine Datensätze gefunden';

  @override
  String get nfcNoRecordsSubtitle =>
      'NDEF-Nutzlast ist leer oder wurde noch nicht gescannt.';

  @override
  String nfcNdefRecords(int count) {
    return 'NDEF-Datensätze ($count)';
  }

  @override
  String get nfcRecordIndex => 'Datensatz-Index:';

  @override
  String get nfcLoadIntoEditor => 'In Editor laden';

  @override
  String get nfcRecordLoaded => 'Datensatz in das Editor-Formular geladen.';

  @override
  String get nfcCopyPayloadHex => 'Nutzlast-Hex kopieren';

  @override
  String get nfcPayloadHexCopied =>
      'Nutzlast-Hex in die Zwischenablage kopiert.';

  @override
  String get nfcRawPayloadHex => 'Rohe Nutzlast (Hex):';

  @override
  String nfcSubtitleText(String lang, String encoding) {
    return 'Bekannter Text [$lang | $encoding]';
  }

  @override
  String get nfcSubtitleUri => 'Bekannte URI';

  @override
  String get nfcSubtitleCustom => 'Benutzerdefiniert / Kein NDEF';

  @override
  String get nfcStop => 'Stopp';

  @override
  String get nfcScan => 'Scannen';

  @override
  String get nfcNoHardware => 'Keine Hardware';

  @override
  String get nfcScannerTitle => 'NFC-Scanner';

  @override
  String get nfcScanningPrompt => 'NFC-Tag zum Scannen annähern';

  @override
  String get nfcScannerInactive => 'Scanner ist inaktiv';

  @override
  String get nfcCardBrand => 'Kartenmarke';

  @override
  String get nfcCardNumber => 'Kartennummer';

  @override
  String get nfcCardholderName => 'Karteninhaber';

  @override
  String get nfcExpirationDate => 'Ablaufdatum';

  @override
  String get nfcApplicationAid => 'Anwendungs-AID';

  @override
  String get nfcUidSerial => 'UID / Seriennummer';

  @override
  String get nfcTechnologies => 'Technologien';

  @override
  String get nfcCapacity => 'Kapazität';

  @override
  String get nfcWritable => 'Beschreibbar';

  @override
  String get nfcCardholderLabel => 'KARTENINHABER';

  @override
  String get nfcExpiresLabel => 'GÜLTIG BIS';

  @override
  String get nfcPaymentCard => 'Zahlungskarte';

  @override
  String nfcSessionError(String message) {
    return 'NFC-Scan-Sitzungsfehler: $message';
  }

  @override
  String nfcTagDetected(String label) {
    return 'Tag erkannt — $label';
  }

  @override
  String nfcScanFailed(String error) {
    return 'Scan fehlgeschlagen: $error';
  }

  @override
  String get nfcNoActiveTag =>
      'Kein aktives Tag. Bitte zuerst ein Tag scannen.';

  @override
  String get nfcTagNotWritable =>
      'Tag ist nicht beschreibbar oder NDEF wird nicht unterstützt.';

  @override
  String get nfcWritingToTag => 'Schreibe auf NFC-Tag...';

  @override
  String get nfcWriteSuccess => 'NDEF-Datensatz erfolgreich geschrieben!';

  @override
  String nfcWriteFailed(String error) {
    return 'Schreiben fehlgeschlagen: $error';
  }

  @override
  String get nfcHexGenerated => 'NDEF-Hex erzeugt! Unten kopieren.';

  @override
  String nfcHexGenerateError(String error) {
    return 'Fehler beim Erzeugen des Hex: $error';
  }

  @override
  String get nfcHexParsed => 'NDEF-Hex erfolgreich geparst!';

  @override
  String nfcHexParseFailed(String error) {
    return 'Hex parsen fehlgeschlagen: $error';
  }

  @override
  String get nfcNoHardwareInfo =>
      'NFC-Hardware-Scanning wird nur auf Mobilgeräten unterstützt. Sie können dennoch NDEF-Hexadezimalkonfigurationen lokal einfügen, parsen, bearbeiten und erzeugen.';

  @override
  String get nfcHexEmulator => 'Hex-Emulator';

  @override
  String nfcRecordsParsed(int count) {
    return '$count Datensätze geparst';
  }

  @override
  String notesFailedToLoadSharedFile(String error) {
    return 'Gemeinsame Datei konnte nicht geladen werden: $error';
  }

  @override
  String get notesSaveKeepEditing => 'Speichern und weiter bearbeiten';

  @override
  String get notesNoteSaved => 'Notiz gespeichert';

  @override
  String notesFailedToSaveNote(String error) {
    return 'Notiz konnte nicht gespeichert werden: $error';
  }

  @override
  String get notesDeleteNoteTitle => 'Notiz löschen';

  @override
  String get notesDeleteNoteMessage => 'Diese Notiz wirklich löschen?';

  @override
  String get notesNoteDeleted => 'Notiz gelöscht';

  @override
  String notesFailedToDeleteNote(String error) {
    return 'Notiz konnte nicht gelöscht werden: $error';
  }

  @override
  String notesImportedNoteFrom(String name) {
    return 'Notiz importiert aus \"$name\"';
  }

  @override
  String notesFailedToImportDroppedFile(String error) {
    return 'Abgelegte Datei konnte nicht importiert werden: $error';
  }

  @override
  String get notesViewNoteTitle => 'Notiz anzeigen';

  @override
  String notesFailedToReadFile(String error) {
    return 'Datei konnte nicht gelesen werden: $error';
  }

  @override
  String get notesBackupImportedSuccessfully =>
      'Sicherung erfolgreich importiert';

  @override
  String notesImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String notesFailedToExportNotes(String error) {
    return 'Notizen konnten nicht exportiert werden: $error';
  }

  @override
  String get notesSyncConfigureServerUrl =>
      'Bitte zuerst die Server-URL in den Cloud-Einstellungen konfigurieren';

  @override
  String notesSyncFinished(int pulled, int pushed, int deleted) {
    return 'Synchronisierung abgeschlossen. Empfangen: $pulled, Gesendet: $pushed, Gelöscht: $deleted.';
  }

  @override
  String get notesSyncFailedEmpty =>
      'Synchronisierung fehlgeschlagen: URL oder Benutzer-ID fehlt';

  @override
  String notesSyncFailed(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get notesSearchHint => 'Notizen suchen...';

  @override
  String get notesEmptyTitle => 'Keine Notizen gefunden';

  @override
  String get notesEmptyDescription =>
      'Erstelle eine neue Notiz oder ziehe eine Markdown-Datei (.md) zum Import hierher.';

  @override
  String notesArchiveEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '1 Notiz',
    );
    return '$_temp0';
  }

  @override
  String get notesThreadTitle => 'Verlauf';

  @override
  String notesThreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '1 Notiz',
    );
    return '$_temp0';
  }

  @override
  String get notesFollowUpsTitle => 'Folgenotizen';

  @override
  String notesFollowUpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Folgenotizen',
      one: '1 Folgenotiz',
    );
    return '$_temp0';
  }

  @override
  String get notesNoFollowUps => 'Noch keine Folgenotizen';

  @override
  String get notesAddFollowUp => 'Folgenotiz hinzufügen';

  @override
  String notesFollowUpOf(String title) {
    return 'Folgenotiz zu \"$title\"';
  }

  @override
  String get notesAttachToNote => 'An Notiz anhängen...';

  @override
  String get notesAttachPickerTitle => 'Übergeordnete Notiz wählen';

  @override
  String get notesAttachSearchHint => 'Notizen durchsuchen...';

  @override
  String get notesAttachFailed =>
      'Nicht möglich: Diese Notiz gehört zum selben Verlauf';

  @override
  String get notesDetachFromParent => 'Vom Verlauf lösen';

  @override
  String get notesDetached => 'Notiz gelöst';

  @override
  String get notesAttached => 'Notiz angehängt';

  @override
  String get notesOrphanHint => 'Übergeordnete Notiz nicht verfügbar';

  @override
  String notesDeleteWithFollowUpsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese Notiz hat $count Folgenotizen. Ebenfalls löschen?',
      one: 'Diese Notiz hat 1 Folgenotiz. Ebenfalls löschen?',
    );
    return '$_temp0';
  }

  @override
  String get notesDeleteWithFollowUps => 'Alle löschen';

  @override
  String get notesDeleteKeepFollowUps => 'Folgenotizen behalten';

  @override
  String get notesThreadSortTooltip => 'Reihenfolge der Folgenotizen';

  @override
  String get notesThreadSortCreated => 'Älteste zuerst (erstellt)';

  @override
  String get notesThreadSortUpdated => 'Zuletzt geändert zuerst';

  @override
  String get notesExportThreadPdf => 'Verlauf als PDF exportieren';

  @override
  String get notesSyncWithCloud => 'Mit Cloud synchronisieren';

  @override
  String get notesImportMarkdownFile => 'Markdown-Datei importieren';

  @override
  String get notesImportJsonBackup => 'JSON-Sicherung importieren';

  @override
  String get notesExportJsonBackup => 'JSON-Sicherung exportieren';

  @override
  String get notesEditorHint =>
      'Notizen hier schreiben... (Markdown wird unterstützt)';

  @override
  String get notesEditorNoPreview => 'Noch keine Vorschau verfügbar';

  @override
  String get notesUnsavedChangesTitle => 'Nicht gespeicherte Änderungen';

  @override
  String get notesUnsavedChangesMessage =>
      'Du hast nicht gespeicherte Änderungen. Wirklich verwerfen?';

  @override
  String get notesKeepEditing => 'Weiter bearbeiten';

  @override
  String get notesDiscard => 'Verwerfen';

  @override
  String get notesExportPdf => 'Als PDF exportieren';

  @override
  String get notesCreateNoteTitle => 'Notiz erstellen';

  @override
  String get notesEditNoteTitle => 'Notiz bearbeiten';

  @override
  String get notesEditorToolbarTitle => 'Formatierungswerkzeuge';

  @override
  String get notesEditorTagsTitle => 'Tags';

  @override
  String get notesTabWrite => 'Schreiben';

  @override
  String get notesTabPreview => 'Vorschau';

  @override
  String get notesToggleSourceMode => 'Markdown-Quelltext anzeigen';

  @override
  String get notesToggleLiveMode => 'Formatierte Vorschau anzeigen';

  @override
  String get notesModeLiveTooltip => 'Live-Editor (mit Markdown-Syntax)';

  @override
  String get notesModeSourceTooltip => 'Markdown-Quelltext (Rohdaten)';

  @override
  String get notesModePreviewTooltip => 'Vorschau (ohne Markdown-Syntax)';

  @override
  String get notesToolbarImage => 'Bild einfügen';

  @override
  String get notesImageSourceTitle => 'Bild einfügen';

  @override
  String get notesImageSourceGallery => 'Aus Galerie auswählen';

  @override
  String get notesImageSourceCamera => 'Foto aufnehmen';

  @override
  String get notesImageSourceClipboard => 'Aus Zwischenablage einfügen';

  @override
  String get notesImageSourceClipboardEmpty =>
      'Kein Bild in der Zwischenablage';

  @override
  String get notesImageProcessing => 'Bild wird verarbeitet...';

  @override
  String get notesToolbarBold => 'Fett';

  @override
  String get notesToolbarItalic => 'Kursiv';

  @override
  String get notesToolbarStrikethrough => 'Durchgestrichen';

  @override
  String get notesToolbarH1 => 'H1';

  @override
  String get notesToolbarH2 => 'H2';

  @override
  String get notesToolbarH3 => 'H3';

  @override
  String get notesToolbarList => 'Liste';

  @override
  String get notesToolbarTodo => 'Aufgabe';

  @override
  String get notesToolbarLink => 'Link';

  @override
  String get notesToolbarCode => 'Code';

  @override
  String get notesToolbarCodeBlock => 'Codeblock';

  @override
  String get notesUntitledNote => 'Unbenannte Notiz';

  @override
  String get notesExportMd => 'Als MD exportieren';

  @override
  String notesUpdatedAt(String date) {
    return 'Aktualisiert: $date';
  }

  @override
  String get notesDropZoneUnsupportedFile =>
      'Nur Markdown- (.md) oder Textdateien (.txt) werden unterstützt';

  @override
  String get notesDropZoneTitle => 'Markdown-Datei hier ablegen';

  @override
  String get notesAddTagHint => 'Tag hinzufügen...';

  @override
  String get pdfEditDownload => 'Herunterladen';

  @override
  String get pdfEditOpenInViewer => 'Im Viewer öffnen';

  @override
  String pdfEditSignTitle(String fileName) {
    return 'Signieren: $fileName';
  }

  @override
  String pdfEditSignOpenError(String error) {
    return 'PDF konnte nicht geöffnet werden: $error';
  }

  @override
  String pdfEditSignFailed(String error) {
    return 'Signieren fehlgeschlagen: $error';
  }

  @override
  String get pdfEditSignPrevPage => 'Vorherige Seite';

  @override
  String get pdfEditSignNextPage => 'Nächste Seite';

  @override
  String pdfEditSignPageOf(int current, int total) {
    return 'Seite $current von $total';
  }

  @override
  String get pdfEditSignDragHint =>
      'Ziehen zum Positionieren · Größe/Drehung an den Griffen ändern';

  @override
  String get pdfEditSignTapHint => 'Signatur oben antippen';

  @override
  String get pdfEditSignStamping => 'Signatur wird eingefügt…';

  @override
  String get pdfEditSignDoneTitle => 'Signatur eingefügt';

  @override
  String pdfEditSignDoneSize(String size) {
    return 'Größe des signierten PDF: $size';
  }

  @override
  String pdfEditFlattenTitle(String fileName) {
    return 'Reduzieren: $fileName';
  }

  @override
  String get pdfEditFlattenHeadline => 'PDF auf Bilder reduzieren';

  @override
  String get pdfEditFlattenDescription =>
      'Jede Seite wird als Bild gerendert und in ein neues PDF eingebettet. Der Inhalt kann dadurch nicht mehr ausgewählt oder extrahiert werden.';

  @override
  String pdfEditFlattenDpi(int dpi) {
    return 'Auflösung (DPI): $dpi';
  }

  @override
  String get pdfEditFlattenDpiHint =>
      'Höherer DPI-Wert = größere Datei, aber bessere Qualität';

  @override
  String pdfEditFlattenJpegQuality(int quality) {
    return 'JPEG-Qualität: $quality %';
  }

  @override
  String get pdfEditFlattenJpegQualityHint => 'Höhere Qualität = größere Datei';

  @override
  String get pdfEditFlattenStart => 'Reduzieren starten';

  @override
  String pdfEditFlattenProgress(int done, int total) {
    return 'Seite $done von $total wird gerendert…';
  }

  @override
  String pdfEditFlattenPagesTotal(int count) {
    return '$count Seiten gesamt';
  }

  @override
  String pdfEditFlattenFailed(String error) {
    return 'Reduzieren fehlgeschlagen: $error';
  }

  @override
  String get pdfEditFlattenDoneTitle => 'Reduzieren abgeschlossen';

  @override
  String pdfEditFlattenDoneSize(String size) {
    return 'Neue PDF-Größe: $size';
  }

  @override
  String pdfEditRedactTitle(String fileName) {
    return 'Schwärzen: $fileName';
  }

  @override
  String pdfEditRedactFailed(String error) {
    return 'Schwärzen fehlgeschlagen: $error';
  }

  @override
  String pdfEditRedactPageOf(int current, int total) {
    return 'Seite $current von $total';
  }

  @override
  String get pdfEditRedactDrawHint =>
      'Zum Zeichnen eines Schwärzungsrechtecks ziehen';

  @override
  String get pdfEditRedactModeDraw => 'Zeichnen';

  @override
  String get pdfEditRedactModeNavigate => 'Navigieren';

  @override
  String get pdfEditRedactModeSelect => 'Text auswählen';

  @override
  String get pdfEditRedactProcessing => 'Schwärzungen werden angewendet…';

  @override
  String get pdfEditRedactDoneTitle => 'Schwärzung abgeschlossen';

  @override
  String pdfEditRedactDoneSize(String size) {
    return 'Neue PDF-Größe: $size';
  }

  @override
  String get pdfEditRedactRedactSelected => 'Auswahl schwärzen';

  @override
  String get pdfEditRedactSelectHint =>
      'Text im Dokument auswählen, dann auf \"Auswahl schwärzen\" tippen';

  @override
  String get pdfEditRedactFindTooltip => 'Text suchen';

  @override
  String get pdfEditRedactFindTitle => 'Zu schwärzenden Text finden';

  @override
  String get pdfEditRedactFindFieldLabel => 'Suchtext';

  @override
  String get pdfEditRedactFindMarkAll => 'Alle markieren';

  @override
  String pdfEditRedactFoundCount(int count) {
    return '$count Fundstelle(n) markiert';
  }

  @override
  String pdfEditMetaTitle2(String fileName) {
    return 'Metadaten: $fileName';
  }

  @override
  String get pdfEditMetaReload => 'Metadaten neu laden';

  @override
  String get pdfEditMetaLoadFailed => 'Metadaten konnten nicht geladen werden';

  @override
  String pdfEditMetaLoadError(String error) {
    return 'Metadaten konnten nicht geladen werden: $error';
  }

  @override
  String pdfEditMetaRemoveSecurityError(String error) {
    return 'Sicherheitsschutz konnte nicht entfernt werden: $error';
  }

  @override
  String pdfEditMetaSaveFailed(String error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get pdfEditMetaSpecsTitle => 'Dokumenteigenschaften';

  @override
  String get pdfEditMetaFileName => 'Dateiname';

  @override
  String get pdfEditMetaFileSize => 'Dateigröße';

  @override
  String get pdfEditMetaPageCount => 'Seitenanzahl';

  @override
  String get pdfEditMetaPdfVersion => 'PDF-Version';

  @override
  String get pdfEditMetaPageDimensions => 'Seitenabmessungen';

  @override
  String get pdfEditMetaMetadataTitle => 'Dokumentmetadaten';

  @override
  String get pdfEditMetaTitle => 'Titel';

  @override
  String get pdfEditMetaAuthor => 'Autor';

  @override
  String get pdfEditMetaSubject => 'Betreff';

  @override
  String get pdfEditMetaKeywords => 'Stichwörter';

  @override
  String get pdfEditMetaCreator => 'Ersteller';

  @override
  String get pdfEditMetaProducer => 'Erzeuger';

  @override
  String get pdfEditMetaCreationDate => 'Erstellungsdatum';

  @override
  String get pdfEditMetaModDate => 'Änderungsdatum';

  @override
  String get pdfEditMetaTrapped => 'Trapped';

  @override
  String get pdfEditMetaSecurityTitle => 'Sicherheit & Einschränkungen';

  @override
  String get pdfEditMetaEncrypted => 'Verschlüsselt';

  @override
  String pdfEditMetaEncryptedYes(String revision) {
    return 'Ja (Revision $revision)';
  }

  @override
  String get pdfEditMetaUnknown => 'unbekannt';

  @override
  String get pdfEditMetaRestrictions => 'Einschränkungen';

  @override
  String get pdfEditMetaPermAllowed => 'Erlaubt';

  @override
  String get pdfEditMetaPermRestricted => 'Eingeschränkt';

  @override
  String get pdfEditMetaPermPrintLow => 'Drucken (niedrige Auflösung)';

  @override
  String get pdfEditMetaPermPrintHigh => 'Drucken in hoher Qualität';

  @override
  String get pdfEditMetaPermModifyContent => 'Dokumentinhalt bearbeiten';

  @override
  String get pdfEditMetaPermCopyExtract => 'Inhalt kopieren & extrahieren';

  @override
  String get pdfEditMetaPermAnnotations => 'Anmerkungen hinzufügen/bearbeiten';

  @override
  String get pdfEditMetaPermForms => 'Interaktive Formulare ausfüllen';

  @override
  String get pdfEditMetaPermAccessibility => 'Barrierefreiheits-Extraktion';

  @override
  String get pdfEditMetaPermAssembly => 'Dokumentzusammenstellung';

  @override
  String get pdfEditMetaRemovePassword =>
      'Passwort entfernen & Kopie speichern';

  @override
  String get pdfEditMetaDoneTitle => 'Sicherheitsschutz entfernt';

  @override
  String pdfEditExtractTitle(String fileName) {
    return 'Bilder extrahieren: $fileName';
  }

  @override
  String pdfEditExtractSelectionCount(int selected, int total) {
    return '$selected ausgewählt / $total gesamt';
  }

  @override
  String get pdfEditExtractHideControls => 'Steuerelemente ausblenden';

  @override
  String get pdfEditExtractShowControls => 'Steuerelemente einblenden';

  @override
  String get pdfEditExtractSelectAll => 'Alle auswählen';

  @override
  String get pdfEditExtractClearSelection => 'Auswahl aufheben';

  @override
  String get pdfEditExtractDownloadSelected => 'Auswahl herunterladen';

  @override
  String get pdfEditExtractDownloadAllZip => 'Alle herunterladen (ZIP)';

  @override
  String get pdfEditExtractEmpty =>
      'Keine eingebetteten Bilder in dieser PDF gefunden';

  @override
  String get pdfEditExtractScanning => 'PDF wird gescannt…';

  @override
  String pdfEditExtractScanningObjects(int done, int total) {
    return 'PDF-Objekte $done von $total werden gescannt…';
  }

  @override
  String pdfEditExtractPreparingImages(int done, int total) {
    return 'Bilder $done von $total werden vorbereitet…';
  }

  @override
  String pdfEditExtractImagesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder gefunden',
      one: '1 Bild gefunden',
    );
    return '$_temp0';
  }

  @override
  String pdfEditExtractFailed(String error) {
    return 'Bildextraktion fehlgeschlagen: $error';
  }

  @override
  String pdfEditExtractCreatingZip(int done, int total) {
    return 'ZIP wird erstellt $done von $total…';
  }

  @override
  String get pdfEditExtractZipReady => 'ZIP bereit';

  @override
  String pdfEditExtractZipFailed(String error) {
    return 'ZIP-Export fehlgeschlagen: $error';
  }

  @override
  String pdfEditExtractImagePageDimensions(int page, int width, int height) {
    return 'Seite $page – ${width}x$height';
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
  String get pdfEditExtractPreview => 'Vorschau';

  @override
  String get pdfNavPasswordTitle => 'Passwortgeschütztes PDF';

  @override
  String pdfNavPasswordMessage(String fileName) {
    return 'Passwort für $fileName eingeben.';
  }

  @override
  String get pdfNavOpenCanceled =>
      'PDF-Öffnen abgebrochen. Andere Datei auswählen oder erneut versuchen.';

  @override
  String get pdfNavTypeLabel => 'PDFs';

  @override
  String get pdfNavDropZoneTitle => 'PDF-Datei öffnen';

  @override
  String get pdfNavDropZoneSubtitle => '.pdf-Datei hier ablegen';

  @override
  String get pdfNavDocumentFallback => 'Dokument';

  @override
  String get pdfNavBookmarks => 'Lesezeichen';

  @override
  String get pdfNavNoBookmarks => 'Keine Lesezeichen vorhanden';

  @override
  String get pdfNavSearchText => 'Text suchen';

  @override
  String get pdfNavMore => 'Mehr';

  @override
  String get pdfNavModeView => 'Ansicht';

  @override
  String get pdfNavModePlaceSignature => 'Unterschrift platzieren';

  @override
  String get pdfNavModeOrganizePages => 'Seiten anordnen';

  @override
  String get pdfNavModeFlattenPdf => 'PDF reduzieren';

  @override
  String get pdfNavModeExtractImages => 'Bilder extrahieren';

  @override
  String get pdfNavModeExtractText => 'Text extrahieren';

  @override
  String pdfExtractTextTitle(String fileName) {
    return 'Text extrahieren: $fileName';
  }

  @override
  String pdfExtractTextProgress(int current, int total) {
    return 'Text wird extrahiert … $current/$total';
  }

  @override
  String get pdfExtractTextEmpty =>
      'Kein extrahierbarer Text in diesem PDF gefunden. Es ist möglicherweise gescannt oder enthält nur Bilder.';

  @override
  String pdfExtractTextFailed(String error) {
    return 'Text konnte nicht extrahiert werden: $error';
  }

  @override
  String get pdfExtractTextCopy => 'Kopieren';

  @override
  String get pdfExtractTextCopied => 'Text in die Zwischenablage kopiert';

  @override
  String get pdfExtractTextSave => 'Als .txt speichern';

  @override
  String get pdfExtractTextAskHint => 'Stelle eine Frage zu diesem Text …';

  @override
  String get pdfExtractTextAskSend => 'Fragen';

  @override
  String get pdfExtractTextThinking => 'Denkt nach …';

  @override
  String get pdfExtractTextTruncatedNote =>
      'Hinweis: Nur der erste Teil des Textes wird an die On-Device-KI gesendet.';

  @override
  String get textToolsSummarize => 'Zusammenfassen';

  @override
  String get textToolsKeywords => 'Schlüsselwörter';

  @override
  String get textToolsSourceAi => 'KI-Antwort';

  @override
  String get textToolsSourceOffline =>
      'Offline-Ergebnis – am besten passende Textstellen';

  @override
  String get textToolsSummaryTitle => 'Zusammenfassung (offline)';

  @override
  String get textToolsKeywordsTitle => 'Schlüsselwörter (offline)';

  @override
  String get genaiOfflineAnalysisActive =>
      'On-Device-KI nicht verfügbar – Offline-Textanalyse ist aktiv.';

  @override
  String get pdfNavModeMetadata => 'Metadaten';

  @override
  String get pdfNavModeRedact => 'PDF schwärzen';

  @override
  String get pdfNavCloseSearch => 'Suche schließen';

  @override
  String get pdfNavSearchHint => 'Text suchen …';

  @override
  String get pdfNavPrevMatch => 'Vorheriger Treffer';

  @override
  String get pdfNavNextMatch => 'Nächster Treffer';

  @override
  String get pdfNavShareFile => 'Datei teilen';

  @override
  String get pdfNavSaveToDownloads => 'In Downloads speichern';

  @override
  String pdfNavPageOf(int current, int total) {
    return 'Seite $current von $total';
  }

  @override
  String pdfNavPageLoading(int current) {
    return 'Seite $current …';
  }

  @override
  String get pdfNavPrevPage => 'Vorherige Seite';

  @override
  String get pdfNavNextPage => 'Nächste Seite';

  @override
  String get pdfNavZoomOut => 'Verkleinern';

  @override
  String get pdfNavZoomReset => 'Zoom zurücksetzen';

  @override
  String get pdfNavZoomIn => 'Vergrößern';

  @override
  String get pdfNavPageLayout => 'Seitenlayout';

  @override
  String get pdfNavLayoutVertical => 'Fortlaufend';

  @override
  String get pdfNavLayoutHorizontal => 'Nebeneinander';

  @override
  String get pdfNavLayoutDoublePage => 'Doppelseite';

  @override
  String pdfNavOrganizeTitle(String fileName) {
    return 'Anordnen: $fileName';
  }

  @override
  String get pdfNavOrganizeInsertTooltip => 'Seiten aus anderem PDF einfügen';

  @override
  String get pdfNavOrganizeApplyTooltip => 'Änderungen übernehmen';

  @override
  String pdfNavOrganizePageCountHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return '$_temp0 – ziehen zum Sortieren, tippen zur Vorschau';
  }

  @override
  String get pdfNavOrganizeNoPages => 'Keine Seiten';

  @override
  String pdfViewerShareFailed(String error) {
    return 'Datei konnte nicht geteilt werden: $error';
  }

  @override
  String pdfNavOrganizeLoadFailed(String error) {
    return 'PDF konnte nicht geladen werden: $error';
  }

  @override
  String pdfNavOrganizeOpenFailed(String error) {
    return 'PDF konnte nicht geöffnet werden: $error';
  }

  @override
  String pdfNavOrganizeReorganizeFailed(String error) {
    return 'Neuanordnung fehlgeschlagen: $error';
  }

  @override
  String get pdfNavOrganizeCannotDeleteLastPage =>
      'Die letzte Seite kann nicht gelöscht werden';

  @override
  String get pdfNavOrganizeRemovePageTitle => 'Seite entfernen';

  @override
  String pdfNavOrganizeRemovePageMessage(int pageNumber) {
    return 'Seite $pageNumber entfernen?';
  }

  @override
  String pdfNavOrganizeInsertDialogTitle(String srcName) {
    return 'Seiten aus \"$srcName\" einfügen';
  }

  @override
  String get pdfNavOrganizeNoPagesFound => 'Keine Seiten gefunden';

  @override
  String pdfNavOrganizePageNumber(int pageNumber) {
    return 'Seite $pageNumber';
  }

  @override
  String get pdfNavOrientationPortrait => 'Hochformat';

  @override
  String get pdfNavOrientationLandscape => 'Querformat';

  @override
  String get pdfNavDeselectAll => 'Alle abwählen';

  @override
  String get pdfNavSelectAll => 'Alle auswählen';

  @override
  String pdfNavOrganizeInsertCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten einfügen',
      one: '1 Seite einfügen',
    );
    return '$_temp0';
  }

  @override
  String get pdfNavOrganizeComplete => 'Anordnung abgeschlossen';

  @override
  String pdfNavOrganizeNewSize(String size) {
    return 'Neue PDF-Größe: $size';
  }

  @override
  String get pdfNavDownload => 'Herunterladen';

  @override
  String get pdfNavOpenInViewer => 'Im Viewer öffnen';

  @override
  String get sigAdvancedSettings => 'Erweiterte Einstellungen';

  @override
  String get sigTabDraw => 'Zeichnen';

  @override
  String get sigTabSaved => 'Gespeichert';

  @override
  String get sigSavedToDownloads => 'Unterschrift in Downloads gespeichert';

  @override
  String get sigCopiedToClipboard =>
      'Unterschrift in die Zwischenablage kopiert';

  @override
  String get sigSaved => 'Unterschrift gespeichert';

  @override
  String get sigDeleteTitle => 'Unterschrift löschen?';

  @override
  String get sigDeleteContent => 'Diese Unterschrift wird entfernt.';

  @override
  String get sigUndo => 'Rückgängig';

  @override
  String get sigRedo => 'Wiederholen';

  @override
  String get sigPng => 'PNG';

  @override
  String get sigSvg => 'SVG';

  @override
  String get sigAdvanced => 'Erweitert';

  @override
  String get sigReduceLines => 'Linien reduzieren (RDP)';

  @override
  String get sigMoveTolerance => 'Bewegungstoleranz';

  @override
  String get sigMinWidthFactor => 'Minimaler Breitenfaktor';

  @override
  String get sigMaxWidthFactor => 'Maximaler Breitenfaktor';

  @override
  String get sigVelocitySensitivity => 'Geschwindigkeitsempfindlichkeit';

  @override
  String get sigVelocityInfluence => 'Geschwindigkeitseinfluss';

  @override
  String get sigPressureInfluence => 'Druckeinfluss';

  @override
  String get sigWidthSmoothing => 'Breitenglättung';

  @override
  String get sigExportDpi => 'Export-DPI';

  @override
  String get sigLoad => 'Laden';

  @override
  String get widgetPasswordLabel => 'Passwort';

  @override
  String get widgetPasswordShow => 'Passwort anzeigen';

  @override
  String get widgetPasswordHide => 'Passwort verbergen';

  @override
  String widgetFileDropFailedToSelect(String error) {
    return 'Datei konnte nicht ausgewählt werden: $error';
  }

  @override
  String widgetFileDropOnlyFilesSupported(String extensions) {
    return 'Nur $extensions-Dateien werden unterstützt';
  }

  @override
  String get widgetFileDropReleaseToLoad => 'Loslassen zum Laden';

  @override
  String get widgetMarkdownReload => 'Von Datenträger neu laden';

  @override
  String get widgetMarkdownExportMarkdown => 'Markdown exportieren';

  @override
  String get widgetMarkdownExportPdf => 'PDF exportieren';

  @override
  String widgetMarkdownUpdated(String date) {
    return 'Aktualisiert: $date';
  }

  @override
  String get widgetMarkdownNoContent => 'Kein weiterer Inhalt';

  @override
  String get widgetMarkdownImageEnlarge => 'Zum Vergrößern tippen';

  @override
  String get widgetImageCopied => 'Bild in die Zwischenablage kopiert';

  @override
  String get widgetImageCopyFailed => 'Das Bild konnte nicht kopiert werden.';

  @override
  String get widgetMarkdownFrontmatter => 'Frontmatter';

  @override
  String widgetMarkdownFrontmatterInvalid(String error) {
    return 'Ungültiges Frontmatter-YAML: $error';
  }

  @override
  String get widgetMarkdownCodeCopy => 'Code kopieren';

  @override
  String get widgetMarkdownCodeCopied => 'Code kopiert';

  @override
  String widgetMarkdownCodeLanguageAuto(String language) {
    return '$language · auto';
  }

  @override
  String get widgetMarkdownCodeCollapse => 'Code einklappen';

  @override
  String get widgetMarkdownCodeExpand => 'Code ausklappen';

  @override
  String widgetMarkdownCodeLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen',
      one: '1 Zeile',
    );
    return '$_temp0';
  }

  @override
  String get widgetToolChooserOpenFile => 'Datei öffnen';

  @override
  String get widgetToolChooserChooseTool => 'Tool zum Öffnen wählen:';

  @override
  String get widgetToolChooserAlwaysUseTool =>
      'Dieses Tool immer für diesen Dateityp verwenden';

  @override
  String get sectionTitleDevices => 'Geräte';

  @override
  String get sectionTitleUtilities => 'Werkzeuge';

  @override
  String get toolNameCalculator => 'Rechner';

  @override
  String get toolDescCalculator =>
      'Einfache und wissenschaftliche Berechnungen';

  @override
  String get toolNameBubbleLevel => 'Wasserwaage';

  @override
  String get toolDescBubbleLevel => 'Präzise Wasserwaage über Gerätesensoren';

  @override
  String get toolNameEmfDetector => 'EMF-Detektor';

  @override
  String get toolDescEmfDetector => 'Elektromagnetische Felder erkennen';

  @override
  String get toolNameDeviceInfo => 'Geräteinfo';

  @override
  String get toolDescDeviceInfo => 'Akku-, Sensor- und Systeminformationen';

  @override
  String get toolNameNfcTagLab => 'NFC Tag Lab';

  @override
  String get toolDescNfcTagLab =>
      'NFC-Ziele scannen, NDEF dekodieren, Signaturen klassifizieren und Tags beschreiben.';

  @override
  String get toolNamePdfViewer => 'PDF-Viewer';

  @override
  String get toolDescPdfViewer => 'PDF-Dateien einfach im Vollbild ansehen';

  @override
  String get toolNameNotes => 'Notizen';

  @override
  String get toolDescNotes =>
      'Einfaches Notiz-Tool mit Markdown-Unterstützung und Backend-Sync';

  @override
  String get toolNameGroceryList => 'Einkaufsliste';

  @override
  String get toolDescGroceryList =>
      'Erstelle Einkaufslisten mit Mengen, wiederverwendbaren Artikeln und Abhakkontrolle';

  @override
  String get groceryNoItems => 'Keine Artikel in deiner Einkaufsliste';

  @override
  String get groceryAddItem => 'Artikel hinzufügen';

  @override
  String get groceryEditItem => 'Artikel bearbeiten';

  @override
  String get groceryItemName => 'Artikelname';

  @override
  String get groceryAmount => 'Menge';

  @override
  String get groceryUnit => 'Einheit';

  @override
  String get groceryAdd => 'Hinzufügen';

  @override
  String get groceryUpdate => 'Aktualisieren';

  @override
  String get groceryClearBought => 'Gekaufte löschen';

  @override
  String get groceryReAddBought => 'Gekaufte wieder hinzufügen';

  @override
  String get groceryExport => 'Exportieren';

  @override
  String get groceryImport => 'Importieren';

  @override
  String groceryConfirmClearBought(int count) {
    return '$count gekaufte(n) Artikel entfernen?';
  }

  @override
  String groceryConfirmDelete(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String groceryImportComplete(int imported, int skipped) {
    return 'Import abgeschlossen! Importiert: $imported, Übersprungen: $skipped (Duplikate).';
  }

  @override
  String groceryImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String groceryItemsCount(int unchecked, int checked) {
    return '$unchecked zu kaufen, $checked gekauft';
  }

  @override
  String get groceryAllBoughtMovedBack =>
      'Alle gekauften Artikel wieder zur Liste hinzugefügt.';

  @override
  String get grocerySync => 'Synchronisieren';

  @override
  String get toolNameMarkdownViewer => 'Markdown-Viewer';

  @override
  String get toolDescMarkdownViewer =>
      'Markdown-Dateien einfach im Vollbild ansehen';

  @override
  String get toolNameImageViewer => 'Bildbetrachter';

  @override
  String get toolDescImageViewer =>
      'Bilder ansehen, zoomen, skalieren und Formate konvertieren';

  @override
  String get toolNameFastDrop => 'Fast Drop';

  @override
  String get toolDescFastDrop =>
      'Dateien oder Zwischenablage schnell zur temporären Ablage und Freigabe auf den Server übertragen';

  @override
  String get toolNameImagesToPdf => 'Bilder zu PDF';

  @override
  String get toolDescImagesToPdf =>
      'Mehrere Bilder in ein einzelnes PDF-Dokument umwandeln';

  @override
  String get toolNameChiptune => 'Chiptune-Player';

  @override
  String get toolDescChiptune => 'Tracker-Module und Audiodateien abspielen';

  @override
  String get toolNameFocusNoise => 'Fokus-Rauschen & Atmung';

  @override
  String get toolDescFocusNoise =>
      'Player für Umgebungsgeräusche mit geführten Atemübungen';

  @override
  String get toolNameSignatures => 'Unterschriften-Ersteller';

  @override
  String get toolDescSignatures =>
      'Unterschriften zeichnen und als transparentes PNG oder SVG exportieren';

  @override
  String get toolNameQrCode => 'QR-Code';

  @override
  String get toolDescQrCode =>
      'QR-Codes mit der Kamera oder einem Bild scannen und eigene erstellen';

  @override
  String get qrTabScan => 'Scannen';

  @override
  String get qrTabCreate => 'Erstellen';

  @override
  String get qrModeCamera => 'Kamera';

  @override
  String get qrModeImage => 'Bild';

  @override
  String get qrScannerEngineZxing => 'ZXing';

  @override
  String get qrScannerEngineMlKit => 'ML Kit';

  @override
  String get qrCameraZoom => 'Zoom';

  @override
  String get qrCameraTorch => 'Taschenlampe';

  @override
  String get qrImagesLabel => 'Bilder';

  @override
  String get qrScanDropTitle => 'QR-Code aus einem Bild scannen';

  @override
  String get qrScanDropSubtitle => 'Bild hierher ziehen oder eines auswählen';

  @override
  String get qrBrowseImage => 'Bild auswählen';

  @override
  String get qrPasteImage => 'Bild einfügen';

  @override
  String get qrPickFromGallery => 'Aus Galerie wählen';

  @override
  String get qrNoCodeFound => 'Kein QR-Code im Bild gefunden';

  @override
  String get qrNoImageInClipboard => 'Kein Bild in der Zwischenablage';

  @override
  String get qrScanAgain => 'Erneut scannen';

  @override
  String get qrResultOpen => 'Öffnen';

  @override
  String get qrActionCopy => 'Kopieren';

  @override
  String get qrActionShare => 'Teilen';

  @override
  String get qrCopied => 'In die Zwischenablage kopiert';

  @override
  String get qrOpenFailed => 'Inhalt konnte nicht geöffnet werden';

  @override
  String get qrKindLink => 'Link';

  @override
  String get qrKindWifi => 'WLAN-Netzwerk';

  @override
  String get qrKindEmail => 'E-Mail';

  @override
  String get qrKindPhone => 'Telefonnummer';

  @override
  String get qrKindSms => 'SMS';

  @override
  String get qrKindLocation => 'Standort';

  @override
  String get qrKindContact => 'Kontakt';

  @override
  String get qrKindText => 'Text';

  @override
  String get qrKindFido => 'Passkey-Anfrage';

  @override
  String get qrKindOtp => '2FA / Authentifikator';

  @override
  String get qrKindMath => 'Mathematischer Ausdruck';

  @override
  String get qrKindCoordinate => 'Koordinaten';

  @override
  String get qrKindNumber => 'Numerischer Wert';

  @override
  String get qrResultFulfillPasskey => 'Passkey ausführen';

  @override
  String get qrResultOpenAuthenticator => 'Zum Authentifikator hinzufügen';

  @override
  String get qrResultCalculate => 'Berechnen';

  @override
  String get qrResultShowOnMap => 'Auf Karte zeigen';

  @override
  String get qrResultConvertUnit => 'Einheit umrechnen';

  @override
  String get qrResultUseInCalc => 'Im Rechner verwenden';

  @override
  String get qrResultSimulatePasskey => 'Passkey simulieren';

  @override
  String get qrPasskeySimTitle => 'Passkey-Simulator';

  @override
  String get qrPasskeySimSuccess =>
      'Mock-Passkey hat die Anfrage erfolgreich signiert!';

  @override
  String get qrPasskeySimPrompt =>
      'Bestätigen Sie Ihren Fingerabdruck oder PIN, um die Authentifizierung freizugeben.';

  @override
  String get qrPasskeySimUser => 'Benutzer: alice@example.com';

  @override
  String get qrPasskeySimDomain => 'Domain: secure.login';

  @override
  String get qrTypeText => 'Text';

  @override
  String get qrTypeUrl => 'URL';

  @override
  String get qrTypeWifi => 'WLAN';

  @override
  String get qrTypeEmail => 'E-Mail';

  @override
  String get qrTypePhone => 'Telefon';

  @override
  String get qrTypeSms => 'SMS';

  @override
  String get qrTypeGeo => 'Standort';

  @override
  String get qrTypeVcard => 'Kontakt';

  @override
  String get qrFieldText => 'Text';

  @override
  String get qrFieldUrl => 'URL';

  @override
  String get qrFieldSsid => 'Netzwerkname (SSID)';

  @override
  String get qrFieldPassword => 'Passwort';

  @override
  String get qrFieldEncryption => 'Verschlüsselung';

  @override
  String get qrFieldHidden => 'Verstecktes Netzwerk';

  @override
  String get qrEncWpa => 'WPA/WPA2';

  @override
  String get qrEncWep => 'WEP';

  @override
  String get qrEncNone => 'Keine';

  @override
  String get qrFieldEmail => 'E-Mail-Adresse';

  @override
  String get qrFieldSubject => 'Betreff';

  @override
  String get qrFieldBody => 'Nachricht';

  @override
  String get qrFieldPhone => 'Telefonnummer';

  @override
  String get qrFieldMessage => 'Nachricht';

  @override
  String get qrFieldLatitude => 'Breitengrad';

  @override
  String get qrFieldLongitude => 'Längengrad';

  @override
  String get qrFieldName => 'Vollständiger Name';

  @override
  String get qrFieldOrganization => 'Organisation';

  @override
  String get qrCreatePlaceholder =>
      'Felder ausfüllen, um einen QR-Code zu erzeugen';

  @override
  String get qrEncodeFailed => 'Inhalt ist zu lang für einen QR-Code';

  @override
  String get qrActionSave => 'Speichern';

  @override
  String get qrActionCopyImage => 'Bild kopieren';

  @override
  String get qrImageCopied => 'QR-Bild in die Zwischenablage kopiert';

  @override
  String get qrCopyImageFailed => 'QR-Bild konnte nicht kopiert werden';

  @override
  String get qrSavedToDownloads => 'QR-Code im Downloads-Ordner gespeichert';

  @override
  String qrSavedTo(String path) {
    return 'QR-Code gespeichert unter $path';
  }

  @override
  String qrSaveFailed(String error) {
    return 'QR-Code konnte nicht gespeichert werden: $error';
  }

  @override
  String get toolNameDocumentScanner => 'Dokumentenscanner';

  @override
  String get toolDescDocumentScanner =>
      'Dokumente per Kamera scannen, Zuschnitt/Verzerrung anpassen, Filter anwenden und als PDF zusammenstellen';

  @override
  String get docScanNoPages => 'Noch keine gescannten Seiten';

  @override
  String get docScanAddHint =>
      'Fügen Sie Seiten mit der Kamera oder Galerie hinzu';

  @override
  String docScanPageTitle(int number) {
    return 'Seite $number';
  }

  @override
  String docScanFilterLabel(String filter) {
    return 'Filter: $filter';
  }

  @override
  String docScanRotationLabel(int rotation) {
    return 'Drehung: $rotation°';
  }

  @override
  String docScanSizeLabel(int width, int height) {
    return 'Größe: ${width}x$height';
  }

  @override
  String docScanEditPageTitle(int number) {
    return 'Seite $number bearbeiten';
  }

  @override
  String get docScanRotateL => 'Links drehen';

  @override
  String get docScanRotateR => 'Rechts drehen';

  @override
  String get docScanCropWarp => 'Zuschneiden & Entzerren';

  @override
  String get docScanFiltersHeading => 'Filter';

  @override
  String get docScanFilterOriginal => 'Original';

  @override
  String get docScanFilterGrayscale => 'Graustufen';

  @override
  String get docScanFilterBw => 'Schwarz-Weiß';

  @override
  String get docScanFilterClean => 'Dokument bereinigen';

  @override
  String get docScanClearTitle => 'Alle Seiten löschen';

  @override
  String get docScanClearMessage =>
      'Sind Sie sicher, dass Sie alle gescannten Seiten löschen möchten? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get docScanClearConfirm => 'Alle löschen';

  @override
  String get docScanActionScan => 'Seite scannen';

  @override
  String get docScanActionGallery => 'Aus Galerie importieren';

  @override
  String get docScanActionSave => 'PDF-Dokument speichern';

  @override
  String get docScanActionPaperless => 'An Paperless senden';

  @override
  String get docScanGeneratingPdf => 'PDF-Dokument wird erstellt...';

  @override
  String docScanSavedPdf(String path) {
    return 'PDF gespeichert unter $path';
  }

  @override
  String docScanFailedPdf(String error) {
    return 'PDF konnte nicht gespeichert werden: $error';
  }

  @override
  String docScanFailedCreate(String error) {
    return 'PDF-Erstellung fehlgeschlagen: $error';
  }

  @override
  String docScanFailedCamera(String error) {
    return 'Kameraaufnahme fehlgeschlagen: $error';
  }

  @override
  String docScanFailedGallery(String error) {
    return 'Bildauswahl fehlgeschlagen: $error';
  }

  @override
  String get docScanCropReset => 'Zurücksetzen';

  @override
  String get docScanCropUndo => 'Rückgängig';

  @override
  String get docScanCropApply => 'Anwenden';

  @override
  String get docScanCropCancel => 'Abbrechen';

  @override
  String get docScanActionScanMlKit => 'Seite scannen (ML Kit)';

  @override
  String get docScanActionScanStandard => 'Seite scannen (Standard)';

  @override
  String get docScanMethodTitle => 'Scan-Methode auswählen';

  @override
  String docScanFailedMlKit(String error) {
    return 'ML Kit Scan fehlgeschlagen: $error';
  }

  @override
  String get docScanMlKitUnavailableFallback =>
      'Dokumentenscanner nicht verfügbar, Kamera wird stattdessen verwendet.';

  @override
  String get toolNameGpsLocationStore => 'GPS-Standortspeicher';

  @override
  String get toolDescGpsLocationStore =>
      'Aktuellen Standort mit Notizen und Kartenlinks erfassen und speichern';

  @override
  String get gpsStoreLocateButton => 'Aktuellen Standort anzeigen';

  @override
  String get gpsStoreCurrentTitle => 'Aktueller Standort';

  @override
  String get gpsStoreSaveThis => 'Diesen Standort speichern';

  @override
  String get gpsStoreLastSavedTitle => 'Zuletzt gespeicherter Standort';

  @override
  String get gpsStoreHistoryTitle => 'Verlauf';

  @override
  String get gpsStoreOpenGoogleMaps => 'Google Maps';

  @override
  String get gpsStoreOpenOsm => 'OpenStreetMap';

  @override
  String get gpsStoreSourceGps => 'GPS';

  @override
  String get gpsStoreSourceApproxIp => 'Ungefähr (IP)';

  @override
  String gpsStoreAccuracyMeters(int meters) {
    return '±$meters m';
  }

  @override
  String get gpsStoreSaveLocationTitle => 'Standort speichern';

  @override
  String get gpsStoreEditDescription => 'Beschreibung bearbeiten';

  @override
  String get gpsStoreDescriptionLabel => 'Beschreibung';

  @override
  String get gpsStoreDescriptionHint => 'Kurze Notiz hinzufügen (optional)';

  @override
  String get gpsStoreIpFallbackNote =>
      'Genaues GPS war nicht verfügbar — dies ist eine ungefähre Position basierend auf deiner IP-Adresse.';

  @override
  String get gpsStoreLocationSaved => 'Standort gespeichert';

  @override
  String get gpsStoreCaptureFailed =>
      'Standort konnte nicht ermittelt werden. Berechtigungen und Verbindung prüfen.';

  @override
  String get gpsStoreDeleteTitle => 'Standort löschen';

  @override
  String get gpsStoreDeleteMessage =>
      'Dieser Standort wird dauerhaft entfernt.';

  @override
  String get gpsStoreEmptyTitle => 'Noch keine Standorte';

  @override
  String get gpsStoreEmptyMessage =>
      'Tippe auf \"Aktuellen Standort anzeigen\", um deine Position zu ermitteln und anschließend zu speichern.';

  @override
  String get gpsStoreDistanceFromHere =>
      'Entfernung und Richtung von deiner aktuellen Position';

  @override
  String get gpsStoreCompassN => 'N';

  @override
  String get gpsStoreCompassNE => 'NO';

  @override
  String get gpsStoreCompassE => 'O';

  @override
  String get gpsStoreCompassSE => 'SO';

  @override
  String get gpsStoreCompassS => 'S';

  @override
  String get gpsStoreCompassSW => 'SW';

  @override
  String get gpsStoreCompassW => 'W';

  @override
  String get gpsStoreCompassNW => 'NW';

  @override
  String get gpsInfoButtonTooltip => 'GPS-Hardware-Details';

  @override
  String get gpsInfoTitle => 'GPS- & Satelliteninfo';

  @override
  String get gpsInfoLatitude => 'Breitengrad';

  @override
  String get gpsInfoLongitude => 'Längengrad';

  @override
  String get gpsInfoAltitude => 'Höhe';

  @override
  String get gpsInfoSpeed => 'Geschwindigkeit';

  @override
  String get gpsInfoHeading => 'Kurs';

  @override
  String get gpsInfoAccuracy => 'Genauigkeit';

  @override
  String get gpsInfoTimestamp => 'Letzter Fix-Zeitpunkt';

  @override
  String get gpsInfoProvider => 'Quell-Provider';

  @override
  String get gpsInfoMocked => 'Simulierter Standort';

  @override
  String get gpsInfoPositionDetails => 'Aktuelle Positionsdaten';

  @override
  String get gpsInfoHardwareDetails => 'GNSS-Konstellationen & Hardware';

  @override
  String get gpsInfoSatelliteCount => 'Sichtbare Satelliten';

  @override
  String get gpsInfoSatelliteCountUsed => 'Verwendete Satelliten';

  @override
  String get gpsInfoLocationProviders => 'System-Standortanbieter';

  @override
  String get gpsInfoConstellationGps => 'GPS (USA)';

  @override
  String get gpsInfoConstellationGlonass => 'GLONASS (Russland)';

  @override
  String get gpsInfoConstellationGalileo => 'Galileo (EU)';

  @override
  String get gpsInfoConstellationBeidou => 'BeiDou (China)';

  @override
  String get gpsInfoConstellationQzss => 'QZSS (Japan)';

  @override
  String get gpsInfoConstellationSbas => 'SBAS';

  @override
  String get gpsInfoConstellationIrnss => 'NavIC / IRNSS (Indien)';

  @override
  String get gpsInfoConstellationUnknown => 'Unbekannte Konstellation';

  @override
  String get gpsInfoStatusScanning => 'Satellitensignale werden erfasst...';

  @override
  String get gpsInfoStatusNotAvailable =>
      'Satellitenstatus auf dieser Plattform nicht unterstützt.';

  @override
  String get gpsInfoSatelliteList => 'Satelliten-Details';

  @override
  String gpsInfoSatelliteSvid(int svid) {
    return 'SVID: $svid';
  }

  @override
  String gpsInfoSatelliteCn0(double cn0) {
    return 'SNR: $cn0 dB-Hz';
  }

  @override
  String get gpsInfoSatelliteUsed => 'In Fix verwendet';

  @override
  String gpsInfoSatelliteElevation(double elevation) {
    return 'H: $elevation°';
  }

  @override
  String gpsInfoSatelliteAzimuth(double azimuth) {
    return 'Az: $azimuth°';
  }

  @override
  String get gpsInfoProviderEnabled => 'Aktiviert';

  @override
  String get gpsInfoProviderDisabled => 'Deaktiviert';

  @override
  String get toolNameChatAi => 'KI Chat';

  @override
  String get toolDescChatAi =>
      'Chatten Sie mit dem geräteinternen KI-Modell Gemini Nano über ML Kit';

  @override
  String get chatAiUnsupportedPlatform =>
      'On-Device AI Chat wird nur unter Android unterstützt. Desktop- und iOS-Plattformen werden von der ML Kit GenAI Prompt API nicht unterstützt.';

  @override
  String get chatAiNewChat => 'Neuer Chat';

  @override
  String chatAiModelStatus(String status) {
    return 'Modellstatus: $status';
  }

  @override
  String get chatAiModelLoading =>
      'Modell wird heruntergeladen... Dies kann eine Weile dauern.';

  @override
  String get chatAiModelReady => 'Modell bereit';

  @override
  String get chatAiModelNotDownloaded =>
      'Modell nicht heruntergeladen. Tippen Sie auf Herunterladen, um zu starten.';

  @override
  String get chatAiDownloadButton => 'Modell herunterladen';

  @override
  String get chatAiInputPlaceholder => 'Schreiben Sie eine Nachricht...';

  @override
  String get chatAiDeleteSession => 'Sitzung löschen';

  @override
  String get chatAiDeleteSessionConfirm =>
      'Sind Sie sicher, dass Sie diese Chatsitzung und alle ihre Nachrichten löschen möchten?';

  @override
  String get chatAiAttachImage => 'Bild anfügen';

  @override
  String get chatAiAttachDocument => 'Dokument anfügen';

  @override
  String get chatAiAttachTooltip => 'Datei oder Bild anfügen';

  @override
  String get chatAiHistoryToday => 'Heute';

  @override
  String get chatAiHistoryYesterday => 'Gestern';

  @override
  String get chatAiHistoryLastWeek => 'Letzte 7 Tage';

  @override
  String get chatAiHistoryLastMonth => 'Letzte 30 Tage';

  @override
  String get chatAiOpenWebsite => 'Webseite öffnen';

  @override
  String chatAiSessionStarted(String time) {
    return 'Begonnen: $time';
  }

  @override
  String chatAiSessionLastActive(String time) {
    return 'zuletzt aktiv: $time';
  }

  @override
  String chatAiSessionMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '1 Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get chatAiScrollToStart => 'Zum Anfang springen';

  @override
  String get chatAiMessageCopied => 'Nachricht kopiert';

  @override
  String get chatAiFileDownloadFailed =>
      'Die Datei konnte nicht von DeepSeek geladen werden.';

  @override
  String get chatAiFileUploading => 'Datei wird hochgeladen und gelesen…';

  @override
  String get chatAiFileUploadFailed =>
      'Hochladen fehlgeschlagen. Entfernen Sie die Datei, um zu senden.';

  @override
  String get chatAiPrepareButton => 'KI Core vorbereiten';

  @override
  String get chatAiClearHistory => 'Verlauf löschen';

  @override
  String get chatAiClearHistoryConfirm =>
      'Sind Sie sicher, dass Sie alle Nachrichten in diesem Chat löschen möchten?';

  @override
  String get chatAiThinking => 'Überlegt...';

  @override
  String get chatAiSystemPromptTitle => 'System-Prompt';

  @override
  String get chatAiSystemPromptDescription =>
      'Passen Sie die Anweisungen für das KI-Modell an. Leer lassen, um den Standard zu verwenden.';

  @override
  String get chatAiTextSize => 'Textgröße im Chat';

  @override
  String get toolNameHexEditor => 'Hex-Editor';

  @override
  String get toolDescHexEditor =>
      'Dateien in Hexadezimal- und ASCII-Ansichten inspizieren und bearbeiten';

  @override
  String get hexEditorTypeLabel => 'Jede Datei';

  @override
  String get hexEditorOpenTitle => 'Beliebige Datei öffnen';

  @override
  String get hexEditorDropSubtitle => 'Ziehen Sie eine beliebige Datei hierher';

  @override
  String get hexEditorStringsTitle => 'Druckbare Zeichenketten';

  @override
  String get hexEditorMinLength => 'Mindestlänge';

  @override
  String get hexEditorScan => 'Scannen';

  @override
  String get hexEditorScanning => 'Scannen...';

  @override
  String hexEditorScannedBytes(String scanned, String total) {
    return '$scanned / $total Bytes gescannt';
  }

  @override
  String hexEditorFoundStrings(int count) {
    return '$count Zeichenketten gefunden';
  }

  @override
  String get hexEditorCancelled => 'Abgebrochen';

  @override
  String get hexEditorNoStringsFound => 'Keine Zeichenketten gefunden';

  @override
  String get hexEditorExportStarted => 'Export gestartet';

  @override
  String hexEditorExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String hexEditorFailedToLoad(String error) {
    return 'Datei konnte nicht geladen werden: $error';
  }

  @override
  String get hexEditorOffset => 'Offset';

  @override
  String hexEditorSize(String size) {
    return 'Größe: $size Bytes';
  }

  @override
  String get hexEditorSearchType => 'Suchtyp';

  @override
  String get hexEditorSearchHex => 'Hexadezimal';

  @override
  String get hexEditorSearchText => 'Text';

  @override
  String get hexEditorSearchPlaceholder => 'Suchmuster';

  @override
  String get hexEditorShowAscii => 'ASCII-Ansicht anzeigen';

  @override
  String get hexEditorReset => 'Zurücksetzen';

  @override
  String get hexEditorStringsTooltip => 'Strings';

  @override
  String get hexEditorSearchNext => 'Nächster Treffer';

  @override
  String get hexEditorSearchPrev => 'Vorheriger Treffer';

  @override
  String get hexEditorInvalidHex => 'Ungültiges Hex-Muster';

  @override
  String get hexEditorHexLengthEven => 'Hex-Suche muss eine gerade Länge haben';

  @override
  String get hexEditorPatternNotFound => 'Muster nicht gefunden';

  @override
  String hexEditorEditByteTitle(String offset) {
    return 'Byte bearbeiten bei $offset';
  }

  @override
  String get hexEditorEditByteHex => 'Hex';

  @override
  String get hexEditorEditByteAscii => 'ASCII';

  @override
  String get hexEditorSave => 'Speichern';

  @override
  String get hexEditorDiscardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get hexEditorDiscardChangesMessage =>
      'Möchten Sie Ihre Änderungen verwerfen?';

  @override
  String get hexEditorKeepEditing => 'Weiter bearbeiten';

  @override
  String get hexEditorDiscard => 'Verwerfen';

  @override
  String get toolNameFileConverter => 'Datei-Konverter';

  @override
  String get toolDescFileConverter =>
      'Dokumente zwischen DOCX, PDF, HTML, Markdown und Text konvertieren';

  @override
  String get fileConverterTypeLabel => 'Dokumente';

  @override
  String get fileConverterOpenTitle => 'Dokument öffnen';

  @override
  String get fileConverterDropSubtitle =>
      'DOCX-, PDF-, HTML-, Markdown- oder Textdatei hierher ziehen';

  @override
  String get fileConverterConvertTo => 'Konvertieren zu';

  @override
  String get fileConverterConvert => 'Konvertieren';

  @override
  String get fileConverterConverting => 'Konvertiere…';

  @override
  String get fileConverterUnsupported =>
      'Dieser Dateityp kann nicht konvertiert werden';

  @override
  String fileConverterError(String error) {
    return 'Konvertierung fehlgeschlagen: $error';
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
  String get fileConverterFormatTxt => 'Nur Text';

  @override
  String get toolNameSketchBoard => 'Skizzenbrett';

  @override
  String get toolDescSketchBoard =>
      'Unendliche Zeichenfläche mit Freihand, Formen, Text und gespeicherten Zeichnungen';

  @override
  String get sketchTabDraw => 'Zeichnen';

  @override
  String get sketchTabSaved => 'Gespeichert';

  @override
  String get sketchToolSelect => 'Auswählen';

  @override
  String get sketchToolPan => 'Verschieben';

  @override
  String get sketchToolPen => 'Stift';

  @override
  String get sketchToolLine => 'Linie';

  @override
  String get sketchToolArrow => 'Pfeil';

  @override
  String get sketchToolRect => 'Rechteck';

  @override
  String get sketchToolEllipse => 'Ellipse';

  @override
  String get sketchToolDiamond => 'Raute';

  @override
  String get sketchToolTriangle => 'Dreieck';

  @override
  String get sketchToolHexagon => 'Sechseck';

  @override
  String get sketchToolDoubleArrow => 'Doppelpfeil';

  @override
  String get sketchToolSpeechBubble => 'Sprechblase';

  @override
  String get sketchToolCheckmark => 'Häkchen';

  @override
  String get sketchToolText => 'Text';

  @override
  String get sketchPropStroke => 'Linie';

  @override
  String get sketchPropFill => 'Füllung';

  @override
  String get sketchPropWidth => 'Breite';

  @override
  String get sketchPropText => 'Text';

  @override
  String get sketchEmptyHint => 'Werkzeug wählen und loszeichnen';

  @override
  String get sketchGalleryEmpty => 'Noch keine Zeichnungen gespeichert.';

  @override
  String sketchElementCount(int count) {
    return '$count Elemente';
  }

  @override
  String get sketchTextTitle => 'Text hinzufügen';

  @override
  String get sketchTextHint => 'Text eingeben…';

  @override
  String get sketchSaveTitle => 'Zeichnung speichern';

  @override
  String get sketchSaveHint => 'Name der Zeichnung';

  @override
  String sketchDefaultName(String date) {
    return 'Zeichnung $date';
  }

  @override
  String get sketchSaved => 'Zeichnung gespeichert';

  @override
  String get sketchNothingToExport => 'Noch nichts zu zeichnen';

  @override
  String get sketchExportTitle => 'Bild exportieren';

  @override
  String get sketchExportFormat => 'Format';

  @override
  String get sketchExportQuality => 'Qualität';

  @override
  String get sketchExportLossless =>
      'PNG ist verlustfrei — keine Qualitätseinstellung.';

  @override
  String get sketchExportResolution => 'Auflösung';

  @override
  String get sketchExportEstimatedSize => 'Geschätzte Größe';

  @override
  String get sketchCopied => 'In Zwischenablage kopiert';

  @override
  String get sketchDeleteTitle => 'Zeichnung löschen';

  @override
  String get sketchDeleteContent =>
      'Die gespeicherte Zeichnung wird endgültig entfernt.';

  @override
  String get sketchClearTitle => 'Leinwand leeren';

  @override
  String get sketchClearContent => 'Alles von der Leinwand entfernen?';

  @override
  String get sketchBackgroundTitle => 'Hintergrund';

  @override
  String get sketchBgCheckerboard => 'Schachbrett';

  @override
  String get sketchBgWhite => 'Weiß';

  @override
  String get sketchBgBlack => 'Schwarz';

  @override
  String get sketchMenuBackground => 'Hintergrund';

  @override
  String get sketchMenuResetView => 'Ansicht zurücksetzen';

  @override
  String get sketchUndo => 'Rückgängig';

  @override
  String get sketchRedo => 'Wiederholen';

  @override
  String get sketchToolShapes => 'Formen';

  @override
  String get sketchColorTitle => 'Farbe';

  @override
  String get sketchColorOpacity => 'Deckkraft';

  @override
  String get sketchDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get sketchDiscardMessage =>
      'Es gibt ungespeicherte Änderungen. Verwerfen?';

  @override
  String get sketchDiscard => 'Verwerfen';

  @override
  String get sketchKeepEditing => 'Weiter bearbeiten';

  @override
  String get sketchBringToFront => 'In den Vordergrund';

  @override
  String get sketchSendToBack => 'In den Hintergrund';

  @override
  String get sketchGroup => 'Gruppieren';

  @override
  String get sketchUngroup => 'Gruppierung aufheben';

  @override
  String get sketchResetRotation => 'Drehung zurücksetzen';

  @override
  String get sketchInsertImage => 'Bild einfügen';

  @override
  String get sketchPasteImage => 'Bild aus Zwischenablage';

  @override
  String get sketchNoClipboardImage => 'Kein Bild in der Zwischenablage';

  @override
  String get sketchPropBrush => 'Pinsel';

  @override
  String get sketchBrushNormal => 'Normal';

  @override
  String get sketchBrushShaky => 'Wackelig';

  @override
  String get sketchBrushNatural => 'Natürlich';

  @override
  String get sketchSelectBox => 'Rechteckauswahl';

  @override
  String get sketchSelectLasso => 'Lasso-Auswahl';

  @override
  String get sketchResetImageSize => 'Bildgröße zurücksetzen';

  @override
  String get sketchMenuInfo => 'Board-Info';

  @override
  String get sketchInfoTitle => 'Sketch-Board-Informationen';

  @override
  String get sketchInfoViewportSize => 'Viewport-Größe';

  @override
  String get sketchInfoContentBounds => 'Inhaltsabmessungen';

  @override
  String get sketchInfoTotalElements => 'Gesamte Elemente';

  @override
  String get sketchInfoZoomLevel => 'Zoom-Stufe';

  @override
  String get sketchInfoElementsBreakdown => 'Elemente-Aufteilung';

  @override
  String get sketchInfoPenElements => 'Stift-Elemente';

  @override
  String get sketchInfoShapeElements => 'Form-Elemente';

  @override
  String get sketchInfoTextElements => 'Text-Elemente';

  @override
  String get sketchInfoImageElements => 'Bild-Elemente';

  @override
  String get sketchInfoGroupElements => 'Gruppen-Elemente';

  @override
  String get sketchInfoViewOffset => 'Kameraposition';

  @override
  String get sketchInfoUnsavedChanges => 'Ungespeicherte Änderungen';

  @override
  String get toolNameUnitConverter => 'Einheitenumrechner';

  @override
  String get toolDescUnitConverter =>
      'Einheiten in vielen Kategorien umrechnen';

  @override
  String get ucFrom => 'Von';

  @override
  String get ucTo => 'Nach';

  @override
  String get ucSwap => 'Einheiten tauschen';

  @override
  String get ucCopyResult => 'Ergebnis kopieren';

  @override
  String get ucCopied => 'In Zwischenablage kopiert';

  @override
  String get ucValueHint => 'Wert eingeben';

  @override
  String get ucAllUnits => 'Alle Einheiten';

  @override
  String get ucCatLength => 'Länge';

  @override
  String get ucCatMass => 'Masse';

  @override
  String get ucCatTemperature => 'Temperatur';

  @override
  String get ucCatArea => 'Fläche';

  @override
  String get ucCatVolume => 'Volumen';

  @override
  String get ucCatSpeed => 'Geschwindigkeit';

  @override
  String get ucCatTime => 'Zeit';

  @override
  String get ucCatData => 'Daten';

  @override
  String get ucCatPressure => 'Druck';

  @override
  String get ucCatEnergy => 'Energie';

  @override
  String get ucCatPower => 'Leistung';

  @override
  String get ucCatAngle => 'Winkel';

  @override
  String get ucCatFrequency => 'Frequenz';

  @override
  String get ucCatDataRate => 'Datenrate';

  @override
  String get ucCatFuel => 'Verbrauch';

  @override
  String get ucuMeter => 'Meter';

  @override
  String get ucuKilometer => 'Kilometer';

  @override
  String get ucuCentimeter => 'Zentimeter';

  @override
  String get ucuMillimeter => 'Millimeter';

  @override
  String get ucuMile => 'Meile';

  @override
  String get ucuYard => 'Yard';

  @override
  String get ucuFoot => 'Fuß';

  @override
  String get ucuInch => 'Zoll';

  @override
  String get ucuKilogram => 'Kilogramm';

  @override
  String get ucuGram => 'Gramm';

  @override
  String get ucuMilligram => 'Milligramm';

  @override
  String get ucuMetricTon => 'Tonne';

  @override
  String get ucuPound => 'Pfund';

  @override
  String get ucuOunce => 'Unze';

  @override
  String get ucuStone => 'Stone';

  @override
  String get ucuUsTon => 'US-Tonne';

  @override
  String get ucuCelsius => 'Celsius';

  @override
  String get ucuFahrenheit => 'Fahrenheit';

  @override
  String get ucuKelvin => 'Kelvin';

  @override
  String get ucuRankine => 'Rankine';

  @override
  String get ucuSquareMeter => 'Quadratmeter';

  @override
  String get ucuSquareKilometer => 'Quadratkilometer';

  @override
  String get ucuSquareCentimeter => 'Quadratzentimeter';

  @override
  String get ucuHectare => 'Hektar';

  @override
  String get ucuSquareMile => 'Quadratmeile';

  @override
  String get ucuAcre => 'Acre';

  @override
  String get ucuSquareFoot => 'Quadratfuß';

  @override
  String get ucuLiter => 'Liter';

  @override
  String get ucuMilliliter => 'Milliliter';

  @override
  String get ucuCubicMeter => 'Kubikmeter';

  @override
  String get ucuGallonUs => 'Gallone (US)';

  @override
  String get ucuQuartUs => 'Quart (US)';

  @override
  String get ucuPintUs => 'Pint (US)';

  @override
  String get ucuCupUs => 'Tasse (US)';

  @override
  String get ucuFluidOunceUs => 'Flüssigunze (US)';

  @override
  String get ucuMeterPerSecond => 'Meter pro Sekunde';

  @override
  String get ucuKilometerPerHour => 'Kilometer pro Stunde';

  @override
  String get ucuMilePerHour => 'Meile pro Stunde';

  @override
  String get ucuFootPerSecond => 'Fuß pro Sekunde';

  @override
  String get ucuKnot => 'Knoten';

  @override
  String get ucuMach => 'Mach';

  @override
  String get ucuSecond => 'Sekunde';

  @override
  String get ucuMillisecond => 'Millisekunde';

  @override
  String get ucuMinute => 'Minute';

  @override
  String get ucuHour => 'Stunde';

  @override
  String get ucuDay => 'Tag';

  @override
  String get ucuWeek => 'Woche';

  @override
  String get ucuMonth => 'Monat';

  @override
  String get ucuYear => 'Jahr';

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
  String get ucuAtmosphere => 'Atmosphäre';

  @override
  String get ucuTorr => 'Torr';

  @override
  String get ucuPsi => 'Pound pro Quadratzoll';

  @override
  String get ucuMmhg => 'Millimeter Quecksilbersäule';

  @override
  String get ucuJoule => 'Joule';

  @override
  String get ucuKilojoule => 'Kilojoule';

  @override
  String get ucuCalorie => 'Kalorie';

  @override
  String get ucuKilocalorie => 'Kilokalorie';

  @override
  String get ucuWattHour => 'Wattstunde';

  @override
  String get ucuKilowattHour => 'Kilowattstunde';

  @override
  String get ucuElectronvolt => 'Elektronenvolt';

  @override
  String get ucuBtu => 'Britische Wärmeeinheit';

  @override
  String get ucuWatt => 'Watt';

  @override
  String get ucuKilowatt => 'Kilowatt';

  @override
  String get ucuMegawatt => 'Megawatt';

  @override
  String get ucuMilliwatt => 'Milliwatt';

  @override
  String get ucuHorsepower => 'Pferdestärke';

  @override
  String get ucuMetricHorsepower => 'Metrische Pferdestärke';

  @override
  String get ucuDegree => 'Grad';

  @override
  String get ucuRadian => 'Radiant';

  @override
  String get ucuGradian => 'Gon';

  @override
  String get ucuArcminute => 'Bogenminute';

  @override
  String get ucuArcsecond => 'Bogensekunde';

  @override
  String get ucuTurn => 'Umdrehung';

  @override
  String get ucuHertz => 'Hertz';

  @override
  String get ucuKilohertz => 'Kilohertz';

  @override
  String get ucuMegahertz => 'Megahertz';

  @override
  String get ucuGigahertz => 'Gigahertz';

  @override
  String get ucuRpm => 'Umdrehungen pro Minute';

  @override
  String get ucuBitPerSecond => 'Bit pro Sekunde';

  @override
  String get ucuKilobitPerSecond => 'Kilobit pro Sekunde';

  @override
  String get ucuMegabitPerSecond => 'Megabit pro Sekunde';

  @override
  String get ucuGigabitPerSecond => 'Gigabit pro Sekunde';

  @override
  String get ucuBytePerSecond => 'Byte pro Sekunde';

  @override
  String get ucuKilobytePerSecond => 'Kilobyte pro Sekunde';

  @override
  String get ucuMegabytePerSecond => 'Megabyte pro Sekunde';

  @override
  String get ucuGigabytePerSecond => 'Gigabyte pro Sekunde';

  @override
  String get ucuKmPerLiter => 'Kilometer pro Liter';

  @override
  String get ucuLiterPer100km => 'Liter pro 100 km';

  @override
  String get ucuMpgUs => 'Meilen pro Gallone (US)';

  @override
  String get ucuMpgUk => 'Meilen pro Gallone (UK)';

  @override
  String get focusBreathingBox => 'Box 4-4-4-4';

  @override
  String get focusBreathingRelax => 'Entspannung 4-7-8';

  @override
  String get focusBreathingCalm => 'Ruhe 5-5';

  @override
  String get focusBreathingInhale => 'Einatmen';

  @override
  String get focusBreathingHold => 'Anhalten';

  @override
  String get focusBreathingExhale => 'Ausatmen';

  @override
  String get focusReady => 'Bereit';

  @override
  String get hexEditorModified => 'MODIFIZIERT';

  @override
  String get sketchCopyFailed => 'In Zwischenablage kopieren fehlgeschlagen';

  @override
  String sketchExportLabelImage(String format) {
    return '$format-Bild';
  }

  @override
  String get sketchImageLabel => 'Bild';

  @override
  String get sigPngImage => 'PNG-Bild';

  @override
  String get sigSvgImage => 'SVG-Bild';

  @override
  String get sigCopyFailed => 'In Zwischenablage kopieren fehlgeschlagen';

  @override
  String get chatAiDocumentsLabel => 'Dokumente';

  @override
  String get toolNameCodeHighlight => 'Code Highlight & Edit';

  @override
  String get toolDescCodeHighlight =>
      'Syntax-Hervorhebung und Bearbeitung von Code-Dateien';

  @override
  String get codeHighlightPasteCode => 'Code einfügen';

  @override
  String get codeHighlightLoadFile => 'Datei laden';

  @override
  String get codeHighlightLanguage => 'Sprache';

  @override
  String get codeHighlightTheme => 'Design';

  @override
  String get codeHighlightEditorTitle => 'Code-Editor';

  @override
  String get codeHighlightEmptyText =>
      'Code einfügen oder eine Datei hierher ziehen, um zu beginnen';

  @override
  String codeHighlightFailedToLoad(String error) {
    return 'Code konnte nicht geladen werden: $error';
  }

  @override
  String get codeHighlightCopied => 'Code in die Zwischenablage kopiert';

  @override
  String codeHighlightFailedToCopy(String error) {
    return 'Fehler beim Kopieren des Codes: $error';
  }

  @override
  String get codeHighlightTypeLabel => 'Text- oder Quellcodedateien';

  @override
  String get codeHighlightOpenTitle => 'Codedatei öffnen';

  @override
  String get codeHighlightDropSubtitle =>
      'Datei hierher ziehen oder zum Auswählen klicken';

  @override
  String get codeHighlightOpenInViewer => 'Im Code-Highlighter öffnen';

  @override
  String get codeHighlightThemeLight => 'Helles Design';

  @override
  String get codeHighlightThemeDark => 'Dunkles Design';

  @override
  String get codeHighlightExportTitle => 'Export-Option';

  @override
  String get codeHighlightExportText => 'Als reine Textdatei exportieren';

  @override
  String get codeHighlightExportImage => 'Als farbiges Bild exportieren';

  @override
  String get codeHighlightSaveImage => 'Bild speichern';

  @override
  String get codeHighlightCopyImage => 'Bild kopieren';

  @override
  String get codeHighlightCopiedImage => 'Bild in die Zwischenablage kopiert';

  @override
  String codeHighlightFailedToCopyImage(String error) {
    return 'Fehler beim Kopieren des Bildes: $error';
  }

  @override
  String get codeHighlightFormat => 'Format';

  @override
  String codeHighlightFailedToSaveImage(String error) {
    return 'Fehler beim Speichern des Bildes: $error';
  }

  @override
  String get codeHighlightExportWarningTitle => 'Warnung: Großes Bild';

  @override
  String codeHighlightExportWarningMessage(int lines) {
    return 'Diese Datei enthält $lines Zeilen. Der Export sehr langer Codedateien als Bild schlägt möglicherweise aufgrund von Speicherbeschränkungen fehl oder der Text ist zu klein, um lesbar zu sein. Wir empfehlen stattdessen den Export als reine Textdatei.';
  }

  @override
  String get toolNameBluetoothScanner => 'Bluetooth-Scanner';

  @override
  String get toolDescBluetoothScanner =>
      'Scannen Sie nach nahegelegenen Bluetooth Low Energy Geräten und identifizieren Sie diese.';

  @override
  String get bleStartScan => 'Scan starten';

  @override
  String get bleStopScan => 'Stop';

  @override
  String get bleStartScanning =>
      'Starte Scan, um nahegelegene BLE-Geräte zu finden';

  @override
  String get bleNoDevicesFound => 'Keine Geräte gefunden';

  @override
  String get bleClearHistory => 'Verlauf löschen';

  @override
  String get bleFilterHighConfidence => 'Hohe Zuverlässigkeit';

  @override
  String get bleFilterBeacons => 'Beacons';

  @override
  String get bleFilterUnknown => 'Unbekannt';

  @override
  String get bleFilterRecent => 'Kürzlich';

  @override
  String get bleFilterStrongSignal => 'Starkes Signal';

  @override
  String get bleBluetoothOff => 'Bluetooth aus';

  @override
  String bleDeviceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte',
      one: '1 Gerät',
    );
    return '$_temp0';
  }

  @override
  String get bleCategoryAudio => 'Audio';

  @override
  String get bleCategoryWearables => 'Wearables';

  @override
  String get bleCategoryHealth => 'Gesundheit';

  @override
  String get bleCategoryFitness => 'Fitness';

  @override
  String get bleCategoryIoT => 'IoT';

  @override
  String get bleCategoryPhones => 'Telefone';

  @override
  String get bleCategoryComputers => 'Computer';

  @override
  String get bleCategoryInput => 'Eingabegeräte';

  @override
  String get bleCategoryGaming => 'Gaming';

  @override
  String get bleCategoryVehicle => 'Fahrzeuge';

  @override
  String get bleCategoryUnidentified => 'Nicht identifiziert';

  @override
  String get bleConfidenceMedium => 'Mittel';

  @override
  String get bleConfidenceLow => 'Niedrig';

  @override
  String get bleDetailConfidence => 'Zuverlässigkeit';

  @override
  String get bleDetailCategory => 'Kategorie';

  @override
  String get bleDetailType => 'Typ';

  @override
  String get bleDetailRole => 'Rolle';

  @override
  String get bleDetailRSSI => 'RSSI';

  @override
  String get bleDetailDistance => 'Entfernung';

  @override
  String get bleDetailManufacturer => 'Hersteller';

  @override
  String get bleDetailIdentifiedAs => 'Identifiziert als';

  @override
  String get bleDetailFirstSeen => 'Zuerst gesehen';

  @override
  String get bleDetailLastSeen => 'Zuletzt gesehen';

  @override
  String get bleDetailSightings => 'Sichtungen';

  @override
  String get bleDetailStrongestRSSI => 'Stärkste RSSI';

  @override
  String get bleDetailSensorData => 'Sensordaten';

  @override
  String get bleDetailTemperature => 'Temperatur';

  @override
  String get bleDetailHumidity => 'Luftfeuchtigkeit';

  @override
  String get bleDetailBattery => 'Batterie';

  @override
  String get bleDetailBeacons => 'Beacons';

  @override
  String get bleDetailServices => 'Dienste';

  @override
  String get bleDetailWhyIdentified => 'Grund für Identifizierung';

  @override
  String get bleDetailRawData => 'Rohdaten';

  @override
  String get bleTimeJustNow => 'Gerade eben';

  @override
  String bleTimeMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String bleTimeHoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String bleTimeDaysAgo(int days) {
    return 'vor $days Tagen';
  }

  @override
  String get toolNameStringTransformer => 'String-Transformer';

  @override
  String get toolDescStringTransformer =>
      'Konvertieren Sie Text zwischen verschiedenen Formaten: camelCase, snake_case, kebab-case, PascalCase, URL-Slugs, Base64, Hex und dekodieren Sie Werbe-URLs.';

  @override
  String get stringTransformerInputLabel => 'Eingabetext';

  @override
  String get stringTransformerOutputLabel => 'Ausgabetext';

  @override
  String get stringTransformerSelectTransform => 'Transformation auswählen';

  @override
  String stringTransformerCharsCount(int count) {
    return '$count Zeichen';
  }

  @override
  String get stringTransformerSwap => 'Eingabe/Ausgabe vertauschen';

  @override
  String get stringTransformerTypeCamel => 'camelCase';

  @override
  String get stringTransformerTypeSnake => 'snake_case';

  @override
  String get stringTransformerTypeKebab => 'kebab-case';

  @override
  String get stringTransformerTypePascal => 'PascalCase';

  @override
  String get stringTransformerTypeUrlSlug => 'URL-Slug';

  @override
  String get stringTransformerTypeBase64Encode => 'Base64 kodieren';

  @override
  String get stringTransformerTypeBase64Decode => 'Base64 dekodieren';

  @override
  String get stringTransformerTypeHexEncode => 'Hex kodieren';

  @override
  String get stringTransformerTypeHexDecode => 'Hex dekodieren';

  @override
  String get stringTransformerTypeAdUrlDecode => 'Werbe-URL dekodieren';

  @override
  String get stringTransformerPlaceholderInput =>
      'Text hier eingeben oder einfügen...';

  @override
  String get stringTransformerPlaceholderOutput =>
      'Das Ergebnis wird hier angezeigt...';

  @override
  String get stringTransformerCopied => 'In die Zwischenablage kopiert';

  @override
  String stringTransformerFailedToCopy(String error) {
    return 'Kopieren fehlgeschlagen: $error';
  }

  @override
  String stringTransformerInvalidInput(String message) {
    return 'Fehler: $message';
  }

  @override
  String get stringTransformerNoEmbeddedUrl =>
      'Keine eingebettete URL erkannt.';

  @override
  String get toolNameTreadmillControl => 'Laufband-Steuerung';

  @override
  String get toolDescTreadmillControl =>
      'Steuere dein Laufband und überwache deine Herzfrequenz über Bluetooth';

  @override
  String get speedLabel => 'Geschwindigkeit';

  @override
  String get inclineLabel => 'Steigung';

  @override
  String get hrLabel => 'Herzfrequenz';

  @override
  String get elapsedTime => 'Dauer';

  @override
  String get distance => 'Distanz';

  @override
  String get calories => 'Kalorien';

  @override
  String get steps => 'Schritte';

  @override
  String get historyTitle => 'Trainingsverlauf';

  @override
  String get workoutStart => 'Start';

  @override
  String get workoutPause => 'Pause';

  @override
  String get workoutResume => 'Fortsetzen';

  @override
  String get workoutStop => 'Stopp';

  @override
  String get importHistory => 'Workouts importieren';

  @override
  String get exportHistory => 'Workouts exportieren';

  @override
  String get treadmillHistorySync => 'Jetzt synchronisieren';

  @override
  String get treadmillHistorySyncDisabled =>
      'Synchronisierung ist nicht aktiviert. Aktiviere sie in den Einstellungen.';

  @override
  String treadmillHistorySyncSuccess(int pushed, int pulled) {
    return 'Synchronisiert: $pushed gesendet, $pulled empfangen';
  }

  @override
  String treadmillHistorySyncFailed(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get treadmillConnectDevices => 'Geräte verbinden';

  @override
  String get treadmillBadgeTreadmill => 'Laufband';

  @override
  String get treadmillStatusConnected => 'Verbunden';

  @override
  String get treadmillStatusConnecting => 'Verbindet…';

  @override
  String get treadmillStatusDisconnected => 'Getrennt';

  @override
  String get treadmillSessionRunningTitle => 'Training läuft noch';

  @override
  String get treadmillSessionRunningMessage =>
      'Wenn du diese Seite verlässt, wird im Hintergrund weiter aufgezeichnet - die Einheit wird automatisch gesichert und lässt sich auch nach einem Schließen der App wiederherstellen. Beende sie jetzt, um sie im Verlauf abzulegen.';

  @override
  String get treadmillKeepRecording => 'Verlassen, weiter aufzeichnen';

  @override
  String get treadmillStopAndSave => 'Beenden und speichern';

  @override
  String get treadmillRecoveredTitle => 'Unvollständiges Training gefunden';

  @override
  String treadmillRecoveredMessage(String duration, String distance) {
    return 'Ein Training über $duration mit $distance km wurde noch aufgezeichnet, als die App geschlossen wurde.';
  }

  @override
  String get treadmillRecoveredResume => 'Fortsetzen';

  @override
  String get treadmillRecoveredSave => 'Im Verlauf speichern';

  @override
  String get treadmillRecoveredDiscard => 'Verwerfen';

  @override
  String get treadmillRecoveredSaved => 'Training im Verlauf gespeichert';

  @override
  String get treadmillPublishNow => 'Jetzt senden';

  @override
  String get treadmillPublishNowSubtitle =>
      'Workouts gehen nach dem Ende, bei einer manuellen Synchronisierung und beim Öffnen des Gesundheits-Dashboards an Health Connect, höchstens alle fünf Minuten.';

  @override
  String treadmillPublishDone(int count) {
    return '$count Workout(s) an Health Connect gesendet';
  }

  @override
  String get treadmillPublishNothing => 'Health Connect ist bereits aktuell';

  @override
  String treadmillPublishFailed(int count) {
    return '$count Workout(s) konnten nicht an Health Connect gesendet werden';
  }

  @override
  String get treadmillPublishNoPermission =>
      'Health Connect hat keinen Schreibzugriff erteilt';

  @override
  String get treadmillPublishThrottled =>
      'Gerade erst gesendet — nichts Neues vorhanden';

  @override
  String get treadmillPublishDisabled =>
      'Das Senden an Health Connect ist ausgeschaltet';

  @override
  String get treadmillPublishUnsupported =>
      'Health Connect gibt es nur unter Android';

  @override
  String get treadmillRemoveFromHealthConnect =>
      'Workouts aus Health Connect entfernen';

  @override
  String get treadmillRemoveFromHealthConnectSubtitle =>
      'Löscht alles, was diese App dort geschrieben hat, und sendet es beim nächsten Lauf erneut.';

  @override
  String get treadmillRemoveFromHealthConnectConfirm =>
      'Alle Laufband-Einträge, die ToolLab in Health Connect geschrieben hat, werden gelöscht. Einträge anderer Apps bleiben unberührt. Ausnahme sind Distanz-Einträge: Health Connect bietet hier keine Möglichkeit, sie zu löschen, sie werden beim nächsten Senden überschrieben. Dein lokaler Verlauf bleibt erhalten und wird beim nächsten Lauf erneut gesendet.';

  @override
  String get treadmillRemoveFromHealthConnectAction => 'Löschen';

  @override
  String treadmillRemoveFromHealthConnectDone(int count) {
    return 'Entfernt — $count Workout(s) werden erneut gesendet';
  }

  @override
  String get treadmillRemoveFromHealthConnectFailed =>
      'Das Entfernen der Health-Connect-Daten ist fehlgeschlagen';

  @override
  String get treadmillHistoryDashboard => 'Dashboard';

  @override
  String get treadmillHistoryWorkouts => 'Workouts';

  @override
  String get treadmillHistoryEmpty => 'Noch keine Workouts gespeichert';

  @override
  String get treadmillHistoryOverview => 'Deine Laufgeschichte';

  @override
  String get treadmillHistoryOverviewSubtitle =>
      'Alle aufgezeichneten Workouts an einem Ort.';

  @override
  String get treadmillHistoryLastSevenDays => 'Letzte 7 Tage';

  @override
  String get treadmillHistoryDistanceLastSevenDays =>
      'Distanz in den letzten 7 Tagen';

  @override
  String get treadmillHistoryDistanceChartSubtitle =>
      'Tagesdistanz mit einem Sieben-Tage-Trend';

  @override
  String get treadmillHistoryTotalDistance => 'Gesamtdistanz';

  @override
  String get treadmillHistoryTotalDuration => 'Gesamtdauer';

  @override
  String get treadmillHistoryTotalCalories => 'Kalorien insgesamt';

  @override
  String get treadmillHistoryAverageSpeed => 'Durchschnittsgeschwindigkeit';

  @override
  String get treadmillHistoryWorkoutCount => 'Workouts insgesamt';

  @override
  String get treadmillHistoryScreenshot => 'Dashboard-Screenshot';

  @override
  String get treadmillHistorySaveScreenshot => 'Screenshot speichern';

  @override
  String get treadmillHistoryShareScreenshot => 'Screenshot teilen';

  @override
  String get treadmillHistoryScreenshotFailed =>
      'Dashboard-Screenshot konnte nicht erstellt werden';

  @override
  String get treadmillHistoryGenerateReport => 'PDF-Bericht erstellen';

  @override
  String get treadmillHistoryReportTitle => 'Laufband-Trainingsbericht';

  @override
  String get treadmillHistoryReportGenerated => 'Erstellt';

  @override
  String get treadmillHistoryReportDate => 'Datum';

  @override
  String get treadmillHistoryReportFailed =>
      'Trainingsbericht konnte nicht erstellt werden';

  @override
  String get treadmillHistoryTotalWorkouts => 'Workouts insgesamt';

  @override
  String get treadmillHistoryLongestDuration => 'Längste Dauer';

  @override
  String get treadmillHistoryMostCalories => 'Meiste Kalorien';

  @override
  String get treadmillHistoryMostSteps => 'Meiste Schritte';

  @override
  String get treadmillHistoryHeartRateLastSevenDays =>
      'Durchschnittliche Herzfrequenz der letzten 7 Tage';

  @override
  String get treadmillHistoryAllTime => 'Alle Zeiten';

  @override
  String get treadmillHistoryPersonalBests => 'Persönliche Bestleistungen';

  @override
  String get treadmillHistoryLongestRun => 'Längster Lauf';

  @override
  String get treadmillHistoryTopSpeed => 'Höchstgeschwindigkeit';

  @override
  String get treadmillHistoryAverage => 'Durchschnitt';

  @override
  String get treadmillHistoryAverageHr => 'Durchschn. HF';

  @override
  String get treadmillHistoryHeartRate => 'Herzfrequenz';

  @override
  String get treadmillHistoryHeartRateSubtitle =>
      'Trainingsintensität aller Zeiten mit einem Sieben-Tage-Trend darunter';

  @override
  String get treadmillHistoryRestingAverage => 'Workout-Durchschnitt';

  @override
  String get treadmillHistoryPeakHeartRate => 'Höchster Wert';

  @override
  String get treadmillHistoryImportNoNewWorkouts =>
      'Alle Workouts aus diesem Backup sind bereits gespeichert';

  @override
  String treadmillHistoryImportSuccess(int count) {
    return '$count Workouts erfolgreich importiert';
  }

  @override
  String get treadmillDetailsTitle => 'Trainingsdetails';

  @override
  String get treadmillScreenshotCopy => 'In Zwischenablage kopieren';

  @override
  String get treadmillScreenshotCopied =>
      'Screenshot wurde in die Zwischenablage kopiert';

  @override
  String get treadmillScreenshotCopyFailed =>
      'Screenshot konnte nicht in die Zwischenablage kopiert werden';

  @override
  String get treadmillDetailsScreenshot => 'Trainings-Screenshot';

  @override
  String get treadmillDetailsScreenshotFailed =>
      'Trainings-Screenshot konnte nicht erstellt werden';

  @override
  String get treadmillDetailsDuration => 'Dauer';

  @override
  String get treadmillDetailsPaceUnit => 'min/km';

  @override
  String get treadmillDetailsAvgSpeed => 'Ø Geschwindigkeit';

  @override
  String get treadmillDetailsMaxSpeed => 'Max. Geschwindigkeit';

  @override
  String get treadmillDetailsAvgHr => 'Ø Herzfrequenz';

  @override
  String get treadmillDetailsMaxHr => 'Max. Herzfrequenz';

  @override
  String get treadmillDetailsMinHr => 'Min. Herzfrequenz';

  @override
  String get treadmillDetailsCalories => 'Kalorien';

  @override
  String get treadmillDetailsSteps => 'Schritte';

  @override
  String get treadmillDetailsAvgIncline => 'Ø Steigung';

  @override
  String get treadmillDetailsMaxIncline => 'Max. Steigung';

  @override
  String get treadmillDetailsSpeed => 'Geschwindigkeit';

  @override
  String get treadmillDetailsChart => 'Geschwindigkeit & Herzfrequenz';

  @override
  String get treadmillDetailsIncline => 'Steigung';

  @override
  String get treadmillDetailsZones => 'Herzfrequenzzonen';

  @override
  String get treadmillDetailsZone1 => 'Erholung';

  @override
  String get treadmillDetailsZone2 => 'Leicht';

  @override
  String get treadmillDetailsZone3 => 'Aerob';

  @override
  String get treadmillDetailsZone4 => 'Schwelle';

  @override
  String get treadmillDetailsZone5 => 'Maximum';

  @override
  String get treadmillDetailsSplits => 'Kilometer-Splits';

  @override
  String get treadmillDetailsSplitKm => 'km';

  @override
  String get treadmillDetailsSplitTime => 'Zeit';

  @override
  String get treadmillDetailsSplitPace => 'Pace';

  @override
  String get treadmillDetailsSplitHr => 'HF';

  @override
  String get treadmillDetailsNoSamples =>
      'Für dieses Training wurden keine Detaildaten aufgezeichnet';

  @override
  String get toolNameAudioLab => 'Audio Lab';

  @override
  String get toolDescAudioLab =>
      'Audio-Signale lokalisieren, maskieren, analysieren und generieren';

  @override
  String get sfTitleFinder => 'Finder';

  @override
  String get sfTitleCounter => 'Gegen';

  @override
  String get sfTitleGenerator => 'Generator';

  @override
  String get sfModeTracker => 'Orten';

  @override
  String get sfModeCounter => 'Gegenschall';

  @override
  String get sfModeGenerator => 'Generator';

  @override
  String get sfStop => 'Stopp';

  @override
  String get sfPlaybackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get sfPlayTone => 'Ton abspielen';

  @override
  String get sfPlayCounter => 'Gegenton abspielen';

  @override
  String get sfMicDeniedTitle => 'Mikrofonberechtigung nötig';

  @override
  String get sfMicDeniedBody =>
      'Erlaube den Mikrofonzugriff, um Raumgeräusche zu orten und zu analysieren.';

  @override
  String get sfMicUnavailableTitle => 'Mikrofonaufnahme nicht verfügbar';

  @override
  String get sfMicUnavailableBody =>
      'Live-Mikrofonanalyse wird auf dieser Plattform nicht unterstützt. Der Frequenzgenerator funktioniert weiterhin.';

  @override
  String get sfGrantPermission => 'Zugriff erlauben';

  @override
  String get sfOpenGenerator => 'Generator öffnen';

  @override
  String get sfTrackerTitle => 'Quelle orten';

  @override
  String get sfLevel => 'Pegel';

  @override
  String get sfDominant => 'Dominant';

  @override
  String get sfPeakHold => 'Spitze';

  @override
  String get sfGuidanceHotter => 'Wärmer – näher an der Quelle';

  @override
  String get sfGuidanceColder => 'Kälter – du entfernst dich';

  @override
  String get sfGuidanceSteady => 'Konstant – bewege dich für neue Werte';

  @override
  String get sfGuidanceSilent => 'Zu leise – kein klares Geräusch erkannt';

  @override
  String get sfSetReference => 'Punkt merken';

  @override
  String get sfClearReference => 'Löschen';

  @override
  String get sfResetPeak => 'Spitze zurücksetzen';

  @override
  String get sfVsReference => 'ggü. Merkpunkt';

  @override
  String get sfSpectrum => 'Spektrum';

  @override
  String get sfCounterTitle => 'Gegen-/Maskierton';

  @override
  String get sfCounterDisclaimer =>
      'Ein Handylautsprecher kann Raumlärm nicht wirklich auslöschen. Dies spielt einen passenden Ton (optional phaseninvertiert) plus optionales Maskierrauschen, um das Geräusch weniger auffällig zu machen.';

  @override
  String get sfDetected => 'Erkannt';

  @override
  String get sfUseDetected => 'Übernehmen';

  @override
  String get sfCounterMicOff =>
      'Mikrofonanalyse ist aus – stelle die Zielfrequenz unten manuell ein.';

  @override
  String get sfTargetFrequency => 'Zielfrequenz';

  @override
  String get sfWaveform => 'Wellenform';

  @override
  String get sfPhase => 'Phase';

  @override
  String get sfInvertPhase => 'Phase invertieren (180°)';

  @override
  String get sfMaskNoise => 'Maskierrauschen';

  @override
  String get sfVolume => 'Lautstärke';

  @override
  String get sfGeneratorTitle => 'Frequenzgenerator';

  @override
  String get sfGeneratorHint =>
      'Wähle Frequenz und Wellenform, um einen reinen Testton zu erzeugen.';

  @override
  String get sfTitleDoppler => 'Doppler';

  @override
  String get sfModeDoppler => 'Doppler-Analyse';

  @override
  String get sfDopplerTitle => 'Doppler-Effekt-Analyse';

  @override
  String get sfDopplerExplanation =>
      'Nimm ein vorbeifahrendes Geräusch (wie eine Autohupe oder Sirene) auf, um Geschwindigkeit, Frequenz und Abstand zu schätzen, oder lade einen zuvor gespeicherten WAV-Audioclip.';

  @override
  String get sfDopplerLoadClip => 'WAV-Clip laden';

  @override
  String get sfDopplerVelocity => 'Geschwindigkeit';

  @override
  String get sfDopplerDistance => 'Kürzester Abstand';

  @override
  String get sfDopplerSourceFreq => 'Quellfrequenz';

  @override
  String get sfDopplerInflection => 'Wendepunkt (Zeit)';

  @override
  String get sfDopplerTemp => 'Lufttemperatur';

  @override
  String get sfDopplerSpeedOfSound => 'Schallgeschwindigkeit';

  @override
  String get sfDopplerParameters => 'Modell-Parameter';

  @override
  String get sfDopplerStatusNoData =>
      'Noch kein Audioclip aufgenommen. Starte die Aufnahme oben oder lade eine Demo.';

  @override
  String get sfDopplerStatusAnalyzing => 'Analysiere Audioclip...';

  @override
  String get sfDopplerStatusSuccess =>
      'Analyse abgeschlossen. Passe die Schieberegler an, um das theoretische Modell (durchgezogene Linie) mit den gemessenen Frequenzen (lila Punkte) in Deckung zu bringen.';

  @override
  String get sfDopplerGraphTitle => 'Frequenz über Zeit';

  @override
  String get sfDopplerInfoTitle => 'Doppler-Grafik verstehen';

  @override
  String get sfDopplerInfoContent =>
      '• X-Achse (Horizontal): Zeit in Sekunden.\n• Y-Achse (Vertikal): Frequenz in Hertz (Hz).\n• Punkte: Erkannte Spitzenfrequenzen der Aufnahme.\n• Linie: Theoretische Kurve des Doppler-Modells.\n• Vertikale Linie (t₀): Zeitpunkt des geringsten Abstands.\n\nZiel: Passe die Parameter so an, dass die Linie mit den Punkten übereinstimmt.';

  @override
  String get sfWaveSine => 'Sinus';

  @override
  String get sfWaveSquare => 'Rechteck';

  @override
  String get sfWaveTriangle => 'Dreieck';

  @override
  String get sfWaveSawtooth => 'Sägezahn';

  @override
  String get sfToneNotificationTitle => 'Ton aktiv';

  @override
  String get sfToneNotificationText => 'ToolLab erzeugt einen Ton';

  @override
  String get sfSleepNotificationTitle => 'Schlaf-Soundrekorder';

  @override
  String get sfSleepNotificationText => 'Nimmt Schlafgeräusche auf';

  @override
  String get sfSleepRecorderTitle => 'Schlafgeräusch-Recorder';

  @override
  String get sfSleepRecorderIntro =>
      'Speichert nur Abschnitte mit Geräuschen und verwirft Stille, um Platz zu sparen. Lege das Handy neben das Bett, schließe das Ladegerät an und schalte dann den Bildschirm aus.';

  @override
  String get sfSleepMicUnavailable => 'Mikrofon nicht verfügbar.';

  @override
  String get sfSleepStartFailed => 'Aufnahme konnte nicht gestartet werden.';

  @override
  String sfSleepLiveActive(Object db, Object last) {
    return 'Live: $db dB · Letztes Geräusch: $last';
  }

  @override
  String sfSleepLiveIdle(Object db) {
    return 'Bereit · Live-Pegel $db dB';
  }

  @override
  String get sfSleepNone => 'keins';

  @override
  String get sfSleepDurationLabel => 'Dauer:';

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
  String get sfSleepTimerCustom => 'Eigene…';

  @override
  String get sfSleepTimerCustomTitle => 'Aufnahmedauer';

  @override
  String get sfSleepTimerHoursLabel => 'Stunden';

  @override
  String get sfSleepTimerMinutesLabel => 'Minuten';

  @override
  String sfSleepEndsAt(Object time) {
    return 'Endet um $time';
  }

  @override
  String get sfSleepGraceLabel => 'Vorlaufzeit:';

  @override
  String get sfSleepGraceOff => 'Keine';

  @override
  String get sfSleepGraceHint =>
      'Die Aufnahme beginnt erst nach der Vorlaufzeit, damit die Geräusche beim Einschlafen nicht aufgenommen werden.';

  @override
  String sfSleepGraceCountdown(Object at, Object time) {
    return 'Aufnahme beginnt in $time (um $at)';
  }

  @override
  String get sfSleepGraceSkip => 'Jetzt aufnehmen';

  @override
  String get sfSleepChunkLabel => 'Chunk-Länge:';

  @override
  String sfSleepChunkSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get sfSleepChunkHint =>
      'Kürzere Chunks verorten Geräusche genauer; längere erzeugen weniger Dateien.';

  @override
  String sfSleepNotificationWaiting(Object time) {
    return 'Aufnahme beginnt um $time';
  }

  @override
  String get sfSleepFinishing => 'Sitzung wird gespeichert und synchronisiert…';

  @override
  String sfSleepThresholdLabel(Object amp, Object db) {
    return 'Schwelle: $db dB ($amp)';
  }

  @override
  String sfSleepLastPeak(Object amp, Object db) {
    return 'Spitze letzter Abschnitt: $db dB ($amp)';
  }

  @override
  String sfSleepPeakVsThreshold(Object peak, Object threshold) {
    return 'Spitze letzter Abschnitt: $peak (Schwelle $threshold)';
  }

  @override
  String get sfSleepCalibrate => 'Auf Umgebungsgeräusch kalibrieren';

  @override
  String get sfSleepAdaptive => 'Adaptive Schwelle';

  @override
  String get sfSleepCaptureNote =>
      'Rauschunterdrückung, Echounterdrückung und automatische Verstärkung sind bei der Aufnahme deaktiviert.';

  @override
  String get sfSleepStart => 'Schlafaufnahme starten';

  @override
  String get sfSleepViewSessions => 'Sitzungen anzeigen';

  @override
  String sfSleepElapsed(Object time) {
    return 'Aufnahme… seit $time';
  }

  @override
  String sfSleepSavedChunks(int count) {
    return 'Gespeicherte Abschnitte: $count';
  }

  @override
  String get sfSleepCatSnore => 'Schnarchen';

  @override
  String get sfSleepCatSpeech => 'Sprechen';

  @override
  String get sfSleepCatCough => 'Husten';

  @override
  String get sfSleepCatImpulse => 'Klopfen / Schlag';

  @override
  String get sfSleepCatMovement => 'Bewegung / Rascheln';

  @override
  String get sfSleepCatSteady => 'Gleichmäßiges Rauschen';

  @override
  String get sfSleepCatOther => 'Sonstiges';

  @override
  String get sfSleepCatUnanalyzed => 'Nicht analysiert';

  @override
  String get sfSleepSessionsTitle => 'Schlafsitzungen';

  @override
  String get sfSleepNoSessions => 'Noch keine Sitzungen.';

  @override
  String get sfSleepSync => 'Sitzungen synchronisieren';

  @override
  String sfSleepSyncedResult(Object pulled, Object pushed) {
    return 'Synchronisiert: $pulled geladen, $pushed hochgeladen';
  }

  @override
  String sfSleepSyncFailed(Object error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get sfSleepOverviewTitle => 'Übersicht';

  @override
  String sfSleepOverviewSessions(Object count) {
    return 'Sitzungen: $count';
  }

  @override
  String get sfSleepStorage => 'Speicher';

  @override
  String sfSleepStorageDetail(Object json, Object wav) {
    return 'Audio (WAV) $wav · Metadaten (JSON) $json';
  }

  @override
  String get sfSleepTrendTitle => 'Abschnitte pro Nacht';

  @override
  String sfSleepSessionSubtitle(Object chunks, Object duration, Object size) {
    return '$chunks Abschnitte · $duration · $size';
  }

  @override
  String get sfSleepDuration => 'Dauer';

  @override
  String get sfSleepRecorded => 'Aufgenommen';

  @override
  String get sfSleepChunks => 'Abschnitte';

  @override
  String get sfSleepLoudest => 'Am lautesten';

  @override
  String get sfSleepAverage => 'Durchschnitt';

  @override
  String get sfSleepFirstEvent => 'Erstes Geräusch';

  @override
  String get sfSleepLastEvent => 'Letztes Geräusch';

  @override
  String get sfSleepAudioData => 'Audio (WAV)';

  @override
  String get sfSleepJsonData => 'Metadaten (JSON)';

  @override
  String get sfSleepTotalData => 'Gesamtgröße';

  @override
  String sfSleepAnalyzing(Object percent) {
    return 'Analysiere Abschnitte… $percent %';
  }

  @override
  String get sfSleepAnalysisHint => 'Abschnitte sind noch nicht klassifiziert.';

  @override
  String get sfSleepAnalyze => 'Abschnitte analysieren';

  @override
  String get sfSleepReanalyze => 'Neu analysieren';

  @override
  String get sfSleepSoundsTitle => 'Geräusche (zum Filtern tippen)';

  @override
  String sfSleepAllSounds(Object count) {
    return 'Alle $count';
  }

  @override
  String get sfSleepThresholdShort => 'Schw.';

  @override
  String sfSleepPlayAll(Object count) {
    return 'Alle abspielen ($count)';
  }

  @override
  String get sfSleepPrevChunk => 'Vorheriger Abschnitt';

  @override
  String get sfSleepNextChunk => 'Nächster Abschnitt';

  @override
  String get sfSleepResume => 'Fortsetzen';

  @override
  String get sfSleepPause => 'Pause';

  @override
  String get sfSleepStopPlayback => 'Stopp';

  @override
  String sfSleepPlaybackStatus(Object index, Object time, Object total) {
    return '$index/$total · $time';
  }

  @override
  String get sfSleepSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get sfSleepPlaybackGain => 'Wiedergabe verstärken';

  @override
  String sfSleepGainValue(String gain) {
    return '$gain× Verstärkung';
  }

  @override
  String get sfSleepSkipQuiet => 'Leises überspringen';

  @override
  String get sfSleepAnnotate => 'Notiz';

  @override
  String get sfSleepPeak => 'Spitze';

  @override
  String get sfSleepActive => 'Aktiv';

  @override
  String get sfSleepBursts => 'Ausbrüche';

  @override
  String get sfSleepFloor => 'Grundrauschen';

  @override
  String get sfSleepMixed => 'gemischte Laute';

  @override
  String sfSleepMixShare(int percent) {
    return 'Hauptgeräusch $percent % der Zeit';
  }

  @override
  String get sfSleepDominant => 'Dominant';

  @override
  String sfSleepRhythm(Object seconds) {
    return 'Rhythmus $seconds s';
  }

  @override
  String sfSleepConfidence(Object percent) {
    return '$percent % Übereinstimmung';
  }

  @override
  String sfSleepChunkOf(Object index, Object total) {
    return 'Abschnitt $index von $total';
  }

  @override
  String get sfSleepFileMissing =>
      'Audio ist noch nicht auf diesem Gerät. Zum Herunterladen synchronisieren.';

  @override
  String get sfSleepPlayChunk => 'Abschnitt abspielen';

  @override
  String get sfSleepPlayFromHere => 'Ab hier abspielen';

  @override
  String get sfSleepSaveChunk => 'WAV speichern';

  @override
  String sfSleepChunkList(Object count) {
    return 'Abschnitte ($count)';
  }

  @override
  String sfSleepShowMore(Object count) {
    return '$count weitere anzeigen';
  }

  @override
  String get sfSleepLoadStages => 'Schlafphasen laden';

  @override
  String get sfSleepNoStages => 'Keine Schlafphasen gefunden.';

  @override
  String get sfSleepTrim => 'Kürzen';

  @override
  String get sfSleepTrimTitle => 'Sitzung kürzen';

  @override
  String get sfSleepTrimHint =>
      'Start- und Endmarker ziehen. Alles außerhalb wird aus der Sitzung entfernt, inklusive Audio, hier und auf dem Server.';

  @override
  String get sfSleepTrimStart => 'Beginn';

  @override
  String get sfSleepTrimEnd => 'Ende';

  @override
  String get sfSleepTrimEarlier => '1 Minute früher';

  @override
  String get sfSleepTrimLater => '1 Minute später';

  @override
  String get sfSleepTrimKept => 'Behalten';

  @override
  String get sfSleepTrimRemovedChunks => 'Entfernte Abschnitte';

  @override
  String get sfSleepTrimFreed => 'Freigegeben';

  @override
  String get sfSleepTrimAuto => 'Aus Schlafphasen';

  @override
  String sfSleepTrimConfirmBody(int count, String start, String end) {
    return 'Nur $start – $end behalten und $count Abschnitte außerhalb löschen? Das kann nicht rückgängig gemacht werden; synchronisierte Kopien werden bei der nächsten Synchronisierung entfernt.';
  }

  @override
  String get sfSleepTrimDone => 'Sitzung gekürzt';

  @override
  String get sfSleepTrimFailed =>
      'Die Sitzung kann während Aufnahme, Analyse oder Komprimierung nicht gekürzt werden.';

  @override
  String get sfSleepExportReport => 'Bericht exportieren';

  @override
  String get sfSleepPdfReport => 'PDF-Bericht';

  @override
  String get sfSleepPdfFailed =>
      'Der PDF-Bericht konnte nicht erstellt werden.';

  @override
  String get sfSleepPdfTitle => 'Schlafgeräusch-Bericht';

  @override
  String get sfSleepPdfTimeline => 'Verlauf der Nacht';

  @override
  String get sfSleepPdfSummary => 'Zusammenfassung';

  @override
  String get sfSleepPdfCategories => 'Geräuschkategorien';

  @override
  String get sfSleepPdfStages => 'Schlafphasen';

  @override
  String get sfSleepPdfEvents => 'Alle Geräuschereignisse';

  @override
  String get sfSleepPdfColTime => 'Zeit';

  @override
  String get sfSleepPdfColCategory => 'Kategorie';

  @override
  String get sfSleepPdfColConfidence => 'Sicherheit';

  @override
  String get sfSleepPdfColPeak => 'Spitze';

  @override
  String get sfSleepPdfColStage => 'Schlafphase';

  @override
  String get sfSleepPdfColNote => 'Notiz';

  @override
  String get sfSleepPdfColCount => 'Ereignisse';

  @override
  String get sfSleepPdfColShare => 'Anteil';

  @override
  String get sfSleepPdfColDuration => 'Dauer';

  @override
  String sfSleepPdfSummaryEvents(int count, String duration, String recorded) {
    return '$count Geräuschereignisse in $duration Aufnahme ($recorded Audio gespeichert).';
  }

  @override
  String sfSleepPdfSummaryTop(String category, int count, int share) {
    return 'Am häufigsten: $category ($count×, $share %).';
  }

  @override
  String sfSleepPdfSummaryLoudest(String time, String db, String category) {
    return 'Am lautesten um $time: $db dB ($category).';
  }

  @override
  String sfSleepPdfSummaryStages(String duration, String stage, int count) {
    return 'Health-Schlafphasen decken $duration ab; die meisten Geräusche fielen in $stage ($count).';
  }

  @override
  String sfSleepPdfSummaryTime(String category, String duration, int share) {
    return 'Größter Anteil: $category ($duration, $share % aller Geräusche).';
  }

  @override
  String get sfSleepPdfNoStages =>
      'Für diese Nacht wurden keine Health-Schlafphasen gefunden.';

  @override
  String get sfSleepPdfNoEvents =>
      'In dieser Nacht hat kein Geräusch die Aufnahmeschwelle überschritten.';

  @override
  String get sfSleepPdfDisclaimer =>
      'Die Geräuschkategorien stammen aus einer Heuristik auf dem Gerät, nicht aus einem trainierten Modell, und sind keine medizinische Diagnose.';

  @override
  String sfSleepPdfPage(int page, int pages) {
    return 'Seite $page von $pages';
  }

  @override
  String get sfSleepDeleteTitle => 'Sitzung löschen?';

  @override
  String get sfSleepCompress => 'Audio komprimieren';

  @override
  String get sfSleepCompressAll => 'Alle Audiodateien komprimieren';

  @override
  String get sfSleepCompressing => 'Komprimieren…';

  @override
  String get sfSleepCompressTitle => 'Diese Sitzung komprimieren?';

  @override
  String get sfSleepCompressAllTitle => 'Alle Sitzungen komprimieren?';

  @override
  String get sfSleepCompressBody =>
      'WAV-Abschnitte verlustfrei in FLAC umwandeln. Die WAV-Originale bleiben erhalten, bis die Synchronisierung die Ersatzdateien bestätigt. Aktualisiere vor der Synchronisierung deine anderen Geräte; ältere Versionen können diese Abschnitte nicht lesen. Schlafsitzungen können mit anderen Builds auf diesem Gerät geteilt werden.';

  @override
  String sfSleepCompressed(int count) {
    return '$count Abschnitte komprimiert. Die Originaldateien bleiben erhalten, bis eine spätere Synchronisierung sie überprüft.';
  }

  @override
  String get sfSleepCompressNone =>
      'Keine Abschnitte komprimiert. Sie werden möglicherweise nicht unterstützt, fehlen oder sind bereits kleiner als FLAC.';

  @override
  String get sfSleepCompressFailed =>
      'Diese Sitzung konnte nicht komprimiert werden.';

  @override
  String get sfSleepKeepAudio => 'Audio auf dem Gerät behalten';

  @override
  String sfSleepKeepDays(int days) {
    return '$days Tage';
  }

  @override
  String get sfSleepKeepForever => 'Immer';

  @override
  String get sfSleepKeepHint =>
      'Ältere Sitzungen behalten ihr Audio nur auf dem Sync-Server und laden es beim Abspielen. Das Löschen einer Sitzung entfernt sie überall.';

  @override
  String sfSleepCloudChunks(int count) {
    return '$count Abschnitte nur auf dem Server';
  }

  @override
  String get sfSleepInCloud => 'Auf dem Server';

  @override
  String get sfSleepCloudUnavailable =>
      'Dieses Audio liegt auf dem Sync-Server und konnte nicht geladen werden.';

  @override
  String sfSleepDeleteBody(Object count) {
    return 'Diese Sitzung und ihre $count Abschnitte löschen? Synchronisierte Kopien werden bei der nächsten Synchronisierung entfernt.';
  }

  @override
  String get sfMicDefault => 'Standardmikrofon';

  @override
  String get sfRefreshMics => 'Mikrofone neu suchen';

  @override
  String get sfMicGain => 'Mikrofonverstärkung';

  @override
  String get sfInputSettings => 'Eingangseinstellungen';

  @override
  String get sfSaveClipButton => 'Clip speichern';

  @override
  String get sfSpectrumSettings => 'Spektrum-Einstellungen';

  @override
  String get sfRecordClip => 'Clip aufnehmen';

  @override
  String get sfStopAndSave => 'Stopp & speichern';

  @override
  String get sfClipSavedAndroid => 'Audioclip in Downloads gespeichert';

  @override
  String sfClipSaved(String path) {
    return 'Clip gespeichert unter $path';
  }

  @override
  String get sfClipSaveError => 'Audioclip konnte nicht gespeichert werden';

  @override
  String get sfEnlargeSpectrum => 'Spektrum vergrößern';

  @override
  String get sfMaxHold => 'Maximum halten';

  @override
  String get sfResetZoom => 'Zoom zurücksetzen';

  @override
  String get sfRange => 'Bereich';

  @override
  String get sfScreenshot => 'Screenshot';

  @override
  String get sfCopyImage => 'In Zwischenablage kopieren';

  @override
  String get sfSaveImage => 'Bild speichern';

  @override
  String get sfImageCopied => 'Spektrum in die Zwischenablage kopiert';

  @override
  String get sfImageCopyFailed => 'Spektrumbild konnte nicht kopiert werden';

  @override
  String get sfSpectrogram => 'Spektrogramm';

  @override
  String get sfStopRecording => 'Aufnahme stoppen';

  @override
  String get sfPauseRecording => 'Aufnahme pausieren';

  @override
  String get sfResumeRecording => 'Aufnahme fortsetzen';

  @override
  String get sfRecordingLabel => 'REC';

  @override
  String get sfSavingClip => 'Clip wird gespeichert…';

  @override
  String get sfResFast => 'Schnell';

  @override
  String get sfResBalanced => 'Ausgewogen';

  @override
  String get sfResFine => 'Fein';

  @override
  String sfBinWidth(String hz) {
    return '≈ $hz Hz pro Bin';
  }

  @override
  String get sfTitleMorse => 'Morsecode';

  @override
  String get sfTitleRecordings => 'Aufnahmen';

  @override
  String get sfPlayClip => 'Clip abspielen';

  @override
  String get sfTrimClip => 'Clip zuschneiden';

  @override
  String get sfNormalizeClip => 'Normalisieren';

  @override
  String get sfMaxRecordLength => 'Maximale Aufnahmelänge';

  @override
  String get sfSampleRate => 'Abtastrate';

  @override
  String get sfNoiseSuppress => 'Rauschunterdrückung';

  @override
  String get sfEchoCancel => 'Echo-Unterdrückung';

  @override
  String get sfAutoGain => 'Automatische Verstärkung';

  @override
  String get sfMemoReady => 'Bereit';

  @override
  String get sfMemoRecording => 'Aufnahme';

  @override
  String get sfMemoPaused => 'Pausiert';

  @override
  String get sfMemoHint =>
      'Nimmt direkt verlustfrei in eine Datei auf. Läuft auch bei ausgeschaltetem Bildschirm weiter.';

  @override
  String get sfMemoDeniedBody =>
      'Erlaube den Mikrofonzugriff, um Memos aufzunehmen.';

  @override
  String get sfMemoStartFailed =>
      'Aufnahme konnte nicht starten. Prüfe Mikrofon und Format.';

  @override
  String sfMemoSaved(String name) {
    return '$name gespeichert';
  }

  @override
  String get sfMemoDiscard => 'Verwerfen';

  @override
  String get sfMemoDiscardTitle => 'Aufnahme verwerfen?';

  @override
  String get sfMemoDiscardBody => 'Die laufende Aufnahme wird gelöscht.';

  @override
  String sfMemoPeak(String db) {
    return 'Spitze $db dB';
  }

  @override
  String get sfMemoClipping => 'Übersteuert – Mikrofon weiter weg';

  @override
  String get sfMemoSettingsTitle => 'Aufnahmequalität';

  @override
  String get sfMemoSettingsNextRecording =>
      'Änderungen gelten ab der nächsten Aufnahme.';

  @override
  String get sfMemoFormat => 'Format';

  @override
  String get sfMemoFormatWavHint =>
      'Verlustfrei und bearbeitbar (Kürzen, Normalisieren).';

  @override
  String get sfMemoFormatFlacHint =>
      'Verlustfrei bei etwa halber Größe. Nicht bearbeitbar.';

  @override
  String get sfMemoChannels => 'Kanäle';

  @override
  String get sfMemoMono => 'Mono';

  @override
  String get sfMemoStereo => 'Stereo';

  @override
  String get sfMemoSource => 'Mikrofonmodus';

  @override
  String get sfMemoSourceStandard => 'Standard';

  @override
  String get sfMemoSourceCamcorder => 'Camcorder';

  @override
  String get sfMemoSourceVoice => 'Sprache';

  @override
  String get sfMemoSourceRaw => 'Roh (unbearbeitet)';

  @override
  String get sfMemoUnlimited => 'Unbegrenzt';

  @override
  String sfMemoMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get sfMemoProcessing => 'Verarbeitung';

  @override
  String get sfMemoProcessingHint =>
      'Für den natürlichsten Klang ausgeschaltet lassen.';

  @override
  String get sfMemoNotificationTitle => 'Sprachmemo';

  @override
  String get sfMemoNotificationRecording => 'Aufnahme läuft…';

  @override
  String get sfMemoNotificationPaused => 'Pausiert';

  @override
  String sfMemoListSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufnahmen',
      one: '1 Aufnahme',
    );
    return '$_temp0 · $size';
  }

  @override
  String get sfMemoEmpty => 'Noch keine Aufnahmen.';

  @override
  String get sfMemoRenameTitle => 'Aufnahme umbenennen';

  @override
  String get sfMemoSaveTo => 'Speichern unter…';

  @override
  String get sfMemoEditFailed => 'Aufnahme konnte nicht geändert werden';

  @override
  String get sfMemoNormalized => 'Aufnahme normalisiert';

  @override
  String get sfMemoDeleteTitle => 'Aufnahme löschen?';

  @override
  String sfMemoDeleteBody(String name) {
    return '„$name“ wird endgültig gelöscht.';
  }

  @override
  String get sfMemoPausePlayback => 'Pause';

  @override
  String get sfMemoSkipBack => '5 s zurück';

  @override
  String get sfMemoSkipForward => '5 s vor';

  @override
  String sfMemoTrimSelection(String start, String end, String length) {
    return '$start – $end ($length)';
  }

  @override
  String get sfMemoTrimReplace => 'Ersetzen';

  @override
  String get sfMemoTrimSaveCopy => 'Als Kopie speichern';

  @override
  String get sfMorseGenTab => 'Senden';

  @override
  String get sfMorseAnalTab => 'Empfangen';

  @override
  String get sfMorseWpm => 'Geschwindigkeit';

  @override
  String get sfMorsePlayMode => 'Signalmodus';

  @override
  String get sfMorsePlayBoth => 'Ton & Licht';

  @override
  String get sfMorsePlaySound => 'Nur Ton';

  @override
  String get sfMorsePlayFlash => 'Nur Licht';

  @override
  String get sfMorsePlaceholder => 'Nachricht zum Codieren...';

  @override
  String get sfMorseDecodedOutput => 'Decodierter Text';

  @override
  String get sfMorseLiveListening => 'Empfange...';

  @override
  String get sfMorseExportSuccess => 'Morse-Audio erfolgreich exportiert';

  @override
  String get toolNameCompass => 'Kompass';

  @override
  String get toolDescCompass =>
      'Kompensierter Richtungskompass mit Magnetfeld-Status';

  @override
  String get compassHeading => 'Kurs';

  @override
  String get compassMagneticField => 'Magnetfeld';

  @override
  String get compassInterferenceNormal => 'Normal';

  @override
  String get compassInterferenceWarning => 'Störung Erkannt';

  @override
  String get compassCalibrateTip =>
      'Von Metall oder Magneten fernhalten, wenn der Kurs ungenau erscheint.';

  @override
  String get compassInfoTooltip => 'Bedienung';

  @override
  String get compassInfoTitle => 'Kompass verwenden';

  @override
  String get compassInfoIntro =>
      'Der Kompass zeigt deinen Kurs — die Richtung, in die die Oberkante des Geräts zeigt — anhand von Magnetometer und Beschleunigungssensor.';

  @override
  String get compassStepLevelTitle => '1. Gerät flach halten';

  @override
  String get compassStepLevelBody =>
      'Halte den Bildschirm nach oben und ungefähr waagerecht zum Boden. Die Wasserwaage wird grün, sobald du flach genug für eine genaue Anzeige hältst. Geneigt oder aufrecht gehalten ist die Anzeige unzuverlässig.';

  @override
  String get compassStepCalibrateTitle => '2. Mit einer Acht kalibrieren';

  @override
  String get compassStepCalibrateBody =>
      'Wenn der Kurs driftet, springt oder sich nie einpendelt, bewege das Gerät langsam mehrmals in einer liegenden Acht. Das kalibriert das Magnetometer neu — die häufigste Ursache für einen zappelnden Kompass.';

  @override
  String get compassStepMetalTitle => '3. Abstand zu Metall halten';

  @override
  String get compassStepMetalBody =>
      'Magnete, Lautsprecher, Laptops, Handyhüllen, Autos und Stahlmöbel verzerren das Magnetfeld. Das Magnetfeld-Panel warnt dich bei erkannten Störungen.';

  @override
  String get compassStepReadTitle => '4. Kurs ablesen';

  @override
  String get compassStepReadBody =>
      'Die rote Nadel zeigt immer nach oben; die Skala dreht sich, sodass N zum magnetischen Norden zeigt. Die große Zahl und die Buchstaben (z. B. 214° SW) sind dein aktueller Kurs.';

  @override
  String get compassSimNote =>
      'Auf Geräten ohne Magnetsensor läuft der Kompass in der Simulation — wische waagerecht über die Skala, um sie zu drehen.';

  @override
  String get compassLevelGood => 'Waagerecht';

  @override
  String get compassLevelHoldFlat => 'Flach halten';

  @override
  String compassTiltLabel(String deg) {
    return 'Neigung $deg°';
  }

  @override
  String get compassHoldFlatHint =>
      'Halte das Gerät flach und waagerecht für einen genauen Kurs.';

  @override
  String get compassCalibrateHint =>
      'Kurs instabil? Bewege das Gerät in einer Acht zum Neukalibrieren.';

  @override
  String get toolNameFileManager => 'Dateimanager';

  @override
  String get toolDescFileManager =>
      'Lokale Dateien sowie FTP- und SMB-Netzwerkfreigaben durchsuchen';

  @override
  String get fileManagerAppFiles => 'Home';

  @override
  String get fileManagerConnections => 'Verbindungen';

  @override
  String get fileManagerAddConnection => 'Verbindung hinzufügen';

  @override
  String get fileManagerRefresh => 'Aktualisieren';

  @override
  String get fileManagerNewFolder => 'Neuer Ordner';

  @override
  String get fileManagerFavorite => 'Ordner favorisieren';

  @override
  String get fileManagerEmptyFolder => 'Dieser Ordner ist leer';

  @override
  String get fileManagerBrokenLink =>
      'Ungültige Verknüpfung - das Ziel existiert nicht mehr';

  @override
  String get fileManagerFtp => 'FTP';

  @override
  String get fileManagerSmb => 'SMB';

  @override
  String get fileManagerConnectionName => 'Verbindungsname';

  @override
  String get fileManagerHost => 'Host';

  @override
  String get fileManagerPort => 'Port';

  @override
  String get fileManagerShare => 'Freigabe';

  @override
  String get fileManagerUsername => 'Benutzername';

  @override
  String get fileManagerPassword => 'Passwort';

  @override
  String get fileManagerInitialPath => 'Startpfad';

  @override
  String get fileManagerAllFilesAccess => 'Zugriff auf alle Dateien erlauben';

  @override
  String get fileManagerCut => 'Ausschneiden';

  @override
  String get fileManagerPaste => 'Einfügen';

  @override
  String get fileManagerDiscoverShares => 'Freigaben suchen';

  @override
  String get fileManagerDeleteTitle => 'Ausgewählte Dateien löschen?';

  @override
  String fileManagerDeleteMessage(int count) {
    return '$count ausgewählte Elemente und alle Inhalte ausgewählter Ordner löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String fileManagerSelected(int count) {
    return '$count ausgewählt';
  }

  @override
  String get fileManagerSelect => 'Dateien auswählen';

  @override
  String get fileManagerSelectAll => 'Alle auswählen';

  @override
  String get fileManagerCopying => 'Dateien werden kopiert';

  @override
  String get fileManagerMoving => 'Dateien werden verschoben';

  @override
  String get fileManagerDeleting => 'Dateien werden gelöscht';

  @override
  String fileManagerOperationProgress(int completed, int total) {
    return '$completed von $total Dateien verarbeitet';
  }

  @override
  String get fileManagerOperationBackground =>
      'Wird fortgesetzt, wenn ToolLab im Hintergrund ist';

  @override
  String fileManagerMoveBuffer(int count) {
    return '$count Element(e) zum Verschieben bereit';
  }

  @override
  String fileManagerCopyBuffer(int count) {
    return '$count Element(e) zum Kopieren bereit';
  }

  @override
  String get fileManagerDropActionTitle => 'Abgelegte Dateien hinzufuegen';

  @override
  String get fileManagerDropActionMessage =>
      'Waehle, ob die abgelegten Dateien kopiert oder verschoben werden sollen.';

  @override
  String get fileManagerMove => 'Verschieben';

  @override
  String get fileManagerSettings => 'Dateimanager-Einstellungen';

  @override
  String get fileManagerSortBy => 'Dateien sortieren nach';

  @override
  String get fileManagerSortName => 'Name';

  @override
  String get fileManagerSortDate => 'Änderungsdatum';

  @override
  String get fileManagerSortSize => 'Größe';

  @override
  String get fileManagerSortAscending => 'Aufsteigende Reihenfolge';

  @override
  String get fileManagerRemoveConnectionTitle => 'Verbindung entfernen?';

  @override
  String fileManagerRemoveConnectionMessage(String name) {
    return 'Gespeicherte Verbindung \"$name\" und das gespeicherte Passwort entfernen?';
  }

  @override
  String get fileManagerClearClipboard => 'Zwischenablage leeren';

  @override
  String get fileManagerOpenChooser => 'Jedes Mal fragen';

  @override
  String get fileManagerOpenImages => 'Bilder öffnen mit';

  @override
  String get fileManagerOpenPdf => 'PDFs öffnen mit';

  @override
  String get fileManagerOpenAudio => 'Audio öffnen mit';

  @override
  String get fileManagerOpenVideo => 'Video öffnen mit';

  @override
  String get fileManagerOpenInternalPlayer => 'Android-Systemplayer';

  @override
  String get fileManagerOpenVideoPlayer => 'ToolLab-Videoplayer';

  @override
  String get fileManagerOpenMarkdown => 'Markdown öffnen mit';

  @override
  String get fileManagerOpenText => 'Textdateien öffnen mit';

  @override
  String get fileManagerOpenSqlite => 'SQLite-Datenbanken öffnen mit';

  @override
  String get fileManagerOpenWithSystem => 'Mit Systemstandard öffnen';

  @override
  String get fileManagerDownloads => 'Downloads';

  @override
  String get fileManagerGrantFileAccess => 'Zugriff auf Gerätedateien erlauben';

  @override
  String get fileManagerDetails => 'Details';

  @override
  String get fileManagerDetailSize => 'Größe';

  @override
  String get fileManagerDetailModified => 'Geändert';

  @override
  String get fileManagerDetailType => 'Dateityp';

  @override
  String get fileManagerDetailPath => 'Pfad';

  @override
  String get fileManagerFolder => 'Ordner';

  @override
  String get fileManagerStartupFolder => 'Startordner';

  @override
  String get fileManagerCurrentFolder => 'Aktueller Ordner';

  @override
  String get fileManagerSorting => 'Sortierung';

  @override
  String get fileManagerOpenWith => 'Öffnen mit';

  @override
  String get fileManagerFoldersFirst => 'Ordner vor Dateien';

  @override
  String get fileManagerFileExistsTitle => 'Datei existiert bereits';

  @override
  String fileManagerFileExistsMessage(String names) {
    return '$names existiert bereits in diesem Ordner.';
  }

  @override
  String get fileManagerKeepBoth => 'Beide behalten';

  @override
  String get fileManagerOverwrite => 'Überschreiben';

  @override
  String get fileManagerRecentLocations => 'Zuletzt';

  @override
  String get fileManagerCategories => 'Kategorien';

  @override
  String get fileManagerCategoryImages => 'Bilder';

  @override
  String get fileManagerCategoryApps => 'Apps';

  @override
  String get fileManagerCategorySystem => 'Systemdateien';

  @override
  String get fileManagerNoImages => 'Keine Bilder gefunden';

  @override
  String get fileManagerNoApps => 'Keine Apps gefunden';

  @override
  String get fileManagerNoSystemPaths => 'Keine Systemordner verfügbar';

  @override
  String fileManagerAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Apps',
      one: '1 App',
    );
    return '$_temp0';
  }

  @override
  String fileManagerStorageUsed(String used, String total) {
    return '$used von $total belegt';
  }

  @override
  String fileManagerStorageFree(String free) {
    return '$free frei';
  }

  @override
  String get fileManagerOpenAppInfo => 'App-Info';

  @override
  String get fileManagerFolderItems => 'Elemente';

  @override
  String fileManagerFolderFileCount(int count) {
    return '$count Dateien';
  }

  @override
  String fileManagerFolderItemCount(int count) {
    return '$count Elemente';
  }

  @override
  String get fileManagerInstallApk => 'APK installieren';

  @override
  String get fileManagerStorage => 'Speicher';

  @override
  String get fileManagerCompressZip => 'Als ZIP komprimieren';

  @override
  String get fileManagerCompressing => 'ZIP-Archiv wird erstellt';

  @override
  String get fileManagerExtract => 'Entpacken';

  @override
  String get fileManagerExtracting => 'Archiv wird entpackt';

  @override
  String get fileManagerArchiveConflictTitle =>
      'Archivdateien existieren bereits';

  @override
  String fileManagerArchiveConflictMessage(int count) {
    return '$count entpackte Dateien existieren bereits.';
  }

  @override
  String fileManagerItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get fileManagerCollapseGroup => 'Ordner einklappen';

  @override
  String get fileManagerExpandGroup => 'Ordner ausklappen';

  @override
  String get fileManagerOpenFolder => 'Ordner im Explorer öffnen';

  @override
  String fileManagerMoreEntries(int count) {
    return 'und $count weitere';
  }

  @override
  String get fileManagerSkip => 'Überspringen';

  @override
  String get fileManagerApplyToAll => 'Auf alle Konflikte anwenden';

  @override
  String get fileManagerDocuments => 'Dokumente';

  @override
  String get toolNameHealthDashboard => 'Gesundheits-Dashboard';

  @override
  String get toolDescHealthDashboard =>
      'Gesundheitsdaten und Workouts zusammenführen';

  @override
  String get healthDashboardRefresh =>
      'Gesundheitsdaten und Backend abgleichen';

  @override
  String get healthDashboardHeadline => 'Deine Gesundheit im Blick';

  @override
  String get healthDashboardSubtitle =>
      'Eine private Ansicht für Aktivität und Erholung.';

  @override
  String get healthDashboardDistance => 'Distanz';

  @override
  String get healthDashboardDistanceAllTime => 'Distanz · Gesamt';

  @override
  String get healthDashboardCaloriesAllTime => 'Kalorien · Gesamt';

  @override
  String get healthDashboardActiveTimeAllTime => 'Aktive Zeit · Gesamt';

  @override
  String get healthDashboardStepsAllTime => 'Schritte · Gesamt';

  @override
  String get healthDashboardWorkoutsAllTime => 'Workouts · Gesamt';

  @override
  String get healthDashboardDistanceLastSevenDays => 'Distanz · letzte 7 Tage';

  @override
  String get healthDashboardCaloriesLastSevenDays => 'Kalorien · letzte 7 Tage';

  @override
  String get healthDashboardActiveTimeLastSevenDays =>
      'Aktive Zeit · letzte 7 Tage';

  @override
  String get healthDashboardStepsLastSevenDays => 'Schritte · letzte 7 Tage';

  @override
  String get healthDashboardLatestRestingHeartRate => 'Letzter Ruhepuls';

  @override
  String get healthDashboardLatestHeartRate => 'Letzter Puls';

  @override
  String get healthDashboardCalories => 'Kalorien';

  @override
  String get healthDashboardCaloriesIntakeAllTime =>
      'Kalorienaufnahme · Gesamt';

  @override
  String get healthDashboardCaloriesIntakeLastSevenDays =>
      'Kalorienaufnahme · letzte 7 Tage';

  @override
  String get healthDashboardCaloriesIntakeToday => 'Kalorienaufnahme · heute';

  @override
  String get healthDashboardCaloriesToday => 'Kalorien · heute';

  @override
  String get healthDashboardNutrition => 'Ernährung';

  @override
  String get healthDashboardMeal => 'Mahlzeit';

  @override
  String healthDashboardMealsOnDay(String date) {
    return 'Mahlzeiten am $date';
  }

  @override
  String get healthDashboardNoMeals => 'Keine Mahlzeiten erfasst.';

  @override
  String get healthDashboardMealTimeline => 'Mahlzeitenverlauf';

  @override
  String get healthDashboardProtein => 'Protein';

  @override
  String get healthDashboardCarbohydrates => 'Kohlenhydrate';

  @override
  String get healthDashboardFat => 'Fett';

  @override
  String get healthDashboardActiveTime => 'Aktive Zeit';

  @override
  String get healthDashboardWorkouts => 'Workouts';

  @override
  String get healthDashboardStepsToday => 'Schritte heute';

  @override
  String get healthDashboardWeight => 'Letztes Gewicht';

  @override
  String get healthDashboardRestingHeartRate => 'Ruhepuls';

  @override
  String get healthDashboardLastSleep => 'Letzter Schlaf';

  @override
  String get healthDashboardWorkoutTrend => 'Distanz · letzte 7 Tage';

  @override
  String get healthDashboardHeartRateTrend =>
      'Durchschnittlicher Puls · letzte 7 Tage';

  @override
  String get healthDashboardRecentActivity => 'Letzte Aktivitäten';

  @override
  String get healthDashboardNoData =>
      'Noch keine Gesundheitsdaten. Synchronisiere ein Laufband-Workout oder verbinde Health Connect auf Android.';

  @override
  String get healthDashboardTreadmillRun => 'Laufbandlauf';

  @override
  String get healthDashboardConnectHealthConnect =>
      'Health Connect verbinden und importieren';

  @override
  String get healthDashboardImportHealthConnect =>
      'Health Connect jetzt importieren';

  @override
  String get healthDashboardManageHealthConnect => 'Health Connect verwalten';

  @override
  String get healthDashboardManageHealthConnectSubtitle =>
      'Android-Berechtigungen oder Health-Connect-Systemeinstellungen öffnen.';

  @override
  String get healthDashboardHealthConnectImported =>
      'Health-Connect-Daten importiert';

  @override
  String get healthDashboardHealthConnectRepaired =>
      'Health-Connect-Zwischenspeicher repariert';

  @override
  String get healthDashboardSyncInProgress => 'Synchronisierung läuft bereits';

  @override
  String get healthDashboardSyncInProgressBody =>
      'Ein Health-Connect-Import oder eine Cloud-Synchronisierung läuft noch. Warte bis sie abgeschlossen ist, bevor du eine neue startest.';

  @override
  String get healthDashboardSyncNoChanges =>
      'Keine Gesundheitsdatenänderungen zum Synchronisieren';

  @override
  String get healthDashboardRepairHealthConnect =>
      'Health-Connect-Import neu starten';

  @override
  String get healthDashboardRepairHealthConnectSubtitle =>
      'Lokal importierte Health-Connect-Daten löschen und Historie erneut importieren.';

  @override
  String get healthDashboardResetHealthConnectDescription =>
      'Dies entfernt alle lokal importierten Health-Connect-Cache- und kanonischen Daten auf diesem Gerät. Health Connect und Cloud-Daten bleiben unverändert. Der nächste Import beginnt von vorn und kann lange dauern. Normale Importe werden ab der letzten erfolgreichen Synchronisierung fortgesetzt.';

  @override
  String get healthDashboardStartOver => 'Neu starten';

  @override
  String get healthDashboardConnectHealthConnectSubtitle =>
      'Fordert Zugriff an und importiert alle verfügbaren historischen Daten aus Health Connect.';

  @override
  String get healthDashboardHealthConnectAnalysis =>
      'Health-Connect-Analyse exportieren';

  @override
  String get healthDashboardHealthConnectAnalysisSubtitle =>
      'Liest jeden unterstützten Typ und speichert Rohdaten, Metadaten, Sessions, Routen und Fehler je Typ in einer separaten SQLite-Datenbank.';

  @override
  String get healthDashboardHealthConnectAnalysisFailed =>
      'Health-Connect-Analyseexport fehlgeschlagen';

  @override
  String get healthDashboardHealthConnectDiscovery =>
      'Health-Connect-Erkundung exportieren';

  @override
  String get healthDashboardHealthConnectDiscoverySubtitle =>
      'Untersucht schnell jeden unterstützten Typ mit einer Beispielseite. Es wird kein vollständiger Verlauf exportiert.';

  @override
  String get healthDashboardHealthConnectDiscoveryFailed =>
      'Health-Connect-Erkundungsexport fehlgeschlagen';

  @override
  String get healthDashboardHealthConnectComparison =>
      'Quellenvergleich exportieren';

  @override
  String get healthDashboardHealthConnectComparisonSubtitle =>
      'Exportiert 90 Tage kompakte Zepp-, Google-Fit- und Renpho-Werte. Rohdaten, Routen und andere Quellen werden ausgeschlossen.';

  @override
  String get healthDashboardHealthConnectComparisonDone =>
      'Quellenvergleich in Downloads gespeichert';

  @override
  String get healthDashboardHealthConnectComparisonFailed =>
      'Quellenvergleichsexport fehlgeschlagen';

  @override
  String get healthDashboardHealthConnectComparisonProgressTitle =>
      'Quellenvergleich wird exportiert';

  @override
  String get healthDashboardHealthConnectComparisonProgressStatus =>
      'Quellenvergleich wird vorbereitet...';

  @override
  String healthDashboardHealthConnectComparisonProgressCount(int count) {
    return '$count Health-Connect-Datensätze verarbeitet';
  }

  @override
  String get healthDashboardHealthConnectComparisonProgressHint =>
      'Der Export läuft mit einer Benachrichtigung im Hintergrund weiter. Du kannst wechseln oder den Bildschirm ausschalten.';

  @override
  String get healthDashboardAutoHealthConnectSync =>
      'Health Connect beim Öffnen synchronisieren';

  @override
  String get healthDashboardAutoHealthConnectSyncSubtitle =>
      'Health-Connect-Daten bei jedem Öffnen des Dashboards importieren.';

  @override
  String get healthDashboardSettings =>
      'Einstellungen für Gesundheits-Dashboard';

  @override
  String get healthDashboardDataToShow => 'Anzuzeigende Daten';

  @override
  String get healthDashboardSectionAccess => 'Zugriff';

  @override
  String get healthDashboardSectionSelect => 'Was gesammelt wird';

  @override
  String get healthDashboardSectionSelectHint =>
      'Es wird nichts geladen, was hier nicht aktiviert ist.';

  @override
  String get healthDashboardSectionCollect => 'Sammeln';

  @override
  String get healthDashboardSectionCollectHint =>
      'Füllt den neuen Datenspeicher. Wird im Dashboard noch nicht angezeigt.';

  @override
  String get healthDashboardSectionCurrent => 'Dashboard-Daten';

  @override
  String get healthDashboardSectionCurrentHint =>
      'Der ältere Import, der das aktuell sichtbare Dashboard füllt.';

  @override
  String get healthDashboardDataTypes => 'Datentypen';

  @override
  String get healthDashboardDataTypesSubtitle =>
      'Auswählen, was aus Health Connect geladen wird';

  @override
  String get healthDashboardDataSources => 'Quellen';

  @override
  String get healthDashboardDataSourcesSubtitle =>
      'Auswählen, aus welcher App jeder Typ geladen wird';

  @override
  String get healthDashboardScanSources => 'Verfügbare Daten suchen';

  @override
  String get healthDashboardScanSourcesSubtitle =>
      'Findet, welche Typen Daten haben und welche Apps sie geschrieben haben';

  @override
  String get healthDashboardImportSelected => 'Ausgewählte Daten importieren';

  @override
  String get healthDashboardImportSelectedSubtitle =>
      'Vollständige Historie für jeden aktivierten Typ';

  @override
  String get healthDashboardImportRestart => 'Neu importieren';

  @override
  String get healthDashboardImportRestartSubtitle =>
      'Löscht gespeicherte Daten und liest die gesamte Historie erneut';

  @override
  String get healthDashboardSyncChanges => 'Änderungen jetzt abgleichen';

  @override
  String get healthDashboardSyncChangesSubtitle =>
      'Lädt nur, was sich seit dem letzten Abgleich geändert hat';

  @override
  String get healthDashboardNoTypesFound =>
      'Noch nichts gesucht. Starte eine Suche, um zu sehen, was verfügbar ist.';

  @override
  String get healthDashboardNoSourcesFound =>
      'Noch keine Apps für diesen Typ gefunden.';

  @override
  String healthDashboardTypeRecordCount(int count) {
    return '$count importiert';
  }

  @override
  String get healthDashboardDataSourcesHint =>
      'Apps, aus denen dieser Datentyp gelesen wird. Eine abzuschalten behält die bisherigen Daten - sie wird nur nicht mehr gelesen und zählt nicht mehr in Summen.';

  @override
  String get healthDashboardApps => 'Apps';

  @override
  String get healthDashboardAppsSubtitle =>
      'Schreibende Apps ein- oder ausschalten und Vorrang festlegen';

  @override
  String get healthDashboardNoAppsFound =>
      'Noch keine schreibenden Apps bekannt. Zuerst nach Quellen suchen.';

  @override
  String get healthDashboardAppPriority => 'Rangfolge';

  @override
  String get healthDashboardAppPriorityHint =>
      'Die oberste App mit Daten für einen Tag liefert die Tageswerte. Apps darunter bleiben Reserve für Tage, die sie nicht abgedeckt hat.';

  @override
  String healthDashboardAppRowCount(int count) {
    return '$count Zeilen gespeichert';
  }

  @override
  String healthDashboardAppTypeCount(int count) {
    return '$count Datentypen';
  }

  @override
  String get healthDashboardAppMoveUp => 'Höherer Vorrang';

  @override
  String get healthDashboardAppMoveDown => 'Niedrigerer Vorrang';

  @override
  String get healthDashboardAppDeleteData => 'Gespeicherte Daten löschen';

  @override
  String get healthDashboardAppDeleteDataConfirm =>
      'Alle Zeilen dieser App löschen und die Datenbank verkleinern. Die App stattdessen auszuschalten behält die Daten und ist jederzeit umkehrbar.';

  @override
  String get healthDashboardAppDeleteHere =>
      'Speicher auf diesem Gerät freigeben';

  @override
  String get healthDashboardAppDeleteHereHint =>
      'Löscht die Zeilen nur hier. Andere Geräte behalten ihre Kopie, und dieses Gerät holt sie beim nächsten Abgleich zurück, solange die App nicht ausgeschaltet ist.';

  @override
  String get healthDashboardAppDeleteEverywhere =>
      'Von allen Geräten entfernen';

  @override
  String get healthDashboardAppDeleteEverywhereHint =>
      'Erklärt die Daten für falsch und löscht auch die Kopie auf dem Server, sodass alle Geräte sie verwerfen. Nicht umkehrbar.';

  @override
  String get healthDashboardAutoSync => 'Änderungen beim Öffnen abgleichen';

  @override
  String get healthDashboardAutoSyncSubtitle =>
      'Bei jedem Öffnen holen, was Health Connect als geändert meldet. Aus bedeutet: Daten kommen nur beim manuellen Import.';

  @override
  String get healthDashboardImportConfirmTitle =>
      'Gesamte Historie importieren?';

  @override
  String healthDashboardImportConfirmBody(int count) {
    return '$count Datentypen sind ausgewählt. Deren vollständige Historie zu lesen kann bei großem Bestand Stunden dauern. Der Import läuft im Hintergrund weiter und kann abgebrochen werden.';
  }

  @override
  String get healthDashboardImportConfirmNoTypes =>
      'Es ist kein Datentyp ausgewählt, ein Import würde also nichts speichern. Zuerst nach Quellen suchen und dann auswählen, was gesammelt wird.';

  @override
  String get healthDashboardScanFirstHint =>
      'Es wurde noch nichts gefunden. Health Connect durchsuchen, um zu sehen, welche Datentypen Daten enthalten und welche Apps sie geschrieben haben.';

  @override
  String healthDashboardSourceRecordCount(int count) {
    return '$count gesehen';
  }

  @override
  String healthDashboardStoreSummary(int points, int sessions) {
    return '$points Messwerte, $sessions Sitzungen';
  }

  @override
  String get healthDashboardStoreEmptyHint =>
      'Noch nichts gespeichert. Erst suchen, dann importieren.';

  @override
  String healthDashboardStoreRollupRows(int rows) {
    return '$rows Tageszusammenfassungen';
  }

  @override
  String get healthDashboardBaselineEstablished =>
      'Änderungsverfolgung gestartet. Starte einen Import für die Historie.';

  @override
  String healthDashboardSyncChangesResult(int updated, int removed) {
    return '$updated aktualisiert, $removed entfernt';
  }

  @override
  String get healthDashboardFullImportNeeded =>
      'Änderungsverfolgung abgelaufen, Wiederherstellung fehlgeschlagen. Ein vollständiger Import ist notwendig.';

  @override
  String healthDashboardSyncRecovered(int imported) {
    return 'Änderungsverfolgung abgelaufen. Letzte Historie neu gelesen: $imported Datensätze.';
  }

  @override
  String get healthDashboardShowTreadmill => 'Laufband-Workouts';

  @override
  String get healthDashboardShowTreadmillSubtitle =>
      'Lokale Laufbandläufe in Dashboard-Werte und Aktivitäten aufnehmen.';

  @override
  String get healthDashboardSync => 'Synchronisierung';

  @override
  String get healthDashboardSyncNow => 'Jetzt synchronisieren';

  @override
  String get healthDashboardSyncEnabled =>
      'Gesundheitsdaten mit dem eingerichteten Backend synchronisieren.';

  @override
  String get healthDashboardSyncDisabled =>
      'Backend-Synchronisierung zuerst in Einstellungen aktivieren.';

  @override
  String healthDashboardSyncSuccess(int pushed, int pulled) {
    return 'Synchronisiert: $pushed hochgeladen, $pulled geladen';
  }

  @override
  String get healthDashboardSyncFailed =>
      'Synchronisierung der Gesundheitsdaten fehlgeschlagen';

  @override
  String get healthDashboardHealthConnectWorkout => 'Health-Connect-Workout';

  @override
  String get healthDashboardLastSevenDays => 'Letzte 7 Tage';

  @override
  String get healthDashboardHistory => 'Verlauf';

  @override
  String get healthDashboardDetails => 'Details';

  @override
  String get healthDashboardDate => 'Datum';

  @override
  String get healthDashboardTime => 'Zeit';

  @override
  String get healthDashboardSource => 'Quelle';

  @override
  String get healthDashboardData => 'Daten';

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
  String get healthDashboardSourceUnknown => 'Unbekannte App';

  @override
  String get healthDashboardSourcePreferences => 'Bevorzugte Datenquellen';

  @override
  String get healthDashboardSourcePreferencesSubtitle =>
      'Bei überlappenden Daten eine bevorzugte App je Messwert verwenden.';

  @override
  String get healthDashboardAnySource => 'Beliebige Quelle';

  @override
  String get healthDashboardNap => 'Nickerchen';

  @override
  String get healthDashboardNaps => 'Nickerchen';

  @override
  String get healthDashboardAllData => 'Alle Gesundheitsdaten';

  @override
  String get healthDashboardSleepDetails => 'Schlafdetails';

  @override
  String get healthDashboardSleepDuration => 'Dauer';

  @override
  String get healthDashboardSleepStart => 'Beginn';

  @override
  String get healthDashboardSleepEnd => 'Ende';

  @override
  String healthDashboardSleepStageTimes(int count) {
    return '×$count';
  }

  @override
  String healthDashboardSleepStageDuration(Object duration, Object count) {
    return '$duration ($count Mal)';
  }

  @override
  String get healthDashboardSleepStages => 'Schlafphasen';

  @override
  String get healthDashboardTrends => 'Trends';

  @override
  String get healthDashboardWeightTrend => 'Gewicht · letzte 7 Tage';

  @override
  String get healthDashboardPreviousDay => 'Vorheriger Tag';

  @override
  String get healthDashboardNextDay => 'Nächster Tag';

  @override
  String get healthDashboardSleepAwake => 'Wach';

  @override
  String get healthDashboardSleepRem => 'REM';

  @override
  String get healthDashboardSleepLight => 'Leicht';

  @override
  String get healthDashboardSleepDeep => 'Tief';

  @override
  String get healthDashboardHeartRate => 'Herzfrequenz';

  @override
  String get healthDashboardNoSleepHeartRate =>
      'Keine Herzfrequenzwerte während dieser Schlafphase';

  @override
  String get healthDashboardSectionBackground => 'Automatischer Abgleich';

  @override
  String get healthDashboardBackgroundSync => 'Im Hintergrund abgleichen';

  @override
  String get healthDashboardBackgroundSyncSubtitle =>
      'Health-Connect-Änderungen importieren und an das Backend senden, während die App geschlossen ist.';

  @override
  String get healthDashboardBackup => 'Datensicherung';

  @override
  String get healthDashboardExportBackup => 'Gesundheitsdatenbank exportieren';

  @override
  String get healthDashboardExportBackupSubtitle =>
      'Health-Dashboard-Daten als SQLite-Datenbank speichern.';

  @override
  String get healthDashboardExportBackupWarning =>
      'Das Exportieren einer großen Gesundheitsdatenbank kann dauern. Der Vorgang läuft weiter, wenn Sie die App verlassen, und die Datei wird am Ende gespeichert.';

  @override
  String get healthDashboardExportBackupProgressTitle =>
      'Gesundheitsdatenbank wird exportiert';

  @override
  String get healthDashboardExportBackupProgressStatus =>
      'Datenbank wird vermessen...';

  @override
  String get healthDashboardExportBackupStatusWriting =>
      'Sicherungsdatei wird geschrieben...';

  @override
  String get healthDashboardExportBackupStatusSaving =>
      'Wird im Downloads-Ordner gespeichert...';

  @override
  String healthDashboardExportBackupProgressCount(int processed, int total) {
    return '$processed von $total Zeilen geschrieben';
  }

  @override
  String get healthDashboardExportBackupProgressHint =>
      'Sie können die App verlassen; die Sicherung wird im Hintergrund weiter geschrieben.';

  @override
  String get healthDashboardExportBackupFailed =>
      'Gesundheitsdatenbank konnte nicht exportiert werden';

  @override
  String get healthDashboardExportBackupSavedDownloads =>
      'Gesundheitsdatenbank im Downloads-Ordner gespeichert';

  @override
  String healthDashboardExportBackupSavedTo(String path) {
    return 'Gesundheitsdatenbank gespeichert unter $path';
  }

  @override
  String get healthDashboardImportBackup => 'Gesundheitsdatenbank importieren';

  @override
  String get healthDashboardImportBackupSubtitle =>
      'Alle gespeicherten Daten durch eine Health-Dashboard-SQLite-Sicherung ersetzen.';

  @override
  String get healthDashboardImportBackupWarning =>
      'Dabei werden alle gespeicherten Gesundheitsdaten gelöscht und durch den Inhalt der Sicherung ersetzt. Alles, was seit der Sicherung erfasst wurde, geht verloren. Health Connect bleibt unberührt, ein neuer Import kann diese Daten wieder holen.';

  @override
  String get healthDashboardImportBackupReplace =>
      'Löschen und wiederherstellen';

  @override
  String get healthDashboardImportBackupTooNew =>
      'Diese Sicherung stammt aus einer neueren App-Version und kann nicht wiederhergestellt werden';

  @override
  String healthDashboardImportBackupSuccess(int count) {
    return '$count Gesundheitsdaten wiederhergestellt';
  }

  @override
  String get healthDashboardImportBackupFailed =>
      'Gesundheitsdatenbank konnte nicht importiert werden';

  @override
  String get healthDashboardSelectedDay => 'Ausgewählter Tag';

  @override
  String get healthDashboardImportBackupProgressTitle =>
      'Gesundheitsdatenbank wird wiederhergestellt';

  @override
  String healthDashboardImportBackupProgressStatus(int processed, int total) {
    return 'Tabelle $processed von $total wird ersetzt...';
  }

  @override
  String healthDashboardImportBackupProgressCount(int processed, int total) {
    return '$processed von $total Tabellen wiederhergestellt';
  }

  @override
  String get healthDashboardImportBackupProgressHint =>
      'Sie können die App verlassen; die Wiederherstellung läuft im Hintergrund weiter.';

  @override
  String get healthDashboardImportHealthConnectProgressTitle =>
      'Gesundheitsdaten werden importiert';

  @override
  String get healthDashboardImportHealthConnectProgressStatus =>
      'Daten aus Health Connect werden abgerufen...';

  @override
  String healthDashboardImportHealthConnectProgressCount(int count) {
    return 'Bisher $count Daten abgerufen';
  }

  @override
  String get healthDashboardImportHealthConnectProgressHint =>
      'Der Import läuft mit einer Benachrichtigung im Hintergrund weiter. Du kannst wechseln oder den Bildschirm ausschalten.';

  @override
  String get healthDashboardHealthConnectAnalysisProgressTitle =>
      'Health-Connect-Analyse wird exportiert';

  @override
  String get healthDashboardHealthConnectAnalysisProgressStatus =>
      'Health-Connect-Daten werden gelesen...';

  @override
  String healthDashboardHealthConnectAnalysisProgressCount(int count) {
    return '$count Daten analysiert';
  }

  @override
  String get healthDashboardHealthConnectAnalysisProgressHint =>
      'Dies ändert keine Dashboard-Daten. Der Export läuft mit einer Benachrichtigung im Hintergrund weiter.';

  @override
  String get healthDashboardSevenDayTotal => '7-Tage Summe';

  @override
  String get healthDashboardSevenDayAvg => '7-Tage Schnitt';

  @override
  String get healthDashboardSevenDayMin => '7-Tage Min';

  @override
  String get healthDashboardSevenDayMax => '7-Tage Max';

  @override
  String get healthDashboardNightAvg => 'Nacht Schnitt';

  @override
  String get healthDashboardNightMin => 'Nacht Min';

  @override
  String get healthDashboardNightMax => 'Nacht Max';

  @override
  String get healthDashboardDayTotal => 'Tag Summe';

  @override
  String get healthDashboardDayAvg => 'Tag Schnitt';

  @override
  String get healthDashboardDayMin => 'Tag Min';

  @override
  String get healthDashboardDayMax => 'Tag Max';

  @override
  String get healthDashboardWorkoutDayTotals => 'Tagesgesamt';

  @override
  String get healthDashboardWorkoutSessions => 'Einheiten';

  @override
  String get healthDashboardPace => 'Pace';

  @override
  String get healthDashboardAverage => 'Durchschnitt';

  @override
  String get healthDashboardMinimum => 'Minimum';

  @override
  String get healthDashboardMaximum => 'Maximum';

  @override
  String get healthDashboardAvgHeartRate => 'Ø Herzfrequenz';

  @override
  String get healthDashboardMaxHeartRate => 'Max. Herzfrequenz';

  @override
  String get healthDashboardAvgSpeed => 'Ø Geschwindigkeit';

  @override
  String get healthDashboardMaxSpeed => 'Max. Geschwindigkeit';

  @override
  String get healthDashboardCadence => 'Trittfrequenz';

  @override
  String get healthDashboardPower => 'Leistung';

  @override
  String get healthDashboardDuringWorkout => 'Während des Workouts';

  @override
  String get healthDashboardLaps => 'Runden';

  @override
  String healthDashboardLap(int number) {
    return 'Runde $number';
  }

  @override
  String get healthDashboardSpeed => 'Geschwindigkeit';

  @override
  String get healthDashboardCount => 'Anzahl';

  @override
  String get healthDashboardBloodPressure => 'Blutdruck';

  @override
  String get healthDashboardPercentage => 'Prozentsatz';

  @override
  String get healthDashboardFloors => 'Stockwerke';

  @override
  String get healthDashboardDuration => 'Dauer';

  @override
  String get treadmillSyncToHealthConnect =>
      'Workouts mit Health Connect synchronisieren';

  @override
  String get treadmillSyncToHealthConnectSubtitle =>
      'Laufband-Workouts nach Abschluss in Health Connect eintragen.';

  @override
  String get healthDashboardCloudBackendSync =>
      'Cloud-Backend-Synchronisierung';

  @override
  String get healthDashboardHealthConnectSettings => 'Health Connect';

  @override
  String get healthDashboardHealthConnectSettingsSubtitle =>
      'Berechtigungen, Import, automatische Synchronisierung beim Öffnen und Neustart des Imports.';

  @override
  String get healthDashboardHealthConnectOpenFailed =>
      'Health-Connect-Einstellungen konnten nicht geöffnet werden';

  @override
  String get healthDashboardHealthConnectImportFailed =>
      'Health-Connect-Import fehlgeschlagen';

  @override
  String get healthDashboardHealthConnectRepairFailed =>
      'Health-Connect-Reparatur fehlgeschlagen';

  @override
  String get healthDashboardHrv => 'HRV (RMSSD)';

  @override
  String get healthDashboardOxygenSaturation => 'Sauerstoffsättigung';

  @override
  String get healthDashboardRespiratoryRate => 'Atemfrequenz';

  @override
  String get healthDashboardBodyFat => 'Körperfett';

  @override
  String get healthDashboardBloodGlucose => 'Blutzucker';

  @override
  String get healthDashboardBmr => 'Grundumsatz';

  @override
  String get healthDashboardVo2Max => 'VO2max';

  @override
  String get healthDashboardLatestOxygenSaturation =>
      'Letzte Sauerstoffsättigung';

  @override
  String get healthDashboardLatestRespiratoryRate => 'Letzte Atemfrequenz';

  @override
  String get healthDashboardLatestBodyFat => 'Letzter Körperfettanteil';

  @override
  String get healthDashboardHrvTrend => 'HRV (RMSSD) · letzte 7 Tage';

  @override
  String get healthDashboardOxygenSaturationTrend =>
      'Sauerstoffsättigung (SpO2) · letzte 7 Tage';

  @override
  String get healthDashboardRespiratoryRateTrend =>
      'Atemfrequenz · letzte 7 Tage';

  @override
  String get healthDashboardWeightBodyFatTrend =>
      'Gewicht & Körperfett · letzte 7 Tage';

  @override
  String get healthDashboardChartNoData => 'Keine Daten';

  @override
  String get healthDashboardLoadMore => 'Mehr laden';

  @override
  String get healthDashboardScrollToTop => 'Nach oben';

  @override
  String healthDashboardShowMoreRecords(int count) {
    return '100 weitere anzeigen ($count übrig)';
  }

  @override
  String get healthDashboardLoadMoreRecords => 'Weitere Daten laden…';

  @override
  String get healthDashboardHeight => 'Körpergröße';

  @override
  String get healthDashboardHydration => 'Flüssigkeit';

  @override
  String get healthDashboardBmi => 'BMI';

  @override
  String healthDashboardNoMetricDataInWeek(String metric) {
    return 'Kein Wert für $metric in diesen 7 Tagen';
  }

  @override
  String get healthDashboardNoMetricDataInWeekHint =>
      'Wähle einen anderen Tag oder prüfe, ob der Typ und seine Quelle eingeschaltet sind.';

  @override
  String get healthDashboardBackToToday => 'Zurück zu heute';

  @override
  String healthDashboardNoMetricHistory(String metric) {
    return 'Für $metric ist nichts gespeichert';
  }

  @override
  String get healthDashboardNoMetricHistoryHint =>
      'Importiere diesen Typ aus Health Connect, um den Verlauf zu füllen.';

  @override
  String get healthDashboardNoWorkoutsOnDay => 'Keine Workouts an diesem Tag';

  @override
  String get healthDashboardNoSleepOnDay =>
      'Für diesen Tag ist kein Schlaf aufgezeichnet';

  @override
  String get healthDashboardSleepQuality => 'Schlafqualität';

  @override
  String get healthDashboardSleepQualityDisclaimer =>
      'Verglichen mit allgemeinen Referenzwerten aus Schlafstudien für Erwachsene. Keine medizinische Beurteilung.';

  @override
  String get healthDashboardSleepRatingGood => 'Gut';

  @override
  String get healthDashboardSleepRatingFair => 'Mittel';

  @override
  String get healthDashboardSleepRatingPoor => 'Schlecht';

  @override
  String healthDashboardSleepScore(int score) {
    return '$score von 100';
  }

  @override
  String get healthDashboardSleepAsleep => 'Geschlafen';

  @override
  String get healthDashboardSleepTimeInBed => 'Im Bett';

  @override
  String get healthDashboardSleepEfficiency => 'Effizienz';

  @override
  String get healthDashboardSleepAwakenings => 'Wach';

  @override
  String get healthDashboardSleepFindingAllInRange =>
      'Dauer, Effizienz und Phasenanteile liegen alle im üblichen Bereich.';

  @override
  String get healthDashboardSleepFindingDurationShort =>
      'Weniger als 7 h geschlafen. Erwachsene brauchen meist 7-9 h.';

  @override
  String get healthDashboardSleepFindingDurationLong =>
      'Mehr als 10 h geschlafen, deutlich über den üblichen 7-9 h.';

  @override
  String get healthDashboardSleepFindingEfficiencyLow =>
      'Schlafeffizienz unter 85 %: ein großer Teil der Zeit im Bett war wach.';

  @override
  String get healthDashboardSleepFindingDeepLow =>
      'Tiefschlaf unter 13 % der Nacht (üblich 13-23 %).';

  @override
  String get healthDashboardSleepFindingDeepHigh =>
      'Tiefschlaf über 23 % der Nacht (üblich 13-23 %).';

  @override
  String get healthDashboardSleepFindingRemLow =>
      'REM unter 20 % der Nacht (üblich 20-25 %).';

  @override
  String get healthDashboardSleepFindingRemHigh =>
      'REM über 25 % der Nacht (üblich 20-25 %).';

  @override
  String get healthDashboardSleepFindingAwakeHigh =>
      'Mehr als 30 Minuten wach nach dem Einschlafen.';

  @override
  String get healthDashboardSectionMaintenance => 'Wartung';

  @override
  String get healthDashboardSectionMaintenanceHint =>
      'Gibt Speicher frei. Diese Aktionen löschen gespeicherte Zeilen.';

  @override
  String get healthDashboardPruneUnused =>
      'Aufräumen und Datenbank verkleinern';

  @override
  String get healthDashboardPruneUnusedSubtitle =>
      'Löscht Zeilen, die nichts mehr liest, und schreibt die Datei neu';

  @override
  String healthDashboardPruneUnusedConfirm(String apps) {
    return 'Löscht alle Zeilen von ausgeschalteten Apps ($apps), dazu verwaiste Zeilen und unbenutzte Bezeichnungen, und schreibt die Datenbankdatei neu. Diese Apps wieder einzuschalten bringt die Daten nicht zurück - dafür ist ein neuer Import nötig. Das kann nicht widerrufen werden.';
  }

  @override
  String get healthDashboardPruneUnusedConfirmNoApps =>
      'Keine App ist ausgeschaltet, es werden also nur verwaiste Zeilen und unbenutzte Bezeichnungen entfernt, bevor die Datenbankdatei neu geschrieben wird. Das kann nicht widerrufen werden.';

  @override
  String get healthDashboardPruneUnusedConfirmAction => 'Aufräumen';

  @override
  String healthDashboardPruneUnusedDone(int rows) {
    return '$rows Zeilen entfernt, Datenbank neu geschrieben';
  }

  @override
  String get healthDashboardPruneUnusedFailed =>
      'Aufräumen der Gesundheitsdatenbank fehlgeschlagen';

  @override
  String get healthDashboardManageFellBack =>
      'Dieses Gerät hat keinen Health-Connect-Einstellungsbildschirm, daher wurde die App-Info geöffnet.';

  @override
  String get healthDashboardPermissionNeeded => 'Health-Connect-Zugriff nötig';

  @override
  String get healthDashboardPermissionNeededBody =>
      'Es wurde nichts freigegeben, also gibt es nichts zu lesen. Gib den Lesezugriff in Health Connect frei und starte den Import erneut.';

  @override
  String get healthDashboardOpenHealthConnect => 'Health Connect öffnen';

  @override
  String get healthDashboardMetaApp => 'App';

  @override
  String get healthDashboardMetaPackage => 'Paket';

  @override
  String get healthDashboardMetaOurType => 'Unser Typ';

  @override
  String get healthDashboardMetaMetricKey => 'Messwert-Schlüssel';

  @override
  String get healthDashboardMetaRecordType => 'Health-Connect-Typ';

  @override
  String get healthDashboardMetaActivity => 'Aktivität';

  @override
  String get healthDashboardMetaUnit => 'Gespeicherte Einheit';

  @override
  String get healthDashboardMetaAggregation => 'Tageszusammenfassung';

  @override
  String get healthDashboardMetaShape => 'Speicherform';

  @override
  String get healthDashboardMetaSource => 'Erfasst über';

  @override
  String get healthDashboardMetaRowId => 'Zeilen-ID';

  @override
  String get healthDashboardMetaOrigin => 'Health-Connect-Datensatz-ID';

  @override
  String get healthDashboardMetaClientId => 'Client-Datensatz-ID';

  @override
  String get healthDashboardMetaDevice => 'Gerät';

  @override
  String get healthDashboardMetaDuplicateOf => 'Duplikat von';

  @override
  String get healthDashboardMetaStart => 'Beginnt';

  @override
  String get healthDashboardMetaEnd => 'Endet';

  @override
  String get healthDashboardMetaDuration => 'Dauer';

  @override
  String get healthDashboardMetaAggregateIncluded => 'Zählt in Summen';

  @override
  String get healthDashboardMetaSynced => 'Mit Backend synchronisiert';

  @override
  String get healthDashboardMetaDeleted => 'Gelöscht';

  @override
  String get healthDashboardMetaRawValues => 'Gespeicherte Werte';

  @override
  String get healthDashboardSectionDebug => 'Debug';

  @override
  String get healthDebugSourceGenerated => 'Generierte Testdaten';

  @override
  String get healthDebugSeedTitle => 'Generierte Testdaten';

  @override
  String get healthDebugSeedSubtitle =>
      'Health Connect mit einer erzeugten Historie füllen';

  @override
  String get healthDebugSeedWarning =>
      'Nur in Debug-Builds. Die Einträge werden als diese App nach Health Connect geschrieben, sind als generiert markiert und lassen sich unten wieder entfernen.';

  @override
  String get healthDebugSeedRange => 'Zeitraum';

  @override
  String healthDebugSeedDays(int count) {
    return '$count Tage';
  }

  @override
  String get healthDebugSeedPresets => 'Voreinstellungen';

  @override
  String get healthDebugSeedPresetsHint =>
      'Eine Voreinstellung wählt nur eine Gruppenmenge aus — unten anpassbar.';

  @override
  String get healthDebugSeedGroups => 'Datengruppen';

  @override
  String get healthDebugSeedActions => 'Aktionen';

  @override
  String get healthDebugSeedGenerate => 'Daten erzeugen';

  @override
  String get healthDebugSeedGenerateSubtitle =>
      'Schreibt Tag für Tag und ersetzt bereits erzeugte Tage';

  @override
  String healthDebugSeedGenerateConfirm(int days, int groups) {
    return '$days Tag(e) generierte Daten aus $groups Gruppe(n) nach Health Connect schreiben?';
  }

  @override
  String get healthDebugSeedGenerateAction => 'Erzeugen';

  @override
  String healthDebugSeedProgress(int count) {
    return '$count Eintrag/Einträge...';
  }

  @override
  String healthDebugSeedDone(int count) {
    return '$count Eintrag/Einträge geschrieben';
  }

  @override
  String healthDebugSeedPartial(int written, int failed) {
    return '$written Eintrag/Einträge geschrieben, $failed fehlgeschlagen';
  }

  @override
  String get healthDebugSeedClear => 'Generierte Daten entfernen';

  @override
  String get healthDebugSeedClearSubtitle =>
      'Löscht nur Einträge, die dieser Generator geschrieben hat';

  @override
  String get healthDebugSeedClearConfirm =>
      'Alle generierten Einträge aus Health Connect löschen und ihre Zeilen aus dem Speicher entfernen? Echte Daten bleiben erhalten.';

  @override
  String get healthDebugSeedClearAction => 'Entfernen';

  @override
  String healthDebugSeedClearDone(int count) {
    return '$count Eintrag/Einträge entfernt';
  }

  @override
  String get healthDebugSeedNoGroups => 'Mindestens eine Datengruppe auswählen';

  @override
  String get healthDebugSeedNoPermission =>
      'Der Zugriff auf Health Connect wurde abgelehnt';

  @override
  String get healthDebugSeedFailed =>
      'Health Connect hat den Lauf abgelehnt — siehe Log';

  @override
  String get healthDebugSeedUnsupported =>
      'Health Connect gibt es nur unter Android';

  @override
  String get healthDebugSeedImportHint =>
      'Generierte Daten landen in Health Connect, nicht im Dashboard. Erst Quellen suchen, dann Import neu starten.';

  @override
  String get healthDebugPresetEveryday => 'Alltag';

  @override
  String get healthDebugPresetAthlete => 'Sportlich';

  @override
  String get healthDebugPresetClinical => 'Klinisch';

  @override
  String get healthDebugPresetEverything => 'Alles';

  @override
  String get healthDebugGroupActivity =>
      'Aktivität — Schritte, Distanz, Energie, Etagen';

  @override
  String get healthDebugGroupHeart => 'Herz — Messreihe, Ruhepuls, HRV';

  @override
  String get healthDebugGroupSleep => 'Schlaf — eine Nacht pro Tag mit Phasen';

  @override
  String get healthDebugGroupWorkouts => 'Workouts — drei Einheiten pro Woche';

  @override
  String get healthDebugGroupBody =>
      'Körper — Gewicht, Fettanteil, Magermasse, Größe';

  @override
  String get healthDebugGroupVitals =>
      'Vitalwerte — Sauerstoff, Atmung, Blutdruck, Glukose';

  @override
  String get healthDebugGroupHydration =>
      'Flüssigkeit — Getränke über den Tag verteilt';

  @override
  String get toolNameSqliteViewer => 'SQLite Viewer';

  @override
  String get toolDescSqliteViewer =>
      'SQLite-Datenbanken ansehen: Schema, Tabellen und freies SQL';

  @override
  String get sqliteViewerOpenTitle => 'SQLite-Datenbank öffnen';

  @override
  String get sqliteViewerDropSubtitle =>
      'Eine .db-Datei hierher ziehen oder auswählen';

  @override
  String get sqliteViewerTypeLabel => 'SQLite-Datenbank';

  @override
  String get sqliteViewerInternalTitle => 'ToolLab-Datenbanken';

  @override
  String get sqliteViewerInternalSubtitle =>
      'Wird als schreibgeschützte Kopie geöffnet, damit die laufende App unberührt bleibt';

  @override
  String get sqliteViewerNoInternal => 'Keine ToolLab-Datenbanken gefunden';

  @override
  String get sqliteViewerAppDatabase => 'App-Datenbank';

  @override
  String get sqliteViewerErrorMissing => 'Die Datei existiert nicht mehr.';

  @override
  String get sqliteViewerErrorNotSqlite =>
      'Diese Datei ist keine SQLite-Datenbank.';

  @override
  String get sqliteViewerErrorLocked =>
      'Die Datenbank ist gesperrt oder nicht lesbar.';

  @override
  String sqliteViewerErrorUnknown(String detail) {
    return 'Die Datenbank konnte nicht geöffnet werden: $detail';
  }

  @override
  String get sqliteViewerTabOverview => 'Übersicht';

  @override
  String get sqliteViewerTabData => 'Daten';

  @override
  String get sqliteViewerTabSql => 'SQL';

  @override
  String get sqliteViewerSectionFile => 'Datei';

  @override
  String get sqliteViewerSectionPragmas => 'Datenbank-Parameter';

  @override
  String get sqliteViewerFileName => 'Name';

  @override
  String get sqliteViewerFileSize => 'Größe';

  @override
  String get sqliteViewerFilePath => 'Pfad';

  @override
  String get sqliteViewerSqliteVersion => 'SQLite-Version';

  @override
  String get sqliteViewerPageSize => 'Seitengröße';

  @override
  String get sqliteViewerPageCount => 'Seiten';

  @override
  String get sqliteViewerFreelistPages => 'Freie Seiten';

  @override
  String get sqliteViewerEncoding => 'Kodierung';

  @override
  String get sqliteViewerJournalMode => 'Journal-Modus';

  @override
  String get sqliteViewerAutoVacuum => 'Auto-Vacuum';

  @override
  String get sqliteViewerUserVersion => 'Benutzerversion';

  @override
  String get sqliteViewerApplicationId => 'Anwendungs-ID';

  @override
  String get sqliteViewerObjects => 'Objekte';

  @override
  String get sqliteViewerTables => 'Tabellen';

  @override
  String get sqliteViewerViews => 'Views';

  @override
  String get sqliteViewerIndexes => 'Indizes';

  @override
  String get sqliteViewerTriggers => 'Trigger';

  @override
  String get sqliteViewerNoObjects =>
      'Diese Datenbank enthält keine Tabellen oder Views.';

  @override
  String get sqliteViewerSelectObject => 'Tabelle oder View auswählen.';

  @override
  String get sqliteViewerIntegrityTitle => 'Integrität';

  @override
  String get sqliteViewerRunIntegrityCheck => 'Integritätsprüfung starten';

  @override
  String get sqliteViewerIntegrityOk => 'Unversehrt';

  @override
  String get sqliteViewerIntegrityFailed => 'Probleme gefunden';

  @override
  String get sqliteViewerIntegrityEmpty => 'Noch nicht geprüft';

  @override
  String get sqliteViewerSchema => 'Schema';

  @override
  String get sqliteViewerDdl => 'Definition (DDL)';

  @override
  String get sqliteViewerForeignKeys => 'Fremdschlüssel';

  @override
  String get sqliteViewerPrimaryKey => 'PK';

  @override
  String get sqliteViewerNotNull => 'NOT NULL';

  @override
  String get sqliteViewerUnique => 'UNIQUE';

  @override
  String sqliteViewerDefaultValue(String value) {
    return 'Standard $value';
  }

  @override
  String get sqliteViewerSearchHint => 'Zeilen filtern…';

  @override
  String sqliteViewerRowRange(String start, String end, String total) {
    return '$start – $end von $total';
  }

  @override
  String get sqliteViewerPreviousPage => 'Vorherige Seite';

  @override
  String get sqliteViewerNextPage => 'Nächste Seite';

  @override
  String get sqliteViewerNoRows => 'Keine Zeilen';

  @override
  String get sqliteViewerAddRow => 'Zeile einfügen';

  @override
  String get sqliteViewerDeleteRow => 'Zeile löschen';

  @override
  String get sqliteViewerDeleteRowConfirm =>
      'Diese Zeile löschen? Das lässt sich nicht rückgängig machen.';

  @override
  String get sqliteViewerWriteFailed =>
      'Die Änderung konnte nicht geschrieben werden.';

  @override
  String get sqliteViewerNull => 'NULL';

  @override
  String get sqliteViewerSetNull => 'Auf NULL setzen';

  @override
  String get sqliteViewerEmptyValue => 'Leerer Wert';

  @override
  String get sqliteViewerShowImage => 'Bild öffnen';

  @override
  String get sqliteViewerEditModeOn => 'Bearbeitung aktiv';

  @override
  String get sqliteViewerEditModeOff => 'Schreibgeschützt';

  @override
  String get sqliteViewerEditModeBanner =>
      'Bearbeitungsmodus: Änderungen werden sofort geschrieben und lassen sich nicht rückgängig machen.';

  @override
  String get sqliteViewerReadOnlyNotice =>
      'Schreibgeschützt. Für Änderungen den Bearbeitungsmodus aktivieren.';

  @override
  String get sqliteViewerSnapshotNotice =>
      'Es wird auf einer Kopie gearbeitet — Änderungen erreichen die Originaldatei nicht.';

  @override
  String get sqliteViewerInternalNotice =>
      'Eine ToolLab-Datenbank, schreibgeschützt als Kopie geöffnet.';

  @override
  String get sqliteViewerEnableEditTitle => 'Bearbeitungsmodus aktivieren?';

  @override
  String get sqliteViewerEnableEditMessage =>
      'Schreibvorgänge gehen direkt in die Datenbankdatei und lassen sich nicht rückgängig machen.';

  @override
  String get sqliteViewerEnableEditMessageCopy =>
      'Schreibvorgänge gehen in die Arbeitskopie, nicht in die Originaldatei. Danach eine Kopie speichern, um die Änderungen zu behalten.';

  @override
  String get sqliteViewerEnable => 'Aktivieren';

  @override
  String get sqliteViewerEditNotPossible =>
      'Diese Datenbank lässt sich nicht zum Schreiben öffnen.';

  @override
  String get sqliteViewerEditNotAllowedInternal =>
      'ToolLabs eigene Datenbanken bleiben hier schreibgeschützt.';

  @override
  String get sqliteViewerSaveCopy => 'Geänderte Kopie speichern';

  @override
  String get sqliteViewerSaveCopyFailed =>
      'Die Arbeitskopie ist nicht mehr verfügbar.';

  @override
  String get sqliteViewerSqlHint => 'SELECT * FROM ...';

  @override
  String get sqliteViewerSqlIdle =>
      'Anweisung ausführen, um das Ergebnis zu sehen.';

  @override
  String get sqliteViewerRun => 'Ausführen';

  @override
  String get sqliteViewerQueryEmpty => 'Zuerst eine Anweisung eingeben.';

  @override
  String get sqliteViewerReadOnlyRefusal =>
      'Schreibgeschützt: nur SELECT, EXPLAIN und lesende PRAGMA-Anweisungen laufen.';

  @override
  String get sqliteViewerConfirmWriteTitle => 'Diese Anweisung ausführen?';

  @override
  String get sqliteViewerConfirmWriteMessage =>
      'Sie ändert die Datenbank und lässt sich nicht rückgängig machen.';

  @override
  String sqliteViewerRowsReturned(String count, String ms) {
    return '$count Zeilen in $ms ms';
  }

  @override
  String sqliteViewerRowsAffected(String count, String ms) {
    return '$count Zeilen geändert in $ms ms';
  }

  @override
  String sqliteViewerStatementDone(String ms) {
    return 'Anweisung ausgeführt in $ms ms';
  }

  @override
  String sqliteViewerTruncated(String count) {
    return 'Nur die ersten $count Zeilen werden angezeigt.';
  }

  @override
  String get sqliteViewerSqlError => 'SQL-Fehler';

  @override
  String get toolNameRenphoScale => 'Renpho Waage';

  @override
  String get toolDescRenphoScale =>
      'Lokale MorphoScan-Nova-Körperanalyse, auf diesem Gerät gespeichert';

  @override
  String get renphoStartScan => 'Waage suchen';

  @override
  String get renphoStopScan => 'Stopp';

  @override
  String get renphoGuestScan => 'Gastmessung';

  @override
  String get renphoGuestBadge => 'Gast';

  @override
  String get renphoGuestTitle => 'Gastmessung';

  @override
  String get renphoGuestHint =>
      'Die Waage misst als \"Guest\". Nichts aus dieser Messung wird gespeichert — kein Verlauf, kein Health Connect, keine Synchronisierung.';

  @override
  String get renphoGuestAge => 'Alter (Jahre)';

  @override
  String get renphoGuestStart => 'Messung starten';

  @override
  String get renphoGuestResultTitle => 'Gast-Ergebnis';

  @override
  String get renphoGuestNotSaved =>
      'Dieses Ergebnis existiert nur auf diesem Bildschirm. Als JSON exportieren, um es zu behalten — beim Verlassen wird es verworfen.';

  @override
  String get renphoGuestMeasuredAt => 'Gemessen am';

  @override
  String get renphoGuestExport => 'JSON exportieren';

  @override
  String get renphoStatusIdle =>
      'Stell dich kurz auf die Waage, um sie zu wecken, und starte dann die Suche.';

  @override
  String get renphoStatusDiscovering => 'Suche nach der Waage...';

  @override
  String get renphoStatusConnecting => 'Verbinde...';

  @override
  String get renphoStatusPreparing => 'Messung wird vorbereitet...';

  @override
  String get renphoStatusReady =>
      'Barfuß auf die Waage stellen und beide Griffe halten, bis das Ergebnis erscheint.';

  @override
  String get renphoStatusSaving => 'Messung wird gespeichert...';

  @override
  String get renphoStatusRetrying =>
      'Die Waage hat nicht geantwortet. Einrichtung wird wiederholt...';

  @override
  String get renphoErrorBluetooth =>
      'Bluetooth ist nicht verfügbar oder die Berechtigung wurde verweigert.';

  @override
  String get renphoErrorNotFound =>
      'Keine Waage gefunden. Kurz drauftreten, um sie zu wecken, dann erneut suchen.';

  @override
  String get renphoErrorScan => 'Die Bluetooth-Suche ist fehlgeschlagen.';

  @override
  String get renphoErrorConnect =>
      'Verbindung zur Waage nicht möglich. Kurz drauftreten, um sie zu wecken, dann erneut versuchen.';

  @override
  String get renphoErrorSetup =>
      'Die Waage hat während der Einrichtung nicht mehr geantwortet. Kurz drauftreten, um sie zu wecken, dann erneut suchen.';

  @override
  String get renphoErrorSave => 'Die Messung konnte nicht gespeichert werden.';

  @override
  String get renphoErrorSessionLost =>
      'Die Verbindung zur Waage wurde beendet, bevor die Messung fertig war.';

  @override
  String get renphoPhaseComplete => 'Fertig';

  @override
  String get renphoStatusComplete => 'Messung abgeschlossen und gespeichert.';

  @override
  String get renphoStepWeight => 'Gewicht';

  @override
  String get renphoStepImpedance => 'Griffe';

  @override
  String get renphoStepResult => 'Ergebnis';

  @override
  String get renphoStepHintWeight =>
      'Barfuß auf die Waage stellen und ruhig stehen bleiben.';

  @override
  String get renphoStepHintImpedance =>
      'Beide Griffe fassen, Arme gestreckt, ruhig halten.';

  @override
  String get renphoStepHintComputing =>
      'Körperzusammensetzung wird berechnet...';

  @override
  String get renphoImportTitle => 'Alte Daten importieren';

  @override
  String get renphoImportSubtitle =>
      'Renpho-JSON-Export in die lokale Historie einlesen';

  @override
  String get renphoImportNothing =>
      'In dieser Datei ist nichts zum Importieren.';

  @override
  String renphoImportDone(int added, int duplicates, int skipped) {
    return '$added importiert, $duplicates bereits vorhanden übersprungen, $skipped unbrauchbar.';
  }

  @override
  String get renphoSourceImported => 'Aus einem Export importiert';

  @override
  String get renphoPhaseIdle => 'Inaktiv';

  @override
  String get renphoPhaseDiscovering => 'Suche';

  @override
  String get renphoPhaseConnecting => 'Verbinde';

  @override
  String get renphoPhasePreparing => 'Vorbereitung';

  @override
  String get renphoPhaseReady => 'Messbereit';

  @override
  String get renphoPhaseSaving => 'Speichern';

  @override
  String renphoImportedStored(int count) {
    return 'Zusätzlich $count ältere Messung(en) aus dem Speicher der Waage importiert';
  }

  @override
  String get renphoSyncNow => 'Jetzt synchronisieren';

  @override
  String get renphoSectionLatest => 'Letzte Messung';

  @override
  String get renphoSectionHistory => 'Verlauf';

  @override
  String get renphoDevicesTitle => 'Waage';

  @override
  String get renphoAutoConnect => 'Automatisch verbinden';

  @override
  String get renphoAutoConnectSubtitle =>
      'Mit der bekannten Waage verbinden, sobald sie gefunden wird';

  @override
  String get renphoNoDevices =>
      'Noch keine Waage gefunden. Stell dich kurz drauf, um sie zu wecken.';

  @override
  String get renphoConnect => 'Verbinden';

  @override
  String get renphoConnected => 'Verbunden';

  @override
  String get renphoForgetDevice => 'Diese Waage vergessen';

  @override
  String get renphoNoRememberedDevice => 'Noch keine Waage gekoppelt';

  @override
  String get renphoProfileTitle => 'Messprofil';

  @override
  String get renphoProfileFirstRunHint =>
      'Geschlecht, Größe und Geburtsdatum bestimmen jeden berechneten Wert. Bitte vor der ersten Messung eintragen.';

  @override
  String get renphoProfileName => 'Name';

  @override
  String get renphoProfileNameHelper =>
      'Wird an die Waage gesendet, um den Benutzerplatz zu wählen';

  @override
  String get renphoProfileSex => 'Geschlecht';

  @override
  String get renphoProfileHeight => 'Größe (cm)';

  @override
  String get renphoProfileHeightInvalid =>
      'Bitte eine Größe zwischen 80 und 250 cm eingeben';

  @override
  String get renphoProfileBirthDate => 'Geburtsdatum';

  @override
  String get renphoSexMale => 'Männlich';

  @override
  String get renphoSexFemale => 'Weiblich';

  @override
  String get renphoSettingsTitle => 'Waagen-Einstellungen';

  @override
  String get renphoSyncToHealthConnect => 'In Health Connect schreiben';

  @override
  String get renphoSyncToHealthConnectSubtitle =>
      'Gewicht, Körperfett, Magermasse, Knochenmasse, Körperwasser und Grundumsatz';

  @override
  String get renphoBackendSyncHint =>
      'Die Backend-Synchronisierung folgt dem globalen Schalter in den App-Einstellungen.';

  @override
  String get renphoPublishNow => 'Jetzt übertragen';

  @override
  String get renphoPublishNowSubtitle =>
      'Alle noch nicht übertragenen Messungen in Health Connect schreiben';

  @override
  String get renphoRemoveFromHealthConnect => 'Aus Health Connect entfernen';

  @override
  String get renphoRemoveFromHealthConnectSubtitle =>
      'Alle von dieser App geschriebenen Waagen-Einträge löschen';

  @override
  String get renphoRemoveFromHealthConnectConfirm =>
      'Alle von dieser App in Health Connect geschriebenen Körperanalyse-Einträge löschen? Der lokale Verlauf bleibt erhalten und kann erneut übertragen werden.';

  @override
  String get renphoRemoveFromHealthConnectFailed =>
      'Die Health-Connect-Einträge konnten nicht entfernt werden';

  @override
  String renphoRemoveFromHealthConnectDone(int count) {
    return 'Einträge entfernt; $count Messung(en) koennen erneut übertragen werden';
  }

  @override
  String get renphoPublishNothing => 'Health Connect ist bereits aktuell';

  @override
  String get renphoPublishUnsupported =>
      'Health Connect gibt es nur unter Android';

  @override
  String get renphoPublishDisabled =>
      'Das Schreiben in Health Connect ist ausgeschaltet';

  @override
  String get renphoPublishNoPermission =>
      'Die Schreibberechtigung für Health Connect wurde nicht erteilt';

  @override
  String get renphoPublishThrottled => 'Wurde gerade eben schon übertragen';

  @override
  String renphoPublishFailed(int count) {
    return '$count Messung(en) konnten nicht übertragen werden';
  }

  @override
  String renphoPublishDone(int count) {
    return '$count Messung(en) an Health Connect übertragen';
  }

  @override
  String get renphoMetricWeight => 'Gewicht';

  @override
  String get renphoMetricBodyFat => 'Körperfett';

  @override
  String get renphoMetricMuscle => 'Muskeln';

  @override
  String get renphoMetricBmi => 'BMI';

  @override
  String get renphoMetricBmiOnScale => 'BMI laut Waage';

  @override
  String get renphoMetricFatMass => 'Fettmasse';

  @override
  String get renphoMetricFatFreeMass => 'Fettfreie Masse';

  @override
  String get renphoMetricBodyWater => 'Körperwasser';

  @override
  String get renphoMetricVisceralFat => 'Viszeralwert';

  @override
  String get renphoMetricSkeletalMuscleMass => 'Skelettmuskelmasse';

  @override
  String get renphoMetricProtein => 'Protein';

  @override
  String get renphoMetricLeanSoftTissue => 'Magerweichgewebe';

  @override
  String get renphoMetricSubcutaneousFat => 'Subkutanes Fett';

  @override
  String get renphoMetricBoneMass => 'Knochenmasse';

  @override
  String get renphoMetricBmr => 'Grundumsatz';

  @override
  String get renphoMetricBodyScore => 'Körperwertung';

  @override
  String get renphoMetricBodyType => 'Körpertyp';

  @override
  String get renphoMetricObesityDegree => 'Adipositasgrad';

  @override
  String get renphoMetricWeightControl => 'Gewichtskontrolle';

  @override
  String get renphoMetricTargetWeight => 'Zielgewicht';

  @override
  String get renphoMetricSmi => 'Skelettmuskelindex';

  @override
  String get renphoTrendWeightBodyFat =>
      'Gewicht und Körperfett, letzte 7 Tage';

  @override
  String get renphoTrendMuscleWater =>
      'Muskeln und Körperwasser, letzte 7 Tage';

  @override
  String get renphoHistoryEmpty =>
      'Noch keine Messungen. Alles Gemessene bleibt auf diesem Gerät.';

  @override
  String get renphoDeleteMeasurement => 'Messung löschen';

  @override
  String get renphoDeleteMeasurementConfirm =>
      'Diese Messung löschen? Sie wird bei der nächsten Synchronisierung auch aus dem Backend und aus Health Connect entfernt.';

  @override
  String get renphoSectionReported => 'Von der Waage gemeldet';

  @override
  String get renphoSectionReportedHint =>
      'Diese fünf Werte und die zehn Segmentimpedanzen sind die gesamte Messung. Der Viszeralwert ist eine Gerätekennzahl, keine Fettmasse.';

  @override
  String get renphoSectionExact => 'Exakte Berechnungen';

  @override
  String get renphoSectionModel => 'Renpho-Modell';

  @override
  String get renphoModelUncalibrated =>
      'Diese Koeffizienten stammen aus einem einzigen Profil (männlich, 173 cm). Für einen anderen Körper sind sie ein Anhaltspunkt, keine Messung.';

  @override
  String get renphoSectionSegments => 'Segmentanalyse';

  @override
  String get renphoSectionImpedance => 'Impedanz';

  @override
  String get renphoSectionEnergy => 'Grundumsatz-Schätzungen';

  @override
  String get renphoEnergyHint =>
      'Schätzungen des Ruheumsatzes, kein gemessener Stoffwechsel.';

  @override
  String get renphoSectionPublished => 'Unabhängige veröffentlichte Formeln';

  @override
  String renphoPublishedHint(String ohms) {
    return 'Peer-reviewte Formeln als Gegenprobe. Sie gelten für den 50-kHz-Widerstand, den diese Waage nicht misst; die 50-kHz-Spalte rekonstruiert $ohms Ohm entlang der Cole-Dispersion und ist die schwächste Annahme hier.';
  }

  @override
  String get renphoSectionRecord => 'Datensatz';

  @override
  String get renphoWholeBody20 => 'Ganzkörper bei 20 kHz';

  @override
  String get renphoWholeBody100 => 'Ganzkörper bei 100 kHz';

  @override
  String get renphoImpedanceRatio => 'Verhältnis 100/20 kHz';

  @override
  String get renphoArmDifference => 'Unterschied Arm links/rechts';

  @override
  String get renphoLegDifference => 'Unterschied Bein links/rechts';

  @override
  String get renphoImpedanceHint =>
      'Der Ganzkörperwert nähert den Pfad Arm + Rumpf + Bein an. Das Verhältnis 100/20 kHz ist ein Indikator für Extrazellulärwasser und Zellintegrität.';

  @override
  String get renphoEquation => 'Formel';

  @override
  String get renphoAgeAtScan => 'Alter bei der Messung';

  @override
  String get renphoSource => 'Quelle';

  @override
  String get renphoSourceStored => 'Aus dem Speicher der Waage';

  @override
  String get renphoSourceLive => 'Live-Messung';

  @override
  String get renphoRawPacket => 'Rohpaket';

  @override
  String get renphoCopyPacket => 'Paket kopieren';

  @override
  String get renphoPacketCopied => 'Paket kopiert';

  @override
  String get renphoSegment => 'Segment';

  @override
  String get renphoSegmentMuscle => 'Muskeln';

  @override
  String get renphoSegmentOfStandard => 'Vom Standard';

  @override
  String get renphoSegmentFat => 'Fett';

  @override
  String get renphoSegmentLeftArm => 'Arm links';

  @override
  String get renphoSegmentRightArm => 'Arm rechts';

  @override
  String get renphoSegmentLeftLeg => 'Bein links';

  @override
  String get renphoSegmentRightLeg => 'Bein rechts';

  @override
  String get renphoSegmentTrunk => 'Rumpf';

  @override
  String get renphoSegmentMuscleOfStandard => 'Muskeln vom Standard';

  @override
  String get renphoSegmentFatOfStandard => 'Fett vom Standard';

  @override
  String get renphoSegmentMapHint =>
      'Tippe auf einen Körperteil oder seine Beschriftung für die vollständige Aufschlüsselung.';

  @override
  String get renphoSegmentTable => 'Alle Segmente als Tabelle';

  @override
  String get renphoReportTooltip => 'PDF-Bericht erstellen';

  @override
  String get renphoReportTitle => 'Körperanalyse-Bericht';

  @override
  String get renphoReportGenerated => 'Erstellt';

  @override
  String get renphoReportMeasured => 'Gemessen';

  @override
  String get renphoReportYears => 'Jahre';

  @override
  String get renphoReportAssessment => 'Bewertung';

  @override
  String get renphoReportMetric => 'Messwert';

  @override
  String get renphoReportValue => 'Ergebnis';

  @override
  String get renphoReportReference => 'Referenz';

  @override
  String get renphoReportRating => 'Einstufung';

  @override
  String get renphoReportTrends => 'Letzte 7 Tage';

  @override
  String get renphoReportDisclaimer =>
      'Bioimpedanz-Schätzungen einer Verbraucherwaage, keine klinische Messung. Die Referenzbereiche folgen Bevölkerungsdaten (WHO für den BMI, ACE für den Körperfettanteil, EWGSOP2 für den Muskelindex) und ersetzen keine ärztliche Diagnose.';

  @override
  String get renphoReportFailed => 'Bericht konnte nicht erstellt werden';

  @override
  String get renphoReportNoMeasurement =>
      'Noch keine Messung für einen Bericht';

  @override
  String get renphoAssessmentSegmentMuscle =>
      'Schwächstes Segment vom Standard';

  @override
  String get renphoAssessmentSymmetry => 'Unterschied links/rechts';

  @override
  String get renphoRatingLow => 'Niedrig';

  @override
  String get renphoRatingOptimal => 'Optimal';

  @override
  String get renphoRatingElevated => 'Erhöht';

  @override
  String get renphoRatingHigh => 'Hoch';

  @override
  String get renphoAnalysisTitle => 'Unabhängige Auswertung';

  @override
  String get renphoAnalysisAction => 'Aus Rohimpedanzen neu berechnen';

  @override
  String get renphoAnalysisActionHint =>
      'Diese Messung aus den zehn rohen Segmentimpedanzen mit veröffentlichten Formeln neu aufbauen und mit dem vergleichen, was die Waage gemeldet hat.';

  @override
  String get renphoAnalysisUnavailable =>
      'Diese Messung enthält keine Segmentimpedanz, es gibt also nichts neu zu berechnen.';

  @override
  String get renphoAnalysisOverall => 'Gesamtstatus';

  @override
  String get renphoAnalysisScore => 'Gesamtwert';

  @override
  String get renphoAnalysisScoreHint =>
      'Kein veröffentlichter Index: eine Zusammenfassung, wie viele der Werte unten in ihrem Referenzbereich liegen, gewichtet danach, wie weit die übrigen davon entfernt sind.';

  @override
  String renphoAnalysisSummary(int inRange, int total) {
    return '$inRange von $total Werten liegen im Referenzbereich.';
  }

  @override
  String get renphoAnalysisFindings => 'Werte gegen Referenzbereiche';

  @override
  String get renphoAnalysisWholeBody => 'Ganzkörper, neu berechnet';

  @override
  String get renphoAnalysisSegments => 'Arme, Beine und Rumpf, neu berechnet';

  @override
  String get renphoAnalysisSegmentsHint =>
      'Die absolute Masse stammt aus der Ganzkörperformel; die Aufteilung auf die Segmente folgt dem Volumenleitermodell, in dem das leitende Volumen eines Segments mit dem Quadrat seiner Pfadlänge geteilt durch seine Impedanz geht.';

  @override
  String get renphoAnalysisComparison => 'Wo die Waage abweicht';

  @override
  String get renphoAnalysisComparisonHint =>
      'Die Waage meldet Skelettmuskel, diese Auswertung meldet fettfreies Gewebe — eine positive Differenz ist dort zu erwarten. Unterschiede bei Fett und Wasser sind eine echte Abweichung zwischen zwei Modellen desselben Körpers.';

  @override
  String get renphoAnalysisFrequency => '50-kHz-Rekonstruktion';

  @override
  String get renphoAnalysisFrequencyHint =>
      'Validierte Bioimpedanzformeln gelten für den 50-kHz-Widerstand, den diese Waage nie misst. Zwischen 20 und 100 kHz fällt der Betrag entlang der Cole-Dispersion, nahezu linear über der logarithmierten Frequenz, dort wird interpoliert.';

  @override
  String get renphoAnalysisZ50Cole => 'Cole-Rekonstruktion (verwendet)';

  @override
  String get renphoAnalysisZ50Linear => 'Linear über der Frequenz';

  @override
  String get renphoAnalysisMethod => 'Methode und Quellen';

  @override
  String get renphoAnalysisMethodText =>
      'Jeder Wert hier stammt aus einer veröffentlichten, profilunabhängigen Formel, angewandt auf die rekonstruierte 50-kHz-Impedanz. Zwei Grenzen gelten für alle: Die Waage meldet nur den Betrag und keine Reaktanz, es gibt also keinen Phasenwinkel und keine echte Trennung von Extra- und Intrazellulärwasser; und der Betrag liegt einige Prozent über dem Widerstand, was die Schätzungen des fettfreien Gewebes leicht nach unten verschiebt.';

  @override
  String get renphoAnalysisScaleColumn => 'Waage';

  @override
  String get renphoAnalysisOwnColumn => 'Neu berechnet';

  @override
  String get renphoAnalysisDeltaColumn => 'Differenz';

  @override
  String get renphoAnalysisSegmentLean => 'Fettfreie Masse';

  @override
  String get renphoAnalysisSegmentFat => 'Fettmasse';

  @override
  String get renphoAnalysisSegmentLength => 'Pfadlänge';

  @override
  String get renphoAnalysisZ50 => 'Z bei 50 kHz';

  @override
  String get renphoAnalysisRatio => '100/20 kHz';

  @override
  String get renphoAnalysisVsScaleMuscle => 'ggü. Muskel der Waage';

  @override
  String get renphoMetricTotalBodyWater => 'Gesamtkörperwasser';

  @override
  String get renphoMetricAppendicularLeanMass =>
      'Appendikuläre fettfreie Masse';

  @override
  String get renphoMetricVisceralArea => 'Viszerales Fettareal (geschätzt)';

  @override
  String get renphoMetricVisceralRatingOwn =>
      'Viszeralwert (eigene Schätzung, 1–30)';

  @override
  String get renphoAnalysisVisceralHint =>
      'Keine Verbraucherwaage misst viszerales Fett: Der Strom durchquert den Rumpf als einen einzigen Leiter und kann Fett um die Organe nicht von Fett unter der Haut unterscheiden. Diese Schätzung ist eine anthropometrische Regression über Alter, BMI und Rumpffettmasse, in der allein das Rumpffett ein Impedanzsignal trägt, und ihr Index 1–30 ist nicht der geräteeigene Wert 1–59. Der Verlauf zählt, nicht die Zahl, und niemals als Diagnose. 100 cm² ist die Schwelle, um die herum die kardiometabolische Literatur geschrieben ist.';

  @override
  String get renphoAnalysisFluidModel =>
      'Zwei-Frequenz-Flüssigkeitsmodell (20/100 kHz)';

  @override
  String get renphoAnalysisFluidModelHint =>
      'Direkt aus beiden gemessenen Frequenzen gelesen: Das Paar 20/100 kHz legt eine Cole-Dispersion fest, deren Endpunkte R₀ und R∞ speisen das Hanai-Mischungsmodell, und die fettfreie Masse folgt aus der Hydratation der fettfreien Masse von 73,2 % statt aus einer Populationsregression. Charakteristische Frequenz und Dispersionsexponent sind angenommen, nicht gemessen — R₀ und extrazelluläres Wasser reagieren kaum darauf, intrazelluläres Wasser schon. Das extrazelluläre Verhältnis wird gezeigt, aber nicht bewertet: Da der Betrag |Z| den Widerstand vertritt, liegt sein Niveau einige Punkte zu hoch, sein Verlauf sagt also mehr als sein Wert.';

  @override
  String get renphoAnalysisDualFrequency => '20/100 kHz direkt';

  @override
  String get renphoAnalysisSingleFrequency => '50 kHz rekonstruiert';

  @override
  String get renphoMetricExtracellularWater => 'Extrazelluläres Wasser (ECW)';

  @override
  String get renphoMetricIntracellularWater => 'Intrazelluläres Wasser (ICW)';

  @override
  String get renphoMetricEcwRatio => 'ECW / TBW';

  @override
  String get renphoMetricResistanceZero => 'Widerstand bei 0 Hz (R₀)';

  @override
  String get renphoMetricResistanceInfinity => 'Widerstand bei ∞ (R∞)';

  @override
  String get renphoMetricAppendicularMuscleMass =>
      'Appendikuläre Skelettmuskelmasse';

  @override
  String get renphoMetricAppendicularMuscleIndex =>
      'Appendikulärer Skelettmuskelindex';

  @override
  String get renphoMetricSkeletalMuscleFromLimbs =>
      'Skelettmuskelmasse (aus Extremitäten)';

  @override
  String get renphoMetricFatFreeMassIndex => 'Fettfreie-Masse-Index';

  @override
  String get renphoMetricFatMassIndex => 'Fettmasse-Index';

  @override
  String get renphoMetricHydration => 'Hydratation der fettfreien Masse';

  @override
  String get renphoFindingSegmentBalance => 'Balance links/rechts';

  @override
  String get renphoFindingConductionSpread =>
      'Streuung der Segmentleitfähigkeit';

  @override
  String get renphoFindingAgreement => 'Übereinstimmung mit der Waage';

  @override
  String get renphoOverallExcellent => 'Sehr gut';

  @override
  String get renphoOverallGood => 'Gut';

  @override
  String get renphoOverallFair => 'Gemischt';

  @override
  String get renphoOverallAttention => 'Beachtenswert';

  @override
  String get renphoGuidanceBmi =>
      'Gewicht gegen Größe, mehr nicht. Er sagt nichts darüber, woraus das Gewicht besteht — deshalb liest ein muskulöser Körper hoch, und die Fettwerte unten wiegen schwerer.';

  @override
  String get renphoGuidanceBodyFat =>
      'Fett als Anteil am Körpergewicht. Unterhalb des Bereichs leiden Hormon- und Immunfunktion; oberhalb ist es der Wert, der am stärksten mit dem Stoffwechselrisiko zusammenhängt.';

  @override
  String get renphoGuidanceFatMassIndex =>
      'Fettmasse auf die Größe normiert, so wie der BMI das Gewicht normiert. Er trennt einen schweren, mageren Körper von einem schweren, fetten — was der BMI nicht kann.';

  @override
  String get renphoGuidanceFatFreeMassIndex =>
      'Alles, was nicht Fett ist, auf die Größe normiert. Er zeigt, ob eine Gewichtsänderung Muskel oder Fett bewegt hat, und ist der Wert, den man während einer Diät verfolgt.';

  @override
  String get renphoGuidanceMuscleIndex =>
      'Muskel in Armen und Beinen geteilt durch das Quadrat der Größe — der Index, über den Sarkopenie definiert ist. Unter dem Grenzwert steigen Schwäche, Sturz- und Erholungsrisiko.';

  @override
  String get renphoGuidanceVisceralFat =>
      'Der eigene Score der Waage für Fett um die Organe. Dieses Depot hängt am stärksten mit Blutdruck, Blutzucker und Herz-Kreislauf-Risiko zusammen und reagiert gut auf Bewegung.';

  @override
  String get renphoGuidanceHydration =>
      'Wasser als Anteil der fettfreien Masse liegt nahe an einer biologischen Konstante. Weit daneben heißt meist, dass der Tag ungewöhnlich war — hartes Training, salziges Essen, zu wenig getrunken — und nicht, dass sich der Körper verändert hat.';

  @override
  String get renphoGuidanceSegmentBalance =>
      'Wie weit die beiden Seiten in der fettfreien Masse auseinanderliegen. Eine dauerhafte Lücke deutet auf ein Trainingsungleichgewicht oder eine alte Verletzung hin; eine einmalige liegt oft nur an der Handhaltung.';

  @override
  String get renphoGuidanceConductionSpread =>
      'Wie stark ein Segment im Vergleich zum Rest desselben Körpers anders leitet. Ein herausstechendes Segment kann auf lokale Wassereinlagerung hindeuten — oder schlicht auf schlechten Kontakt an dieser Elektrode.';

  @override
  String get renphoReportSubtitle => 'Bioelektrische Impedanzanalyse';

  @override
  String get renphoReportPerson => 'Person';

  @override
  String renphoReportPage(int page, int pages) {
    return 'Seite $page von $pages';
  }

  @override
  String get renphoReportSummary => 'Zusammenfassung';

  @override
  String get renphoReportKeyValues => 'Kennwerte';

  @override
  String get renphoReportGuidance => 'Wie diese Werte zu lesen sind';

  @override
  String get renphoReportRangePosition => 'Lage im Bereich';

  @override
  String get renphoReportMethodology => 'Methode und Quellen';

  @override
  String get renphoReportMethodologyText =>
      'Die Waage misst das Gewicht und zehn Impedanzbeträge — fünf Körpersegmente bei 20 und 100 kHz — und leitet daraus ihre eigene Körperzusammensetzung ab. Dieser Bericht wiederholt diese Ableitung unabhängig, aus denselben Rohimpedanzen, mit veröffentlichten Formeln, und druckt beides. Wo die beiden abweichen, ist keines eine Referenzmessung: Bioimpedanz schätzt die Zusammensetzung, sie misst sie nicht.';

  @override
  String get renphoReportReferences => 'Quellen';

  @override
  String get renphoReportNoImpedance =>
      'Diese Messung enthält keine Segmentimpedanz, die neu berechneten Abschnitte entfallen daher.';

  @override
  String get renphoReportScaleModel => 'Von der Waage gemeldet';

  @override
  String get treadmillHistoryDeleteTitle => 'Workout löschen?';

  @override
  String get treadmillHistoryDeleteMessage =>
      'Möchtest du diese Trainingseinheit endgültig löschen?';

  @override
  String get treadmillHistoryExportEmpty => 'Keine Einheiten zum Exportieren';

  @override
  String get treadmillHistoryExportSaved =>
      'Workout-Backup in Downloads gespeichert';

  @override
  String treadmillHistoryExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String treadmillHistoryImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get treadmillHistoryJsonLabel => 'JSON-Backup';

  @override
  String get treadmillSimulateDevice => 'Gerät simulieren';

  @override
  String get treadmillConnectedDevices => 'Verbundene Geräte';

  @override
  String get treadmillFallbackName => 'Laufband';

  @override
  String get treadmillHrmFallbackName => 'Herzfrequenzmesser';

  @override
  String treadmillConnectedStatus(String id) {
    return 'Verbunden | $id';
  }

  @override
  String get treadmillDisconnect => 'Trennen';

  @override
  String get treadmillConnect => 'Verbinden';

  @override
  String get treadmillScanTreadmills => 'Laufbänder';

  @override
  String get treadmillScanNoTreadmills => 'Keine Laufbänder gefunden';

  @override
  String get treadmillScanHrms => 'Herzfrequenzmesser';

  @override
  String get treadmillScanNoHrms => 'Keine Herzfrequenzmesser gefunden';

  @override
  String get treadmillHrHistoryTitle => 'Herzfrequenzverlauf';

  @override
  String get treadmillHrHistoryEmpty =>
      'Noch keine Herzfrequenzdaten aufgezeichnet.';

  @override
  String get treadmillHrCurrent => 'Aktuell';

  @override
  String get treadmillHrMax => 'Max';

  @override
  String get treadmillHrMin => 'Min';

  @override
  String get treadmillHrAccumulating =>
      'Daten für das Diagramm werden gesammelt …';

  @override
  String get treadmillLabel => 'Laufband';

  @override
  String get codeHighlightCreateBlankFile => 'Leere Datei erstellen';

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
    return 'Bild konnte nicht verarbeitet werden: $error';
  }

  @override
  String get fastDropNotificationTitle => 'Fast-Drop-Übertragung';

  @override
  String get fastDropUploading => 'Wird hochgeladen';

  @override
  String get fastDropDownloading => 'Wird heruntergeladen';

  @override
  String get sfMorseLiveTranslate => 'Live-Übersetzung';

  @override
  String get sfMorseDecodingAudioFile => 'Audiodatei wird dekodiert …';

  @override
  String get toolNameTextEditor => 'Texteditor';

  @override
  String get toolDescTextEditor =>
      'Textdateien bearbeiten – lokal oder aus dem Netzwerk';

  @override
  String get textEditorOpenTitle => 'Textdatei öffnen';

  @override
  String get textEditorDropSubtitle =>
      'Datei hierher ziehen oder zum Auswählen klicken';

  @override
  String get textEditorTypeLabel => 'Text- und Quellcodedateien';

  @override
  String get textEditorNewBlank => 'Neue Datei';

  @override
  String get textEditorPasteClipboard => 'Text einfügen';

  @override
  String get textEditorClipboardEmpty =>
      'Zwischenablage ist leer oder enthält keinen Text';

  @override
  String get textEditorRecentFiles => 'Zuletzt geöffnet';

  @override
  String get textEditorNoRecentFiles => 'Noch keine zuletzt geöffneten Dateien';

  @override
  String get textEditorReopenFailed =>
      'Datei konnte nicht erneut geöffnet werden';

  @override
  String get textEditorUnsavedTitle => 'Ungespeicherte Änderungen';

  @override
  String get textEditorUnsavedMessage =>
      'Das Dokument hat ungespeicherte Änderungen. Vor dem Schließen speichern?';

  @override
  String get textEditorDiscardChanges => 'Verwerfen';

  @override
  String get textEditorSaveAndClose => 'Speichern & schließen';

  @override
  String get textEditorFileNameTitle => 'Dateiname';

  @override
  String get textEditorSaveAs => 'Speichern unter…';

  @override
  String textEditorSavedTo(Object path) {
    return 'Gespeichert unter $path';
  }

  @override
  String get textEditorFind => 'Suchen';

  @override
  String get textEditorFindHint => 'Suchen';

  @override
  String get textEditorReplaceHint => 'Ersetzen durch';

  @override
  String get textEditorFindNoResults => 'Keine Treffer';

  @override
  String get textEditorFindSearching => 'Suche…';

  @override
  String get textEditorFindPrevious => 'Vorheriger Treffer';

  @override
  String get textEditorFindNext => 'Nächster Treffer';

  @override
  String get textEditorReplaceOne => 'Ersetzen';

  @override
  String get textEditorReplaceAll => 'Alle ersetzen';

  @override
  String get textEditorFindMode => 'Suchmodus';

  @override
  String get textEditorReplaceMode => 'Ersetzen-Modus';

  @override
  String get textEditorUndo => 'Rückgängig';

  @override
  String get textEditorRedo => 'Wiederholen';

  @override
  String get textEditorFontSmaller => 'Kleinere Schrift';

  @override
  String get textEditorFontLarger => 'Größere Schrift';

  @override
  String get textEditorWordWrap => 'Umbruch';

  @override
  String get textEditorSyntaxHighlight => 'Hervorhebung';

  @override
  String get textEditorUnsavedChanges => 'Ungespeicherte Änderungen';

  @override
  String get textEditorRemote => 'Remote';

  @override
  String get textEditorTools => 'Werkzeuge';

  @override
  String get textEditorSettings => 'Einstellungen';

  @override
  String get textEditorDefaultsSubtitle =>
      'Standardwerte beim Öffnen einer Datei';

  @override
  String get textEditorFontSize => 'Schriftgröße';

  @override
  String get commonCut => 'Ausschneiden';

  @override
  String get commonPaste => 'Einfügen';

  @override
  String get textEditorSelectAll => 'Alles auswählen';

  @override
  String get fileManagerChooseDestination => 'Zielordner wählen';

  @override
  String get fileManagerSelectFolder => 'Ordner auswählen';

  @override
  String get fileManagerMoveTitle => 'Ausgewählte Dateien verschieben?';

  @override
  String fileManagerMoveMessage(int count, String folder) {
    return '$count ausgewählte(s) Element(e) nach \"$folder\" verschieben?';
  }

  @override
  String get fileManagerDateToday => 'Heute';

  @override
  String get fileManagerDateYesterday => 'Gestern';

  @override
  String get fileManagerZoomIn => 'Größere Vorschau';

  @override
  String get fileManagerZoomOut => 'Kleinere Vorschau';

  @override
  String get fileManagerUnknownDate => 'Unbekanntes Datum';

  @override
  String get fileManagerDeselectAll => 'Auswahl aufheben';

  @override
  String get fileManagerImagePreviews => 'Bildvorschau';

  @override
  String get fileManagerCropPreviews => 'Kachel ausfüllen';

  @override
  String get fileManagerCropPreviewsHint =>
      'Vorschau quadratisch beschneiden. Aus zeigt das ganze Bild und braucht weniger Speicher.';

  @override
  String get sectionTitleGames => 'Spiele';

  @override
  String get toolNameRicochet => 'Ricochet';

  @override
  String get toolDescRicochet =>
      'Ziele mit springenden Bällen und zerstöre nummerierte Steine.';

  @override
  String get ricochetScore => 'Punkte';

  @override
  String get ricochetBest => 'Rekord';

  @override
  String get ricochetLevel => 'Level';

  @override
  String get ricochetBalls => 'Bälle';

  @override
  String get ricochetPowerMenu => 'Power-ups';

  @override
  String get ricochetRestartLevel => 'Level wiederholen';

  @override
  String get ricochetRecall => 'Zurückrufen';

  @override
  String get ricochetSpeed => 'Tempo';

  @override
  String ricochetSpeedActive(int multiplier) {
    return 'Tempo x$multiplier';
  }

  @override
  String get ricochetGameOver => 'SPIEL VORBEI';

  @override
  String get ricochetNewBest => 'Neuer Rekord!';

  @override
  String ricochetBestScore(int best) {
    return 'Rekord: $best';
  }

  @override
  String ricochetReachedLevel(int level) {
    return 'Level $level erreicht';
  }

  @override
  String get ricochetRetryLevel => 'Level wiederholen';

  @override
  String get ricochetStartOver => 'Neu beginnen';

  @override
  String get ricochetPowerBalls => '+10 Bälle';

  @override
  String get ricochetPowerBallsDesc => 'Fügt deinem Vorrat 10 Bälle hinzu';

  @override
  String get ricochetPowerPierce => 'Durchschlag-Salve';

  @override
  String get ricochetPowerPierceDesc =>
      'Ein Ball bohrt sich geradewegs durch Steine';

  @override
  String get ricochetPowerBomb => 'Bomben-Salve';

  @override
  String get ricochetPowerBombDesc => 'Ein Ball explodiert bei jedem Treffer';

  @override
  String get ricochetPowerClearRow => 'Reihe räumen';

  @override
  String get ricochetPowerClearRowDesc => 'Löscht die unterste Steinreihe';

  @override
  String get ricochetToastPierceArmed => 'DURCHSCHLAG BEREIT';

  @override
  String get ricochetToastBombArmed => 'BOMBE BEREIT';

  @override
  String get ricochetToastRecalled => 'ZURÜCKGERUFEN';

  @override
  String get ricochetToastRowCleared => 'REIHE GERÄUMT';

  @override
  String get ricochetToastPlusOneBall => '+1 BALL';

  @override
  String get ricochetHintDragToAim => 'Zum Zielen ziehen';

  @override
  String get ricochetChipPierce => 'DURCHSCHLAG';

  @override
  String get ricochetChipBomb => 'BOMBE';

  @override
  String ricochetToastPlusBalls(int count) {
    return '+$count BÄLLE';
  }

  @override
  String ricochetToastSpeed(int multiplier) {
    return 'TEMPO x$multiplier';
  }

  @override
  String ricochetToastAutoSpeed(int multiplier) {
    return 'AUTO-TEMPO x$multiplier';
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
  String get ricochetSoundOn => 'Ton an';

  @override
  String get ricochetSoundOff => 'Ton aus';

  @override
  String get ricochetHowToPlay => 'Spielanleitung';

  @override
  String get ricochetHelpTitle => 'Ricochet spielen';

  @override
  String get ricochetHelpText =>
      'Ziehe auf dem Spielfeld und lasse los, um zu zielen und zu feuern. Nach jeder Salve rücken die Steine eine Reihe nach unten. Räume alle Steine ab, bevor einer die rote Linie erreicht.\n\nSammle grüne (+)-Aufsammler für dauerhaft zusätzliche Bälle. Rosa Teilungssteine erzeugen beim Zerstören einen temporären Ball mit abgewinkelter Flugbahn. Power-ups können Bälle hinzufügen, einen Durchschlag-Ball oder einen Explosiv-Ball aktivieren oder die unterste Reihe räumen.\n\nTastatur: Links/Rechts oder A/D zum Zielen, Leertaste oder Eingabe zum Feuern, R ruft Bälle zurück und F beschleunigt eine Salve.';

  @override
  String get toolName2048 => '2048';

  @override
  String get toolDesc2048 =>
      'Wische, um das Spielfeld zu verschieben, gleiche Kacheln zu verschmelzen und eine 2048 aus einem sich füllenden Raster zu holen.';

  @override
  String get twenty48Score => 'Punkte';

  @override
  String get twenty48Best => 'Rekord';

  @override
  String get twenty48Moves => 'Züge';

  @override
  String get twenty48Highest => 'Höchste';

  @override
  String get twenty48Undo => 'Rückgängig';

  @override
  String get twenty48NewGame => 'Neues Spiel';

  @override
  String get twenty48NoMovesLeft => 'KEINE ZÜGE MEHR';

  @override
  String twenty48ReachedTile(int value) {
    return '$value erreicht';
  }

  @override
  String get twenty48NewBest => 'Neuer Rekord!';

  @override
  String twenty48BestScore(int best) {
    return 'Rekord: $best';
  }

  @override
  String get twenty48YouWin => 'GEWONNEN!';

  @override
  String twenty48WinSubtitle(int score) {
    return 'Punkte: $score';
  }

  @override
  String get twenty48KeepPlaying => 'Weiterspielen';

  @override
  String get twenty48SettingsTitle => '2048-Einstellungen';

  @override
  String get twenty48Sound => 'Ton';

  @override
  String get twenty48SoundSubtitle => 'Toneffekte abspielen';

  @override
  String get twenty48Haptics => 'Haptik';

  @override
  String get twenty48HapticsSubtitle => 'Bei Verschmelzungen vibrieren';

  @override
  String get toolNameChainDrop => 'Chain Drop';

  @override
  String get toolDescChainDrop =>
      'Wirf nummerierte Scheiben in einen 7x7-Schacht, löse Reihen auf, die ihrem Wert entsprechen, und jage Kettenreaktionen, bevor dich die aufsteigenden angeschlagenen Scheiben begraben.';

  @override
  String get chaindropScore => 'Punkte';

  @override
  String get chaindropBest => 'Rekord';

  @override
  String get chaindropLevel => 'Level';

  @override
  String get chaindropNewGame => 'Neues Spiel';

  @override
  String get chaindropGameOver => 'SPIEL VORBEI';

  @override
  String get chaindropNewBest => 'Neuer Rekord!';

  @override
  String chaindropBestScore(int best) {
    return 'Rekord: $best';
  }

  @override
  String chaindropLevelReached(int level) {
    return 'Level $level erreicht';
  }

  @override
  String get chaindropSettingsTitle => 'Chain-Drop-Einstellungen';

  @override
  String get chaindropSound => 'Ton';

  @override
  String get chaindropSoundSubtitle => 'Toneffekte abspielen';

  @override
  String get chaindropHaptics => 'Haptik';

  @override
  String get chaindropHapticsSubtitle => 'Bei Treffern und Brüchen vibrieren';

  @override
  String get chaindropFaithfulRules => 'Klassische Regeln';

  @override
  String get chaindropFaithfulRulesSubtitle =>
      'Hebt eine volle untere Reihe an; der zweite Treffer zeigt Zahlen';

  @override
  String get chaindropUndo => 'Letzten Wurf rückgängig machen';

  @override
  String get chaindropPowerMenu => 'Power-ups';

  @override
  String get chaindropPowerClearColumn => 'Spalte leeren';

  @override
  String get chaindropPowerClearColumnDesc =>
      'Leert die höchste Spalte auf dem Feld';

  @override
  String get chaindropPowerDefuse => 'Entschärfen';

  @override
  String get chaindropPowerDefuseDesc =>
      'Entfernt die am stärksten angeschlagene Scheibe';

  @override
  String get chaindropPowerReroll => 'Warteschlange neu würfeln';

  @override
  String get chaindropPowerRerollDesc =>
      'Würfelt alle 3 nächsten Scheiben neu aus';

  @override
  String get chaindropPowerWildDisc => 'Wilde Scheibe';

  @override
  String get chaindropPowerWildDiscDesc =>
      'Deine nächste Scheibe übernimmt die Zahl eines Nachbarn';

  @override
  String get toolNameLumaWell => 'Luma Well';

  @override
  String get toolDescLumaWell =>
      'Platziere leuchtende Kugeln um einen drehenden Schacht und verbinde gleiche Kugeln zu stärkeren Formen.';

  @override
  String get toolNameDriftBloom => 'Drift Bloom';

  @override
  String get toolDescDriftBloom =>
      'Steuere einen treibenden Samen durch Windringe und bringe Blüten zum Blühen.';

  @override
  String get driftBloomScore => 'Punkte';

  @override
  String get driftBloomBest => 'Bestwert';

  @override
  String get driftBloomPetals => 'Blüten';

  @override
  String get driftBloomNewGame => 'Neues Spiel';

  @override
  String driftBloomCombo(int combo) {
    return 'Serie x$combo';
  }

  @override
  String get driftBloomCoachHint =>
      'Ziehe, um den Samen durch die Ringe zu steuern';

  @override
  String get driftBloomSettingsTitle => 'Drift-Bloom-Einstellungen';

  @override
  String get driftBloomHaptics => 'Haptik';

  @override
  String get driftBloomHapticsSubtitle => 'Vibrieren, wenn eine Blüte aufblüht';

  @override
  String get driftBloomSound => 'Ton';

  @override
  String get driftBloomSoundSubtitle => 'Blütenklänge und Umgebungsbrise';

  @override
  String get driftBloomEasyMode => 'Sanfte Brise';

  @override
  String get driftBloomEasyModeSubtitle =>
      'Langsamere Drift und weniger Windringe';

  @override
  String get driftBloomRingLife => 'Ringdauer';

  @override
  String get driftBloomRingLifeSubtitle => 'Wie lange Windringe offen bleiben';

  @override
  String driftBloomRingLifeOptionSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String get driftBloomHelpTitle => 'Anleitung';

  @override
  String get driftBloomHelpSubtitle => 'Steuern, blühen und verketten';

  @override
  String get driftBloomGoal =>
      'Führe den Samen durch Ringe und bringe eine volle Blüte zum Blühen';

  @override
  String get driftBloomHelpSteer => 'Samen steuern';

  @override
  String get driftBloomHelpSteerText =>
      'Berühre und ziehe irgendwo. Der Samen treibt mit der Brise und folgt deinem Finger mit sanftem Zug.';

  @override
  String get driftBloomHelpRings => 'Windringe';

  @override
  String get driftBloomHelpRingsText =>
      'Ringe verblassen mit der Zeit. Der Außenkreis streift nur; die kleine goldene Mitte lässt blühen.';

  @override
  String get driftBloomHelpBloom => 'Blütenblätter';

  @override
  String get driftBloomHelpBloomText =>
      'Fliege durch eine goldene Mitte, um ein Blütenblatt zu öffnen. Geöffnete Blätter umkreisen deinen Samen.';

  @override
  String get driftBloomHelpGolden => 'Goldene Ringe';

  @override
  String get driftBloomHelpGoldenText =>
      'Manche Ringe leuchten ganz golden. Ihre Mitte gibt doppelte Punkte und sprüht mehr Funken.';

  @override
  String get driftBloomHelpCombo => 'Blüten verketten';

  @override
  String get driftBloomHelpComboText =>
      'Blüten innerhalb von 5 Sekunden bilden eine Serie mit bis zu 5x Punkten. Lässt du einen frischen Ring verfallen, endet sie.';

  @override
  String get lumaWellScore => 'Punkte';

  @override
  String get lumaWellBest => 'Bestwert';

  @override
  String get lumaWellMerges => 'Verbindungen';

  @override
  String get lumaWellStage => 'Stufe';

  @override
  String get lumaWellNewGame => 'Neues Spiel';

  @override
  String get lumaWellNewGameConfirmTitle => 'Neues Spiel starten?';

  @override
  String get lumaWellNewGameConfirmText =>
      'Dein aktueller Planet und Punktestand werden ersetzt.';

  @override
  String get lumaWellGameOver => 'SCHACHT VOLL';

  @override
  String get lumaWellNewBest => 'Neuer Bestwert!';

  @override
  String lumaWellBestScore(int best) {
    return 'Bestwert: $best';
  }

  @override
  String lumaWellMergesMade(int merges) {
    return '$merges Verbindungen';
  }

  @override
  String get lumaWellPowerMenu => 'Power-ups';

  @override
  String get lumaWellPulse => 'Impuls';

  @override
  String get lumaWellPulseSubtitle =>
      'Drückt lose Materie weg und schafft Platz';

  @override
  String get lumaWellStabilize => 'Stabilisieren';

  @override
  String get lumaWellStabilizeSubtitle =>
      'Verlangsamt driftende Materie kurzzeitig';

  @override
  String get lumaWellGrow => 'Fokusfeld';

  @override
  String get lumaWellGrowSubtitle => 'Macht die nächsten 3 Fangringe kleiner';

  @override
  String lumaWellPowerMenuCharges(int charges) {
    return 'Power-ups ($charges)';
  }

  @override
  String get lumaWellSettingsTitle => 'Luma-Well-Einstellungen';

  @override
  String get lumaWellSound => 'Ton';

  @override
  String get lumaWellSoundSubtitle => 'Toneffekte abspielen';

  @override
  String get lumaWellHaptics => 'Haptik';

  @override
  String get lumaWellHapticsSubtitle => 'Vibriert beim Verbinden von Kugeln';

  @override
  String get lumaWellEasyMode => 'Sanfter Start';

  @override
  String get lumaWellEasyModeSubtitle =>
      'Startet mit weniger driftenden Kugeln';

  @override
  String get lumaWellUnlimitedPowers => 'Unbegrenzte Power-ups';

  @override
  String get lumaWellUnlimitedPowersSubtitle =>
      'Power-ups ohne Ladungen nutzen';

  @override
  String get lumaWellCaptureTime => 'Fangzeit';

  @override
  String get lumaWellCaptureTimeSubtitle =>
      'Wie lange ein gültiger Ring gehalten wird';

  @override
  String lumaWellCaptureTimeOptionSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String get lumaWellTouchOffset => 'Berührungsversatz';

  @override
  String get lumaWellTouchOffsetSubtitle =>
      'Verschiebt den Fangpunkt weg von deinem Finger';

  @override
  String get lumaWellTouchOffsetDirectionNone => 'Aus';

  @override
  String get lumaWellTouchOffsetDirectionNorth => 'Oben';

  @override
  String get lumaWellTouchOffsetDirectionNorthEast => 'Oben rechts';

  @override
  String get lumaWellTouchOffsetDirectionEast => 'Rechts';

  @override
  String get lumaWellTouchOffsetDirectionSouthEast => 'Unten rechts';

  @override
  String get lumaWellTouchOffsetDirectionSouth => 'Unten';

  @override
  String get lumaWellTouchOffsetDirectionSouthWest => 'Unten links';

  @override
  String get lumaWellTouchOffsetDirectionWest => 'Links';

  @override
  String get lumaWellTouchOffsetDirectionNorthWest => 'Oben links';

  @override
  String get lumaWellTouchOffsetDistance => 'Versatzabstand';

  @override
  String lumaWellTouchOffsetDistancePixels(int pixels) {
    return '${pixels}px';
  }

  @override
  String get lumaWellExpandField => 'Feld erweitern';

  @override
  String get lumaWellExpandFieldSubtitle =>
      'Nächste 3 Ringe sind größer, aber langsamer';

  @override
  String get lumaWellFocusField => 'Fokusfeld';

  @override
  String get lumaWellFocusFieldSubtitle =>
      'Nächste 3 Ringe sind kleiner, aber schneller';

  @override
  String get lumaWellThinField => 'Feld ausdünnen';

  @override
  String get lumaWellThinFieldSubtitle =>
      'Entfernt die äußersten 25 % der schwebenden Kugeln';

  @override
  String get lumaWellGoal =>
      'Verbinde passende Materie und nähre den wachsenden Planeten';

  @override
  String get lumaWellHelpTitle => 'Spielanleitung';

  @override
  String get lumaWellHelpSubtitle => 'Fangen, verbinden und wachsen';

  @override
  String get lumaWellHelpCapture => 'Gruppe fangen';

  @override
  String get lumaWellHelpCaptureText =>
      'Halte zwei oder mehr nahe Kugeln gedrückt. Werte dürfen sich höchstens um eins unterscheiden: 1 und 2 funktionieren, 1 und 3 nicht.';

  @override
  String get lumaWellHelpHold => '1,5 Sekunden halten';

  @override
  String get lumaWellHelpHoldText =>
      'Halte den Ring 1,5 Sekunden still. Unterscheiden sich höchster und niedrigster Wert um mehr als eins, scheitert die Verbindung.';

  @override
  String get lumaWellHelpGrow => 'Planeten wachsen lassen';

  @override
  String get lumaWellHelpGrowText =>
      'Verbundene Materie fliegt zum Planeten. Erreiche jedes Massenziel für eine neue Stufe und eine Power-up-Ladung.';

  @override
  String get lumaWellHelpChallenge => 'Feld verwalten';

  @override
  String get lumaWellHelpChallengeText =>
      'Neue Kugelwerte und schnelleres Spawnen erschweren passende Gruppen. Nutze Power-ups bei einem vollen Feld.';

  @override
  String get lumaWellHelpValues => 'Werte-Freischaltung';

  @override
  String get lumaWellHelpValuesText =>
      'Stufe 1 beginnt mit 1 und 2. Die Stufen 2, 3, 4 und 5 fügen 3, 4, 5 und 6 hinzu. Höher als 6 geht es nicht.';

  @override
  String get lumaWellHelpPowerOrb => 'Power-Kugel';

  @override
  String get lumaWellHelpPowerOrbText =>
      'Sternkugeln passen zu jedem Wertebereich, benötigen aber mindestens zwei normale Kugeln im Ring. Gold gibt eine Ladung, Cyan erweitert die nächsten 3 Ringe und Violett fokussiert die nächsten 3 Ringe.';

  @override
  String get lumaWellPowerOrbCollected =>
      'Power-Kugel gefangen: +1 Power-up-Ladung';

  @override
  String get lumaWellExpandOrbCollected =>
      'Erweiterungs-Kugel gefangen: Nächste 3 Ringe sind größer und langsamer';

  @override
  String get lumaWellFocusOrbCollected =>
      'Fokus-Kugel gefangen: Nächste 3 Ringe sind kleiner und schneller';

  @override
  String get lumaWellStatsTitle => 'Lauf-Statistik';

  @override
  String get lumaWellBestCombo => 'Beste Serie';

  @override
  String get lumaWellAccuracy => 'Fanggenauigkeit';

  @override
  String get lumaWellAttempts => 'Fangversuche';

  @override
  String get lumaWellVolatileDrained =>
      'Volatile Materie hat die Verschmelzung entwertet und die Serie beendet';

  @override
  String get lumaWellHelpVolatile => 'Volatile Materie';

  @override
  String get lumaWellHelpVolatileText =>
      'Dunkle ✕-Kugeln passen zu jedem Wertebereich, geben aber keine Planetenmasse, schmälern die Ausbeute und beenden deine Serie. Verschmelze schnell, bevor sie in deinen Ring treiben.';

  @override
  String get lumaWellHelpCombo => 'Serien-Bonus';

  @override
  String get lumaWellHelpComboText =>
      'Verschmelzungen innerhalb von 6 Sekunden bilden eine Serie, die Punkte bis zu 5x multipliziert. Eine volatile Kugel oder eine lange Pause setzt sie zurück.';

  @override
  String get lumaWellCoachHint => 'Berühre eine Kugelgruppe und halte';

  @override
  String get toolNameVoiceDistorter => 'Stimmenverzerrer';

  @override
  String get toolDescVoiceDistorter =>
      'Nimm einen Stimmclip auf und verfremde ihn mit lustigen Effekten';

  @override
  String get voiceDistorterModeClip => 'Clip';

  @override
  String get voiceDistorterModeLive => 'Live';

  @override
  String get voiceDistorterTapToRecord => 'Zum Aufnehmen tippen';

  @override
  String get voiceDistorterTapToStop => 'Zum Stoppen tippen';

  @override
  String get voiceDistorterHoldToTalk => 'Halten zum Sprechen';

  @override
  String get voiceDistorterRecording => 'Aufnahme läuft…';

  @override
  String get voiceDistorterNoClipHint =>
      'Nimm einen kurzen Clip auf und probiere unten einen Effekt';

  @override
  String get voiceDistorterPlay => 'Abspielen';

  @override
  String get voiceDistorterStop => 'Stopp';

  @override
  String get voiceDistorterReRecord => 'Neu aufnehmen';

  @override
  String get voiceDistorterClipTooShort =>
      'Zu kurz — Taste beim Sprechen gedrückt halten';

  @override
  String get voiceDistorterClipFailed =>
      'Die Aufnahme konnte nicht geladen werden';

  @override
  String get voiceDistorterSaveClip => 'Clip speichern';

  @override
  String get voiceDistorterExportFormatTitle => 'Speichern als';

  @override
  String get voiceDistorterFormatUncompressed => 'Unkomprimiert, größte Datei';

  @override
  String get voiceDistorterFormatCompressed => 'Komprimiert, kleine Datei';

  @override
  String get voiceDistorterFormatLossless => 'Verlustfrei, komprimiert';

  @override
  String get voiceDistorterExporting => 'Wird gerendert…';

  @override
  String get voiceDistorterExportFailed => 'Clip konnte nicht gerendert werden';

  @override
  String get voiceDistorterPresetsTitle => 'Effekte';

  @override
  String get voiceDistorterCustomTitle => 'Eigene Einstellungen';

  @override
  String get voiceDistorterPitch => 'Tonhöhe';

  @override
  String get voiceDistorterFormant => 'Formant';

  @override
  String get voiceDistorterRobot => 'Roboter';

  @override
  String get voiceDistorterEcho => 'Echo';

  @override
  String get voiceDistorterReverb => 'Hall';

  @override
  String get voiceDistorterLofi => 'Lo-Fi';

  @override
  String get voiceDistorterDistortion => 'Verzerrung';

  @override
  String get voiceDistorterSaveAsPreset => 'Als Preset speichern';

  @override
  String get voiceDistorterSavePresetTitle => 'Preset speichern';

  @override
  String get voiceDistorterPresetNameLabel => 'Preset-Name';

  @override
  String get voiceDistorterDeletePresetTitle => 'Preset löschen?';

  @override
  String voiceDistorterDeletePresetMessage(String name) {
    return '„$name“ löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get voiceDistorterMicDenied => 'Mikrofonzugriff verweigert';

  @override
  String get voiceDistorterMicUnavailable => 'Mikrofon nicht verfügbar';

  @override
  String get voiceDistorterPresetChipmunk => 'Streifenhörnchen';

  @override
  String get voiceDistorterPresetHelium => 'Helium';

  @override
  String get voiceDistorterPresetDeepVoice => 'Tiefe Stimme';

  @override
  String get voiceDistorterPresetGiant => 'Riese';

  @override
  String get voiceDistorterPresetRobot => 'Roboter';

  @override
  String get voiceDistorterPresetCyborg => 'Cyborg';

  @override
  String get voiceDistorterPresetAlien => 'Alien';

  @override
  String get voiceDistorterPresetTelephone => 'Telefon';

  @override
  String get voiceDistorterPresetRadio => 'Radio';

  @override
  String get voiceDistorterPresetGhost => 'Geist';

  @override
  String get voiceDistorterPresetMonster => 'Monster';

  @override
  String get voiceDistorterPresetDarkLord => 'Dunkler Lord';

  @override
  String get toolNameDepot => 'Depot';

  @override
  String get toolDescDepot => 'Depotübersicht und Broker-PDF-Import für Parqet';

  @override
  String get depotTabOverview => 'Übersicht';

  @override
  String get depotTabAllocation => 'Verteilung';

  @override
  String get depotTabImport => 'PDF-Import';

  @override
  String get depotTabActivities => 'Aktivitäten';

  @override
  String get depotTabWishlist => 'Wunschliste';

  @override
  String get depotWishlistAddTitle => 'Zur Wunschliste hinzufügen';

  @override
  String get depotWishlistAdd => 'Wertpapier hinzufügen';

  @override
  String get depotWishlistRefresh => 'Kurse aktualisieren';

  @override
  String get depotWishlistCopy => 'Wunschliste als Bild kopieren';

  @override
  String get depotWishlistCopied => 'Wunschliste in die Zwischenablage kopiert';

  @override
  String get depotWishlistCopyFailed =>
      'Wunschliste konnte nicht kopiert werden';

  @override
  String get depotWishlistSearchHint => 'Nach Name, Kürzel oder ISIN suchen';

  @override
  String get depotWishlistShowEuro => 'Kurse in Euro anzeigen';

  @override
  String get depotWishlistEuroSwitchHint =>
      'Umgerechnete Kurse sind Schätzwerte (≈).';

  @override
  String get depotWishlistLinkIsin => 'ISIN zum bestehenden Eintrag hinzufügen';

  @override
  String get depotWishlistEmpty => 'Deine Wunschliste ist leer';

  @override
  String get depotWishlistEmptyHint =>
      'Aktien, ETFs und Krypto beobachten, ohne sie ins Portfolio aufzunehmen.';

  @override
  String get depotWishlistNoResults => 'Keine passenden Wertpapiere.';

  @override
  String get depotWishlistSearchFailed =>
      'Suche fehlgeschlagen. Verbindung prüfen.';

  @override
  String get depotWishlistLoadFailed =>
      'Die Wunschliste konnte nicht geladen werden. Öffne die App erneut, um es noch einmal zu versuchen.';

  @override
  String get depotWishlistAddFailed =>
      'Das Wertpapier konnte nicht hinzugefügt werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get depotWishlistAlreadyAdded => 'Auf der Wunschliste';

  @override
  String get depotWishlistRemove => 'Von der Wunschliste entfernen';

  @override
  String get depotWishlistRemoveFailed =>
      'Das Wertpapier konnte nicht entfernt werden.';

  @override
  String get depotWishlistQuoteFailed => 'Kurs nicht verfügbar';

  @override
  String get depotWishlistPrice => 'Kurs';

  @override
  String get depotWishlistOriginalPrice => 'Börsenkurs';

  @override
  String get depotWishlistEuroPrice => 'Kurs in EUR (ca.)';

  @override
  String get depotWishlistNativeHistory =>
      'Diagramm und Renditen in der Börsenwährung';

  @override
  String get depotWishlistHistoryLoading => 'Kursverlauf wird geladen …';

  @override
  String get depotWishlistHistoryUnavailable => 'Kursverlauf nicht verfügbar.';

  @override
  String depotHoldingDayTrend(String symbol, String currency) {
    return 'Letzte 24 Stunden · Yahoo $symbol · $currency';
  }

  @override
  String get depotWishlistFxNote =>
      'Der EUR-Kurs verwendet den aktuellen Wechselkurs. Historische Kurse und Renditen sind in der Börsenwährung.';

  @override
  String get depotWishlistFxUnavailable =>
      'EUR-Wechselkurs nicht verfügbar; angezeigt wird die Börsenwährung.';

  @override
  String get depotWishlistToday => 'Heute';

  @override
  String get depotWishlistAddedPrice => 'Kurs beim Hinzufügen';

  @override
  String get depotWishlistAddedOn => 'Hinzugefügt am';

  @override
  String get depotWishlistSinceAdded => 'Seit dem Hinzufügen';

  @override
  String get depotWishlistDayRange => 'Tagesspanne';

  @override
  String get depotWishlistYearRange => '52-Wochen-Spanne';

  @override
  String get depotWishlistChart => 'Kurs, letzte 12 Monate';

  @override
  String get depotWishlistRange1m => '1 Monat';

  @override
  String get depotWishlistRange6m => '6 Monate';

  @override
  String get depotWishlistRange1y => '1 Jahr';

  @override
  String get depotConnectTitle => 'Parqet verbinden';

  @override
  String get depotConnectBody =>
      'Melde dich mit deinem Parqet-Konto an, um Depots, Positionen und Aktivitäten auf diesem Gerät zu spiegeln.';

  @override
  String get depotConnectAction => 'Einrichten';

  @override
  String get depotNoDataYet => 'Noch keine Daten synchronisiert';

  @override
  String get depotAllPortfolios => 'Alle Depots';

  @override
  String depotLastSync(String time) {
    return 'Synchronisiert $time';
  }

  @override
  String get depotNeverSynced => 'Noch nie synchronisiert';

  @override
  String get depotSyncNow => 'Jetzt synchronisieren';

  @override
  String get depotWorkSyncText => 'Synchronisiere mit Parqet…';

  @override
  String get depotWorkAllocationText => 'Lade Aufteilungsdaten…';

  @override
  String get depotSettingsTitle => 'Parqet-Verbindung';

  @override
  String get depotSettingsSectionParqet => 'Parqet-Integration';

  @override
  String get depotSettingsIntro =>
      'Lege in der Parqet-Entwicklerkonsole eine private Integration mit Lese- und Schreibzugriff an (Schreiben dient zum Hochladen importierter PDFs), trage die Redirect-URL unten ein und füge hier ihre Client-ID ein.';

  @override
  String get depotSettingsOpenConsole => 'Entwicklerkonsole öffnen';

  @override
  String get depotSettingsClientId => 'Client-ID';

  @override
  String get depotSettingsRedirectUri => 'Redirect-URL';

  @override
  String get depotSettingsCopied => 'Kopiert';

  @override
  String get depotSettingsConnect => 'Mit Parqet verbinden';

  @override
  String get depotSettingsReconnect => 'Neu verbinden';

  @override
  String get depotSettingsConnecting => 'Warte auf die Anmeldung im Browser…';

  @override
  String get depotSettingsDisconnect => 'Trennen';

  @override
  String get depotSettingsDisconnectConfirm =>
      'Parqet-Anmeldung entfernen? Die synchronisierten Daten bleiben als Offline-Kopie auf diesem Gerät.';

  @override
  String get depotSettingsConnected => 'Verbunden';

  @override
  String get depotSettingsNotConnected => 'Nicht verbunden';

  @override
  String get depotSettingsGrantedAccess => 'Erteilter Zugriff';

  @override
  String get depotSettingsAccessReadWrite => 'Lesen und Schreiben';

  @override
  String get depotSettingsAccessReadOnly =>
      'Nur Lesen – zum Hochladen neu verbinden';

  @override
  String get depotSettingsSectionSync => 'Synchronisierung';

  @override
  String get depotExportSection => 'Daten';

  @override
  String get depotExportTitle => 'Alle Daten exportieren';

  @override
  String get depotExportSubtitle =>
      'Alle synchronisierten Tabellen als SQLite-Datenbank und CSV-Dateien in einer ZIP, nutzbar ohne Parqet';

  @override
  String get depotExportDone => 'Daten exportiert';

  @override
  String get depotClearDataTitle => 'Lokale Daten löschen';

  @override
  String get depotClearDataSubtitle =>
      'Entfernt alle synchronisierten Depotdaten von diesem Gerät. Watchlist und Parqet-Anmeldung bleiben';

  @override
  String get depotClearDataConfirm =>
      'Alle Depotdaten auf diesem Gerät löschen, inklusive Positionen, Transaktionen, Dividenden, Logos und Allokationsdaten? Das kann nicht rückgängig gemacht werden. Exportiere die Daten vorher, wenn du eine Kopie behalten willst. Solange eine Verbindung besteht, lädt die nächste Synchronisierung alles erneut von Parqet.';

  @override
  String get depotClearDataAction => 'Löschen';

  @override
  String get depotClearDataDone => 'Lokale Daten gelöscht';

  @override
  String get depotReportPdf => 'PDF-Bericht';

  @override
  String get depotReportFailed => 'PDF-Bericht konnte nicht erstellt werden';

  @override
  String get depotReportTitle => 'Depotbericht';

  @override
  String depotReportCreated(String time) {
    return 'Erstellt $time';
  }

  @override
  String get depotReportWithSold => 'inkl. verkaufter';

  @override
  String depotReportSorted(String sort) {
    return 'sortiert nach $sort';
  }

  @override
  String depotMoversTitle(String period) {
    return 'Größte Bewegungen ($period)';
  }

  @override
  String get depotMoversCopy => 'Als Bild kopieren';

  @override
  String get depotMoversCopied => 'Bewegungen in die Zwischenablage kopiert';

  @override
  String get depotMoversCopyFailed => 'Bewegungen konnten nicht kopiert werden';

  @override
  String depotReportHoldings(int count, String period) {
    return 'Positionen ($count) · $period';
  }

  @override
  String get depotReportDetails => 'Gesamtwerte je Position';

  @override
  String get depotReportColHolding => 'Position';

  @override
  String get depotReportColPrice => 'Kurs';

  @override
  String get depotReportColUnrealized => 'Unrealisiert';

  @override
  String get depotReportColRealized => 'Realisiert';

  @override
  String get depotReportColSince => 'Seit';

  @override
  String get depotReportTotal => 'Summe';

  @override
  String get depotReportDisclaimer =>
      'Werte von Parqet zum Stand der letzten Synchronisierung, in Depotwährung. Gewinn und Rendite je Position gelten für den gewählten Zeitraum; die Gesamtwerte-Tabelle umfasst die gesamte Historie. Keine Anlageberatung.';

  @override
  String depotReportPage(int page, int pages) {
    return 'Seite $page von $pages';
  }

  @override
  String get depotLogosTitle => 'Logos der Positionen';

  @override
  String get depotLogosDescription =>
      'Parqet-Logos zur Offline-Nutzung herunterladen. Scrollen lädt nie Bilder; die Synchronisierung nur mit automatischem Laden.';

  @override
  String get depotLogosDownload => 'Fehlende Logos herunterladen';

  @override
  String get depotLogosAuto => 'Neue Logos automatisch laden';

  @override
  String get depotLogosAutoDescription =>
      'Lädt nach jeder Synchronisierung die Logos von Positionen, die noch keins haben.';

  @override
  String depotLogosCached(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Logos auf diesem Gerät gespeichert',
      one: '1 Logo auf diesem Gerät gespeichert',
    );
    return '$_temp0';
  }

  @override
  String depotLogosProgress(int completed, int total) {
    return '$completed von $total bearbeitet';
  }

  @override
  String depotLogosFailed(int count) {
    return '$count Logos konnten nicht heruntergeladen werden. Tippen, um fehlende Logos erneut zu laden.';
  }

  @override
  String get depotLogosCacheError =>
      'Der Logo-Cache konnte nicht gelesen oder gespeichert werden. Zum Wiederholen tippen.';

  @override
  String get depotSyncAllTitle => 'Alle Daten neu synchronisieren';

  @override
  String get depotSyncAllSubtitle =>
      'Liest alle Aktivitäten erneut aus Parqet, etwa nachdem dort Buchungen gelöscht wurden';

  @override
  String get depotSettingsBackgroundTitle => 'Hintergrund-Sync';

  @override
  String get depotSettingsBackgroundSubtitle =>
      'Depotwerte aus Parqet abrufen, während die App geschlossen ist';

  @override
  String get depotLoginBrowserTitle => 'Parqet verbunden';

  @override
  String get depotLoginInAppTitle => 'Mit Parqet verbinden';

  @override
  String get depotLoginBrowserBody =>
      'Du kannst diesen Tab schließen und zu ToolLab zurückkehren.';

  @override
  String get depotSettingsClientIdRequired =>
      'Zuerst die Client-ID der Integration eingeben.';

  @override
  String get depotParqetPairClientTitle => 'Parqet-Client-ID eingeben';

  @override
  String get depotParqetPairReceive => 'Am Telefon anmelden';

  @override
  String get depotParqetPairReceiveHint =>
      'Öffne auf deinem Telefon ToolLab › Depot › Parqet-Verbindung › Anmeldung an einen Fernseher senden und scanne diesen Code. Beide Geräte müssen im selben Netzwerk sein.';

  @override
  String get depotParqetPairNoNetwork =>
      'Dieses Gerät hat keine Netzwerkadresse, um die Anmeldung zu empfangen.';

  @override
  String get depotParqetPairFailed =>
      'Die Anmeldung des Telefons konnte nicht abgeschlossen werden. Schließe dies und versuche es erneut.';

  @override
  String get depotParqetPairSendTitle => 'Anmeldung an einen Fernseher senden';

  @override
  String get depotParqetPairSendSubtitle =>
      'Scanne den Code, den ein Fernseher unter Am Telefon anmelden anzeigt';

  @override
  String get depotParqetPairSendHint =>
      'Scanne den Code am Fernseher, gib die Client-ID deiner Parqet-Integration ein und melde dich an. Die Antwort wird verschlüsselt über dein lokales Netzwerk gesendet.';

  @override
  String get depotParqetPairInvalidCode => 'Das ist kein Parqet-Anmeldecode.';

  @override
  String get depotParqetPairSent => 'Anmeldung an den Fernseher gesendet';

  @override
  String get depotParqetPairSendFailed =>
      'Der Fernseher war nicht erreichbar. Prüfe, ob beide Geräte im selben Netzwerk sind.';

  @override
  String get depotKpiValue => 'Wert';

  @override
  String get depotKpiNetInvested => 'Netto investiert';

  @override
  String depotKpiOnNetInvested(String percent) {
    return '$percent auf netto investiert';
  }

  @override
  String depotKpiCostBasis(String amount) {
    return 'Einstandswert $amount';
  }

  @override
  String get depotKpiInvestedInfo =>
      'Netto investiert: alle Käufe minus alle Verkaufserlöse, also das eigene Geld, das noch im Depot steckt. Realisierte Gewinne sind schon herausgerechnet.\n\nEinstandswert: Kaufpreis der aktuell gehaltenen Positionen, wie Parqet ihn zeigt. Er enthält noch Verkaufsgewinne, die wieder angelegt wurden.';

  @override
  String get depotKpiTotalGain => 'Gesamtgewinn';

  @override
  String get depotKpiUnrealized => 'Unrealisierte Rendite';

  @override
  String get depotKpiRealized => 'Realisierte Gewinne';

  @override
  String get depotKpiDividends => 'Dividenden';

  @override
  String get depotKpiXirr => 'IZF (p.a.)';

  @override
  String get depotKpiTtwror => 'TTWROR';

  @override
  String get depotKpiCosts => 'Gebühren & Steuern';

  @override
  String depotKpiTtwrorDetail(String percent) {
    return 'TTWROR $percent';
  }

  @override
  String get depotKpiValueInfo =>
      'Marktwert aller offenen Positionen am Ende des gewählten Zeitraums.';

  @override
  String get depotKpiTotalGainInfo =>
      'Kursgewinne der offenen Positionen, realisierte Gewinne aus Verkäufen und Dividenden im gewählten Zeitraum, nach Gebühren und Steuern. Die Zeile darunter setzt ihn ins Verhältnis zum netto investierten Geld.';

  @override
  String get depotKpiUnrealizedInfo =>
      'Kursgewinn der noch gehaltenen Positionen im gewählten Zeitraum, in Prozent und darunter in Euro. Realisiert wird er erst beim Verkauf.';

  @override
  String get depotKpiReturnInfo =>
      'IZF (interner Zinsfuß, p.a.): deine persönliche Jahresrendite. Er berücksichtigt, wann und wie viel Geld du eingezahlt oder entnommen hast, wie der Zins eines Sparkontos.\n\nTTWROR (True Time-Weighted Rate of Return): die Rendite des gewählten Zeitraums, bei der alle Ein- und Auszahlungen herausgerechnet sind. Sie misst nur, wie gut die Positionen gelaufen sind, und ist mit Fonds und Indizes vergleichbar.';

  @override
  String get depotKpiRealizedInfo =>
      'Gewinne und Verluste aus Verkäufen im gewählten Zeitraum, nach Gebühren und Steuern.';

  @override
  String get depotKpiDividendsInfo =>
      'Ausgeschüttete Dividenden und Zinsen im gewählten Zeitraum, nach Steuern.';

  @override
  String get depotKpiCostsInfo =>
      'Ordergebühren und gezahlte Steuern im gewählten Zeitraum.';

  @override
  String get depotChartTitle => 'Depotwert';

  @override
  String get depotChartValue => 'Wert';

  @override
  String get depotChartInvested => 'Netto investiert';

  @override
  String get depotChartChange => 'Veränderung';

  @override
  String get depotChartGain => 'Performance';

  @override
  String get depotDetailSector => 'Sektor';

  @override
  String get depotDetailIndustry => 'Branche';

  @override
  String get depotDetailCountry => 'Land';

  @override
  String get depotDetailDividendYield => 'Erwartete Dividendenrendite';

  @override
  String get depotDetailDividendFrequency => 'Ausschüttungsrhythmus';

  @override
  String get depotDetailNextExDate => 'Nächster Ex-Tag';

  @override
  String get depotDetailNextPayDate => 'Nächster Zahltag';

  @override
  String get depotRangeToday => 'Heute';

  @override
  String get depotRange7d => '7T';

  @override
  String get depotRange1m => '1M';

  @override
  String get depotRange3m => '3M';

  @override
  String get depotRangeYtd => 'YTD';

  @override
  String get depotRange1y => '1J';

  @override
  String get depotRange3y => '3J';

  @override
  String get depotRangeMax => 'Max';

  @override
  String get depotAllocationTitle => 'Aufteilung';

  @override
  String get depotAllocationRefresh =>
      'Fehlende Aufteilungsdaten aktualisieren';

  @override
  String get depotAllocationByRegion => 'Nach Region';

  @override
  String depotAllocationUsdExposure(String share, String loss) {
    return '≈ $share in USD · 10 % schwächerer Dollar ≈ $loss';
  }

  @override
  String get depotAllocationBySector => 'Nach Sektor';

  @override
  String get depotAllocationByIndustry => 'Nach Branche';

  @override
  String get depotAllocationPositions => 'Gewichtung nach Position';

  @override
  String get depotAllocationUnclassified => 'Nicht klassifiziert';

  @override
  String get depotAllocationOtherIndustries => 'Übrige Branchen';

  @override
  String get depotAllocationFundRest => 'ETFs & Fonds (übrige Bestände)';

  @override
  String get depotAllocationEmpty =>
      'Es gibt keine offenen Positionen für die Aufteilung.';

  @override
  String get depotRegionNorthAmerica => 'Nordamerika';

  @override
  String get depotRegionSouthAmerica => 'Südamerika';

  @override
  String get depotRegionEurope => 'Europa';

  @override
  String get depotRegionAsia => 'Asien';

  @override
  String get depotRegionOceania => 'Ozeanien';

  @override
  String get depotRegionAfrica => 'Afrika';

  @override
  String get depotRegionOther => 'Sonstige';

  @override
  String get depotSectorTechnology => 'Technologie';

  @override
  String get depotSectorFinancialServices => 'Finanzdienstleistungen';

  @override
  String get depotSectorConsumerCyclical => 'Zyklischer Konsum';

  @override
  String get depotSectorConsumerDefensive => 'Nicht-zyklischer Konsum';

  @override
  String get depotSectorHealthcare => 'Gesundheit';

  @override
  String get depotSectorIndustrials => 'Industrie';

  @override
  String get depotSectorEnergy => 'Energie';

  @override
  String get depotSectorBasicMaterials => 'Grundstoffe';

  @override
  String get depotSectorCommunicationServices => 'Kommunikation';

  @override
  String get depotSectorUtilities => 'Versorger';

  @override
  String get depotSectorRealEstate => 'Immobilien';

  @override
  String get depotSectorConsumerGoods => 'Konsumgüter';

  @override
  String get depotXRayTitle => 'Durchschau (X-Ray)';

  @override
  String get depotXRayNote =>
      'Direkt gehaltene Aktien plus die größten Positionen deiner ETFs und Fonds, gewichtet nach Positionswert.';

  @override
  String get depotXRayDirect => 'Direkt gehalten';

  @override
  String depotXRayFundShare(String percent) {
    return '$percent des Fonds';
  }

  @override
  String depotXRaySources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'über $count Positionen',
      one: 'über 1 Position',
    );
    return '$_temp0';
  }

  @override
  String get depotXRayUncovered => 'Übrige Fondsbestände';

  @override
  String depotXRayShowAll(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get depotXRayShowLess => 'Weniger anzeigen';

  @override
  String get depotFundCostTitle => 'Laufende Kosten';

  @override
  String get depotFundCostNav => 'Kosten';

  @override
  String get depotFundCostFundRatio => 'Ø TER Fonds';

  @override
  String get depotFundCostDepotRatio => 'Ø TER Depot';

  @override
  String get depotFundCostYearly => 'Kosten pro Jahr';

  @override
  String depotFundCostMissing(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fonds ohne TER-Angabe: $names',
      one: '1 Fonds ohne TER-Angabe: $names',
    );
    return '$_temp0';
  }

  @override
  String get depotDetailExpenseRatio => 'TER';

  @override
  String depotDetailExpenseRatioValue(String ratio, String cost) {
    return '$ratio · ≈ $cost pro Jahr';
  }

  @override
  String get depotOverlapTitle => 'ETF-Überschneidung';

  @override
  String get depotOverlapNote =>
      'Wie stark deine ETFs und Fonds dieselben Unternehmen halten. Tippe auf ein Paar für die gemeinsamen Positionen.';

  @override
  String depotOverlapShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemeinsame Positionen',
      one: '1 gemeinsame Position',
      zero: 'Keine gemeinsamen Positionen',
    );
    return '$_temp0';
  }

  @override
  String get depotOverlapLevelLow => 'Geringe Überschneidung';

  @override
  String get depotOverlapLevelModerate => 'Mittlere Überschneidung';

  @override
  String get depotOverlapLevelHigh => 'Hohe Überschneidung';

  @override
  String depotOverlapCoverage(String percent) {
    return 'Größte Positionen decken $percent des Fonds ab';
  }

  @override
  String get depotOverlapLowerBound =>
      'Verglichen werden nur die veröffentlichten größten Positionen, die tatsächliche Überschneidung ist meist höher.';

  @override
  String get depotOverlapNone =>
      'Diese Fonds teilen keine ihrer veröffentlichten größten Positionen.';

  @override
  String get depotOverlapHeldDirectly => 'Auch direkt gehalten';

  @override
  String get depotAllocationDataTitle => 'Allokationsdaten';

  @override
  String get depotAllocationDataDescription =>
      'Sektor, Region und ETF-Bestände werden auf diesem Gerät gespeichert. Aktualisieren lädt nur neue oder unvollständige Positionen.';

  @override
  String get depotAllocationDataReload => 'Alle Allokationsdaten neu laden';

  @override
  String depotAllocationDataCount(int count, int total) {
    return '$count von $total Positionen klassifiziert';
  }

  @override
  String get depotAllocationDataFetching => 'Allokationsdaten werden geladen…';

  @override
  String get depotIncomeTitle => 'Dividenden & Zinsen (12 Monate)';

  @override
  String depotIncomeTotal(String amount) {
    return 'Summe $amount';
  }

  @override
  String depotIncomeMedian(String amount) {
    return 'Median $amount';
  }

  @override
  String depotIncomeAverage(String amount) {
    return 'Ø $amount';
  }

  @override
  String depotHoldingsTitle(int count) {
    return 'Positionen ($count)';
  }

  @override
  String get depotHoldingsSearch => 'Name oder ISIN suchen';

  @override
  String get depotHoldingsShowSold => 'Verkauft';

  @override
  String get depotHoldingsSort => 'Sortieren';

  @override
  String get depotHoldingsEmpty => 'Keine Positionen passen zum Filter';

  @override
  String depotHoldingShares(String shares) {
    return '$shares Stück';
  }

  @override
  String get depotHoldingSold => 'Verkauft';

  @override
  String get depotHoldingMoveUp => 'Nach oben';

  @override
  String get depotHoldingMoveDown => 'Nach unten';

  @override
  String get depotSortValue => 'Wert';

  @override
  String get depotSortGain => 'Gewinn';

  @override
  String get depotSortGainPercent => 'Rendite %';

  @override
  String get depotSortName => 'Name';

  @override
  String get depotSortCustom => 'Eigene';

  @override
  String get depotKindStock => 'Aktie';

  @override
  String get depotKindStocks => 'Aktien';

  @override
  String get depotKindPartDividend => 'Mit Dividende';

  @override
  String get depotKindPartNoDividend => 'Ohne Dividende';

  @override
  String get depotKindPartDistributing => 'Ausschüttend';

  @override
  String get depotKindPartAccumulating => 'Thesaurierend';

  @override
  String get depotKindEtf => 'ETF';

  @override
  String get depotKindEtfs => 'ETFs';

  @override
  String get depotKindEtc => 'ETC';

  @override
  String get depotKindEtcs => 'ETCs';

  @override
  String get depotKindFund => 'Fonds';

  @override
  String get depotKindFunds => 'Fonds';

  @override
  String get depotKindBond => 'Anleihe';

  @override
  String get depotKindBonds => 'Anleihen';

  @override
  String get depotDetailNominal => 'Nominale';

  @override
  String get depotDetailBondPurchasePrice => 'Ø Kaufkurs je 100 Nominale';

  @override
  String get depotDetailBondPrice => 'Kurs je 100 Nominale';

  @override
  String get depotDetailCoupon => 'Kupon';

  @override
  String get depotDetailMaturity => 'Fälligkeit';

  @override
  String get depotDetailCoupons => 'Kupons (gesamt)';

  @override
  String get depotDetailIssuer => 'Emittent';

  @override
  String get depotDetailUnderlying => 'Basiswert';

  @override
  String get depotDetailSettlement => 'Lieferung';

  @override
  String get depotDetailSettlementPhysical => 'Physisch';

  @override
  String get depotDetailSettlementCash => 'Barausgleich';

  @override
  String get depotDetailTerm => 'Laufzeit';

  @override
  String get depotDetailOpenEnded => 'Unbefristet';

  @override
  String get depotDetailSpread => 'Spread';

  @override
  String get depotDetailNextCoupon => 'Nächster Kupon';

  @override
  String depotDetailMaturityCallable(String date) {
    return '$date (kündbar)';
  }

  @override
  String get depotDetailYieldToMaturity => 'Rendite p. a. bis Fälligkeit';

  @override
  String get depotDetailCurrentYield => 'Laufende Verzinsung';

  @override
  String get depotDetailDuration => 'Modified Duration';

  @override
  String get depotDetailBondQuote => 'Kurs in % (onvista)';

  @override
  String get depotDetailType => 'Typ';

  @override
  String get depotDetailIsin => 'ISIN';

  @override
  String get depotDetailSymbol => 'Symbol';

  @override
  String get depotDetailShares => 'Anteile';

  @override
  String get depotDetailPurchasePrice => 'Ø Kaufkurs';

  @override
  String get depotDetailCurrentPrice => 'Aktueller Kurs';

  @override
  String get depotDetailQuoteAt => 'Kurs vom';

  @override
  String get depotDetailPurchaseValue => 'Einstandswert';

  @override
  String get depotDetailCurrentValue => 'Aktueller Wert';

  @override
  String get depotDetailWeight => 'Gewichtung';

  @override
  String depotDetailPeriodGain(String period) {
    return 'Gewinn ($period)';
  }

  @override
  String depotDetailPeriodReturn(String period) {
    return 'Rendite ($period)';
  }

  @override
  String get depotDetailUnrealized => 'Unrealisiert (gesamt)';

  @override
  String get depotDetailRealized => 'Realisiert (gesamt)';

  @override
  String get depotDetailDividends => 'Dividenden (gesamt)';

  @override
  String get depotDetailFirstActivity => 'Erste Aktivität';

  @override
  String get depotDetailExchange => 'Börse';

  @override
  String get depotDetailPreviousClose => 'Schlusskurs Vortag';

  @override
  String depotDetailStartPrice(String period) {
    return 'Kurs zu Beginn ($period)';
  }

  @override
  String get depotChartLive => 'aktuell';

  @override
  String get depotYearTitle => 'Realisiert pro Jahr';

  @override
  String get depotMoversPercent => 'Rendite %';

  @override
  String get depotMoversAmount => 'Beitrag';

  @override
  String get depotHoldingTotalGain => 'Gewinn und Erträge gesamt';

  @override
  String get depotHoldingShowSales => 'Verkäufe anzeigen';

  @override
  String get depotHoldingAddToWishlist => 'Zur Wunschliste';

  @override
  String get depotHoldingInWishlist => 'Auf der Wunschliste';

  @override
  String get depotHoldingOpenDetails => 'Details';

  @override
  String get depotHoldingDetailsOpenFailed =>
      'Browser konnte nicht geöffnet werden';

  @override
  String get depotDetailsLinkTitle => 'Links zu Details';

  @override
  String depotDetailsLinkDescription(String placeholders) {
    return 'Webseite, die bei einer aufgeklappten Position in der Übersicht geöffnet wird. Leer lassen, um die Schaltfläche auszublenden. Platzhalter: $placeholders';
  }

  @override
  String get depotDetailsLinkEtf => 'ETF-URL';

  @override
  String get depotDetailsLinkEtc => 'ETC-URL';

  @override
  String get depotDetailsLinkFund => 'Fonds-URL';

  @override
  String get depotDetailsLinkStock => 'Aktien-URL';

  @override
  String get depotDetailsLinkBond => 'Anleihen-URL';

  @override
  String get depotSalesTitle => 'Verkäufe im Detail';

  @override
  String get depotSalesProceeds => 'Netto-Verkaufserlös';

  @override
  String get depotSalesKnownGain => 'Bekannte realisierte Gewinne';

  @override
  String get depotSalesLargestGains => 'Größte Gewinne · bis zu 3 Verkäufe';

  @override
  String get depotSalesLargestLosses => 'Größte Verluste · bis zu 3 Verkäufe';

  @override
  String depotSalesMissingGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bei $count Verkäufen fehlt der Gewinn.',
      one: 'Bei 1 Verkauf fehlt der Gewinn.',
    );
    return '$_temp0';
  }

  @override
  String get depotFeesTitle => 'Gebühren im Detail';

  @override
  String get depotFeesTotal => 'Gebühren gesamt';

  @override
  String get depotFeesTrades => 'Trades';

  @override
  String depotFeesFree(int count) {
    return '$count frei';
  }

  @override
  String get depotFeesAverage => 'Ø je Trade';

  @override
  String get depotFeesRate => 'Gebührenquote am Volumen';

  @override
  String depotFeesBuys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Käufe',
      one: '1 Kauf',
    );
    return '$_temp0';
  }

  @override
  String depotFeesSells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verkäufe',
      one: '1 Verkauf',
    );
    return '$_temp0';
  }

  @override
  String depotFeesOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonstige Buchungen',
      one: '1 sonstige Buchung',
    );
    return '$_temp0';
  }

  @override
  String get depotFeesByBroker => 'Nach Broker';

  @override
  String get depotFeesUnknownBroker => 'Broker unbekannt';

  @override
  String get depotFeesPriciest => 'Teuerste Trades · Gebühr in % des Volumens';

  @override
  String depotFeesPreviousYear(String total, String change) {
    return 'Vorjahr: $total ($change)';
  }

  @override
  String get depotDividendHistoryTitle => 'Gebuchte Dividenden nach Jahr';

  @override
  String depotDividendHistoryChange(String value) {
    return 'zum Vorjahr: $value';
  }

  @override
  String depotDividendHistoryShare(String value) {
    return 'Anteil: $value';
  }

  @override
  String depotYearRealized(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verkäufe',
      one: '1 Verkauf',
    );
    return 'Realisierte Gewinne ($_temp0)';
  }

  @override
  String get depotYearIncomeTotal => 'Gewinne und Erträge gesamt';

  @override
  String depotYearNetLabel(String label) {
    return '$label (netto)';
  }

  @override
  String get depotYearTaxes => 'Gezahlte Steuern';

  @override
  String get depotYearFees => 'Gezahlte Gebühren';

  @override
  String get depotYearCostsSeparate =>
      'Kostenübersicht · nicht erneut abziehen';

  @override
  String depotYearUnknownCurrency(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Buchungen haben eine unbekannte Währung und sind nicht in den Summen enthalten.',
      one:
          '1 Buchung hat eine unbekannte Währung und ist nicht in den Summen enthalten.',
    );
    return '$_temp0';
  }

  @override
  String get depotAssetSecurity => 'Wertpapiere';

  @override
  String get depotAssetCrypto => 'Krypto';

  @override
  String get depotAssetCommodity => 'Rohstoffe';

  @override
  String get depotAssetCash => 'Cash';

  @override
  String get depotAssetCustom => 'Sonstige';

  @override
  String get depotAssetInsurance => 'Versicherungen';

  @override
  String get depotAssetP2p => 'P2P-Kredite';

  @override
  String get depotAssetRealEstate => 'Immobilien';

  @override
  String get depotActivitiesSearch => 'Position oder Broker suchen';

  @override
  String get depotActivitiesChooseRange => 'Zeitraum wählen';

  @override
  String get depotActivitiesStartDate => 'Startdatum wählen';

  @override
  String get depotActivitiesEndDate => 'Enddatum wählen';

  @override
  String get depotActivitiesClearRange => 'Datumsfilter entfernen';

  @override
  String depotActivitiesRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get depotActivitiesExport => 'Gefilterte CSV exportieren';

  @override
  String get depotActivitiesEmpty => 'Keine Aktivitäten passen zum Filter';

  @override
  String depotActivitiesCount(int count) {
    return '$count Aktivitäten';
  }

  @override
  String get depotTabDividends => 'Dividenden';

  @override
  String depotDividendSource(String date) {
    return 'Dividendendaten: Yahoo Finance · $date';
  }

  @override
  String get depotDividendSourceNever => 'Dividendendaten noch nicht geladen';

  @override
  String get depotDividendRefresh => 'Dividendendaten neu laden';

  @override
  String get depotDividendDataTitle => 'Dividendendaten';

  @override
  String get depotDividendDataDescription =>
      'Dividendenhistorie und kommende Termine von Yahoo Finance werden auf diesem Gerät gespeichert. Eine Position wird von selbst neu geholt, sobald ihre Daten einen Tag alt sind; Neu laden holt alle Positionen.';

  @override
  String get depotDividendDataFetching => 'Dividendendaten werden geladen…';

  @override
  String depotDividendFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Positionen konnten nicht geladen werden',
      one: '1 Position konnte nicht geladen werden',
    );
    return '$_temp0';
  }

  @override
  String get depotDividendLoading => 'Lade Dividendendaten…';

  @override
  String get depotDividendNone =>
      'Noch keine Dividenden. Buchungen kommen aus Parqet, künftige Termine von Yahoo Finance.';

  @override
  String get depotDividendReceived12m => 'Erhalten (12 Mon.)';

  @override
  String depotDividendReceivedYear(String year) {
    return 'Erhalten $year';
  }

  @override
  String get depotDividendExpected12m => 'Erwartet (12 Mon.)';

  @override
  String get depotDividendYield => 'Erwartete Rendite';

  @override
  String get depotDividendStatusBooked => 'Verbucht';

  @override
  String get depotDividendStatusMissing => 'Nicht verbucht';

  @override
  String get depotDividendStatusUpcoming => 'Angekündigt';

  @override
  String get depotDividendStatusProjected => 'Prognose';

  @override
  String get depotDividendMissingTitle => 'Gezahlt, aber nicht verbucht';

  @override
  String get depotDividendMissingHint =>
      'Am Ex-Tag waren Stücke im Depot und der übliche Zahltag ist vorbei, aber in Parqet fehlt die Buchung.';

  @override
  String get depotDividendCalendarTitle => 'Dividendenkalender';

  @override
  String get depotDividendPrevYear => 'Vorheriges Jahr';

  @override
  String get depotDividendNextYear => 'Nächstes Jahr';

  @override
  String depotDividendYearTotal(String amount) {
    return 'Jahressumme (netto) $amount';
  }

  @override
  String get depotDividendMonthEmpty => 'Keine Dividenden in diesem Monat';

  @override
  String get depotDividendYearsTitle => 'Dividenden pro Jahr (netto)';

  @override
  String get depotFlowTitle => 'Wachstum pro Jahr';

  @override
  String get depotFlowNewMoney => 'Neues Geld';

  @override
  String get depotFlowMarket => 'Marktgewinn';

  @override
  String get depotFlowValueChange => 'Wertänderung';

  @override
  String get depotFlowDividends => 'Dividenden';

  @override
  String get depotFlowModeAmount => 'Betrag';

  @override
  String get depotFlowModeReturn => 'Rendite %';

  @override
  String get depotTaxTitle => 'Freibetrag & Verluste';

  @override
  String depotTaxFree(String free, String allowance) {
    return '$free von $allowance noch frei';
  }

  @override
  String depotTaxUsedUp(String taxes) {
    return 'Freibetrag ausgeschöpft · $taxes Steuer';
  }

  @override
  String depotTaxOffsettable(String amount) {
    return '$amount offene Verluste verrechenbar';
  }

  @override
  String get depotTaxIncome => 'Dividenden & Zinsen';

  @override
  String get depotTaxStockGains => 'Gewinne Aktien';

  @override
  String get depotTaxOtherGains => 'Gewinne Sonstige';

  @override
  String get depotTaxPaid => 'Steuer gezahlt';

  @override
  String get depotTaxExempt => 'Teilfreistellung Fonds';

  @override
  String get depotTaxSettingsTitle => 'Steuern';

  @override
  String get depotTaxSettingsDescription =>
      'Für die Freibetrag-Karte in Aktivitäten. Den Basiszins der Vorabpauschale veröffentlicht das BMF jedes Jahr im Januar.';

  @override
  String get depotTaxAllowance => 'Sparerpauschbetrag';

  @override
  String depotTaxBaseRate(String year) {
    return 'Basiszins $year';
  }

  @override
  String get depotTaxBaseRateFetch => 'Von der Bundesbank laden';

  @override
  String depotTaxBaseRateFetched(String date, String rate) {
    return '$date: $rate';
  }

  @override
  String get depotTaxBaseRateApply => 'Übernehmen';

  @override
  String get depotTaxBaseRateFetchFailed => 'Bundesbank nicht erreichbar';

  @override
  String depotTaxBaseRateNone(String year) {
    return 'Noch keine Daten für $year';
  }

  @override
  String depotTaxAdvanceLumpSummary(String amount, String tax) {
    return '≈ $amount Vorabpauschale im Januar · ≈ $tax Steuer';
  }

  @override
  String depotTaxAdvanceLumpTitle(String year) {
    return 'Vorabpauschale Januar $year';
  }

  @override
  String get depotTaxLosers => 'Im Minus';

  @override
  String depotFlowYearSummary(
    String year,
    String newMoney,
    String market,
    String dividends,
  ) {
    return '$year: $newMoney neues Geld · $market Marktgewinn · $dividends Dividenden';
  }

  @override
  String depotFlowTotalSummary(
    String capital,
    String market,
    String dividends,
  ) {
    return 'Gesamt: $capital netto investiert ·$market Marktgewinn · $dividends Dividenden';
  }

  @override
  String get depotNavMovers => 'Bewegungen';

  @override
  String get depotNavGrowth => 'Wachstum';

  @override
  String get depotNavPlans => 'Sparpläne';

  @override
  String get depotPlansTitle => 'Sparpläne';

  @override
  String depotPlansSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sparpläne',
      one: '1 Sparplan',
    );
    return '$_temp0 · $amount pro Monat';
  }

  @override
  String depotPlansNext(String date, int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sparpläne',
      one: '1 Sparplan',
    );
    return 'Nächste Ausführung um den $date · $_temp0, $amount';
  }

  @override
  String depotPlansOverdue(String names) {
    return 'Ausführung fehlt: $names';
  }

  @override
  String depotPlansMissedMonth(String month) {
    return 'Keine Ausführung im $month';
  }

  @override
  String get depotPlansInvested => 'Über Sparpläne investiert';

  @override
  String get depotPlansOneOff => 'Einmalkäufe';

  @override
  String get depotPlansPerYear => 'Sparpläne pro Jahr';

  @override
  String depotPlansAroundDay(int day) {
    return 'Um den $day.';
  }

  @override
  String depotPlansRun(String amount, String since, int runs) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs Ausführungen',
      one: '1 Ausführung',
    );
    return '$amount · seit $since · $_temp0';
  }

  @override
  String depotPlansFirstPlan(String date) {
    return 'erster Sparplan $date';
  }

  @override
  String get depotPlansHint =>
      'Erkannt an gleich hohen Käufen in aufeinanderfolgenden Monaten, nicht vom Broker bestätigt. Investierte Beträge enthalten beendete Sparpläne. Tippe auf einen Sparplan für seine Käufe.';

  @override
  String get depotHoldingSavingsPlan => 'Sparplan';

  @override
  String depotHoldingSavingsPlanValue(String amount, int day) {
    return '$amount pro Monat, um den $day.';
  }

  @override
  String get depotNavHighsLows => 'Hochs & Tiefs';

  @override
  String get depotHighsLowsTitle => 'Hochs und Tiefs';

  @override
  String get depotDrawdownModeDrops => 'Rückgänge';

  @override
  String get depotDrawdownModeRises => 'Anstiege';

  @override
  String depotRiseStrongest(String percent, String date, String duration) {
    return 'Stärkster Anstieg: $percent ab $date, $duration';
  }

  @override
  String get depotRiseCurrent => 'Aktueller Anstieg';

  @override
  String depotRiseCurrentValue(String percent, String date) {
    return '$percent seit $date';
  }

  @override
  String depotRiseCount(String percent) {
    return 'Anstiege ab $percent';
  }

  @override
  String get depotRiseAverage => 'Durchschnittliche Dauer';

  @override
  String depotRiseUntil(String date) {
    return 'bis $date';
  }

  @override
  String get depotRiseOngoing => 'läuft';

  @override
  String depotRiseHint(String percent) {
    return 'Vom Tief eines gelisteten Rückgangs bis zum Hoch, an dem der nächste beginnt. Die Rendite ist aus dem Max-Chart ohne Ein- und Auszahlungen berechnet; der Betrag ist die Wertänderung abzüglich neuen Geldes. Gelistet sind Anstiege ab $percent, die stärksten zuerst.';
  }

  @override
  String get depotDrawdownAtHigh => 'Auf Allzeithoch';

  @override
  String depotDrawdownBelowHigh(String percent, String date, String duration) {
    return '$percent unter dem Hoch vom $date · $duration';
  }

  @override
  String depotDrawdownDeepest(String percent, String year, String duration) {
    return 'Tiefster: $percent im Jahr $year, erholt nach $duration';
  }

  @override
  String depotDrawdownDeepestOpen(String percent, String date) {
    return 'Tiefster: $percent seit $date, noch nicht erholt';
  }

  @override
  String get depotDrawdownCurrent => 'Aktuell';

  @override
  String depotDrawdownCount(String percent) {
    return 'Rückgänge ab $percent';
  }

  @override
  String get depotDrawdownAverageRecovery => 'Durchschnittliche Erholungszeit';

  @override
  String depotDrawdownLow(String date) {
    return 'Tief $date';
  }

  @override
  String depotDrawdownBack(String date) {
    return 'erholt $date';
  }

  @override
  String get depotDrawdownStillBelow => 'noch darunter';

  @override
  String depotDrawdownDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String depotDrawdownMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String depotDrawdownHint(String percent) {
    return 'Parqets Drawdown über die ganze Historie, ohne Ein- und Auszahlungen. Gelistet sind Rückgänge ab $percent, die tiefsten zuerst. Ältere Chartpunkte sind wöchentlich, Daten können daher einige Tage abweichen.';
  }

  @override
  String get depotNavRisk => 'Risiko';

  @override
  String get depotNavHoldings => 'Positionen';

  @override
  String get depotDividendExpectedLegend => 'Erwartet';

  @override
  String get depotDividendPositionsTitle => 'Dividenden je Position';

  @override
  String get depotDividendNavMissing => 'Nicht verbucht';

  @override
  String get depotDividendNavCalendar => 'Kalender';

  @override
  String get depotDividendNavYears => 'Pro Jahr';

  @override
  String get depotDividendNavIncome => 'Erträge';

  @override
  String get depotDividendNavPositions => 'Je Position';

  @override
  String get depotDividendNavChanges => 'Änderungen';

  @override
  String get depotReportOverview => 'Übersicht';

  @override
  String get depotYearReviewPdf => 'Jahresrückblick (PDF)';

  @override
  String depotYearReviewTitle(String year) {
    return 'Jahresrückblick $year';
  }

  @override
  String depotYearReviewUntil(String date) {
    return 'Stand $date';
  }

  @override
  String get depotYearReviewStart => 'Wert Jahresanfang';

  @override
  String get depotYearReviewEnd => 'Wert Jahresende';

  @override
  String get depotYearReviewReturn => 'Rendite (zeitgewichtet)';

  @override
  String get depotYearReviewMonths => 'Monatsrenditen';

  @override
  String depotYearReviewDeepest(String depth, String peak, String low) {
    return 'Tiefster Rückgang: $depth ($peak – $low)';
  }

  @override
  String get depotYearReviewBest => 'Beste Positionen';

  @override
  String get depotYearReviewWorst => 'Schwächste Positionen';

  @override
  String get depotYearReviewActivity => 'Käufe & Verkäufe';

  @override
  String depotYearReviewBuys(int count) {
    return '$count Käufe';
  }

  @override
  String depotYearReviewSells(int count) {
    return '$count Verkäufe';
  }

  @override
  String depotYearReviewPayments(int count) {
    return '$count Zahlungen, netto';
  }

  @override
  String get depotYearReviewTaxes => 'Steuern & Gebühren';

  @override
  String get depotYearReviewFees => 'Gebühren';

  @override
  String get depotYearReviewUsedUp => 'ausgeschöpft';

  @override
  String get depotYearReviewDisclaimer =>
      'Werte von Parqet zum Stand der letzten Synchronisierung, in Depotwährung. Die Rendite ist zeitgewichtet aus dem gespeicherten Chart, ausgezahlte Dividenden zählen als Ertrag. Rendite je Position, Freibetrag und Dividendenänderungen nur für das laufende Jahr. Keine Anlage- oder Steuerberatung.';

  @override
  String depotDividendChangesTitle(String year) {
    return 'Dividendenänderungen $year';
  }

  @override
  String depotDividendChangesSummary(int raised, int cut) {
    return '$raised erhöht · $cut gekürzt';
  }

  @override
  String depotDividendNext(String date) {
    return 'nächste $date';
  }

  @override
  String depotDividendLastPerShare(String amount) {
    return 'zuletzt $amount/Stück';
  }

  @override
  String depotDividendYieldShort(String value) {
    return 'Rendite $value';
  }

  @override
  String depotDividendPerYear(String amount) {
    return '$amount/Jahr';
  }

  @override
  String depotDividendReceivedShort(String amount) {
    return '$amount erhalten';
  }

  @override
  String depotDividendGross(String amount) {
    return 'brutto $amount';
  }

  @override
  String depotDividendExDate(String date) {
    return 'Ex $date';
  }

  @override
  String get depotDividendFreqMonthly => 'monatlich';

  @override
  String get depotDividendFreqQuarterly => 'quartalsweise';

  @override
  String get depotDividendFreqSemiannual => 'halbjährlich';

  @override
  String get depotDividendFreqAnnual => 'jährlich';

  @override
  String get depotDividendFreqIrregular => 'unregelmäßig';

  @override
  String get depotDividendDetailStatus => 'Status';

  @override
  String get depotDividendDetailBookedOn => 'Gebucht am';

  @override
  String get depotDividendDetailPayDate => 'Zahltag';

  @override
  String get depotDividendDetailExDate => 'Ex-Tag';

  @override
  String get depotDividendDetailPerShare => 'Je Stück';

  @override
  String get depotDividendDetailGross => 'Brutto';

  @override
  String get depotDividendDetailDeductions => 'Steuern & Gebühren';

  @override
  String get depotDividendDetailNet => 'Netto';

  @override
  String depotDividendNoteMissing(String exDate, String shares) {
    return 'Am Ex-Tag $exDate lagen $shares Stück im Depot, aber Parqet hat von 5 Tagen davor bis 75 Tage danach keine Dividendenbuchung für diese Position.';
  }

  @override
  String get depotDividendNoteUpcoming =>
      'Ex-Tag laut Yahoo Finance; der Zahltag ist aus dem üblichen Abstand deines Brokers geschätzt.';

  @override
  String get depotDividendNoteProjected =>
      'Aus dem Zahlungsrhythmus hochgerechnet; Datum und Betrag sind geschätzt.';

  @override
  String get depotDividendNoteEstimatedAmount =>
      'Betrag je Stück aus einer früheren Zahlung übernommen.';

  @override
  String get depotDividendNoteNet =>
      'Brutto zum heutigen Wechselkurs, netto nach deiner bisherigen Steuerquote.';

  @override
  String depotDividendListSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlungen',
      one: '1 Zahlung',
    );
    return '$_temp0 · netto $amount';
  }

  @override
  String get depotDividendListEmpty => 'Keine Zahlungen';

  @override
  String get depotUploadAction => 'An Parqet senden';

  @override
  String get depotUploadTitle => 'An Parqet senden';

  @override
  String get depotUploadPortfolio => 'Depot';

  @override
  String depotUploadSinglePortfolio(String name) {
    return 'Depot: $name';
  }

  @override
  String depotUploadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen werden angelegt',
      one: '1 Buchung wird angelegt',
      zero: 'Nichts Neues zu senden',
    );
    return '$_temp0';
  }

  @override
  String depotUploadExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sind schon in Parqet und werden übersprungen',
      one: '1 ist schon in Parqet und wird übersprungen',
    );
    return '$_temp0';
  }

  @override
  String get depotUploadHint =>
      'Jede Buchung trägt eine aus dem Dokument gebildete ID, daher erzeugt dasselbe PDF zweimal gesendet keine Doppelbuchung.';

  @override
  String get depotUploadConfirm => 'Senden';

  @override
  String depotUploadDone(int uploaded, int existing, int rejected) {
    return 'Gesendet: $uploaded · schon in Parqet: $existing · abgelehnt: $rejected';
  }

  @override
  String get depotUploadNeedsWriteTitle => 'Schreibzugriff nötig';

  @override
  String get depotUploadNeedsWrite =>
      'Die aktuelle Parqet-Anmeldung darf nur lesen. Erlaube der Integration in der Parqet-Entwicklerkonsole Schreibzugriff und verbinde dich danach in den Einstellungen neu.';

  @override
  String get depotUploadNotConnected =>
      'Verbinde dich zuerst in den Einstellungen mit Parqet, inklusive Schreibzugriff.';

  @override
  String get depotUploadNoPortfolio =>
      'Kein Parqet-Depot gefunden. Bitte zuerst synchronisieren.';

  @override
  String get depotUploadStatusSent => 'An Parqet gesendet';

  @override
  String get depotUploadStatusExisting => 'Schon in Parqet';

  @override
  String get depotUploadStatusRejected => 'Von Parqet abgelehnt';

  @override
  String depotTxNet(String amount) {
    return 'netto $amount';
  }

  @override
  String get depotTxBuy => 'Kauf';

  @override
  String get depotTxSell => 'Verkauf';

  @override
  String get depotTxDividend => 'Dividende';

  @override
  String get depotTxInterest => 'Zinsen';

  @override
  String get depotTxTransferIn => 'Einbuchung';

  @override
  String get depotTxTransferOut => 'Ausbuchung';

  @override
  String get depotTxFeesTaxes => 'Gebühren & Steuern';

  @override
  String get depotTxDeposit => 'Einzahlung';

  @override
  String get depotTxWithdrawal => 'Auszahlung';

  @override
  String get depotErrorNotConnected => 'Nicht mit Parqet verbunden';

  @override
  String get depotErrorUnauthorized =>
      'Die Parqet-Anmeldung ist abgelaufen, bitte neu verbinden';

  @override
  String get depotErrorDenied => 'Der Zugriff wurde in Parqet nicht erlaubt';

  @override
  String get depotErrorScopeNotAllowed =>
      'Die Parqet-Integration erlaubt keinen Schreibzugriff. Aktiviere ihn in der Entwicklerkonsole und verbinde dich neu.';

  @override
  String depotErrorPortBusy(int port) {
    return 'Port $port ist belegt. Schließe andere Apps, die ihn nutzen, und versuche es erneut.';
  }

  @override
  String get depotErrorTimeout => 'Die Anmeldung im Browser ist abgelaufen';

  @override
  String get depotErrorNetwork => 'Parqet ist nicht erreichbar';

  @override
  String get depotErrorRateLimited =>
      'Zu viele Anfragen, bitte später erneut versuchen';

  @override
  String get depotErrorServer => 'Parqet hat einen Fehler gemeldet';

  @override
  String get depotErrorInvalidResponse => 'Unerwartete Antwort von Parqet';

  @override
  String get depotErrorLocalStorage =>
      'Auf die lokale Datenbank konnte nicht zugegriffen werden';

  @override
  String get depotErrorDetails => 'Details';

  @override
  String get depotErrorDetailsTitle => 'Fehlerdetails';

  @override
  String get depotErrorDetailsEmpty => 'Keine weiteren Details';

  @override
  String get depotErrorDetailsCopied => 'Fehlerdetails kopiert';

  @override
  String depotErrorRetryAfter(int seconds) {
    return 'Parqet bittet, $seconds Sekunden vor einem neuen Versuch zu warten';
  }

  @override
  String get depotImportTypeLabel => 'PDF-Abrechnungen';

  @override
  String get depotImportOpenTitle => 'Depot-PDFs hinzufügen';

  @override
  String get depotImportDropSubtitle =>
      'Kauf-, Verkaufs-, Dividenden- und Zinsabrechnungen von DKB, ING, Postbank oder Trade Republic hier ablegen';

  @override
  String get depotImportAdd => 'PDFs hinzufügen';

  @override
  String get depotImportClear => 'Leeren';

  @override
  String get depotImportExport => 'CSV exportieren';

  @override
  String depotImportReading(int current, int total) {
    return 'Lese $current/$total';
  }

  @override
  String depotImportActivityCount(int count) {
    return '$count Aktivitäten bereit';
  }

  @override
  String depotImportIssueCount(int count) {
    return '$count benötigen Aufmerksamkeit';
  }

  @override
  String get depotImportNothingToExport =>
      'Mindestens eine vollständige Aktivität auswählen';

  @override
  String get depotImportExported => 'Parqet-CSV gespeichert';

  @override
  String get depotImportRawTextTitle => 'Extrahierter Text';

  @override
  String get depotImportRawTextEmpty =>
      'Aus diesem PDF konnte kein Text gelesen werden';

  @override
  String get depotImportRawTextTooltip => 'Extrahierten Text anzeigen';

  @override
  String get depotImportEditTitle => 'Aktivität bearbeiten';

  @override
  String get depotImportEditTooltip => 'Bearbeiten';

  @override
  String get depotImportRemoveTooltip => 'Entfernen';

  @override
  String get depotImportNoData =>
      'Aus dieser Datei konnte nichts gelesen werden';

  @override
  String get depotImportTypeBuy => 'Kauf';

  @override
  String get depotImportTypeSell => 'Verkauf';

  @override
  String get depotImportTypeDividend => 'Dividende';

  @override
  String get depotImportFieldType => 'Art';

  @override
  String get depotImportFieldDate => 'Datum';

  @override
  String get depotImportFieldIsin => 'ISIN';

  @override
  String get depotImportFieldName => 'Wertpapier';

  @override
  String get depotImportFieldShares => 'Stück';

  @override
  String get depotImportFieldPrice => 'Kurs (EUR)';

  @override
  String get depotImportFieldAmount => 'Betrag (EUR)';

  @override
  String get depotImportFieldTax => 'Steuern (EUR)';

  @override
  String get depotImportFieldFee => 'Gebühren (EUR)';

  @override
  String depotImportFxNote(String currency, String rate) {
    return 'Umgerechnet aus $currency mit $rate pro EUR';
  }

  @override
  String get depotImportBankUnknown => 'Unbekannte Bank';

  @override
  String get depotImportIssueNoText => 'Kein lesbarer Text (gescanntes PDF?)';

  @override
  String get depotImportIssueUnknownType => 'Art der Aktivität unklar';

  @override
  String get depotImportIssueMissingIsin => 'ISIN fehlt';

  @override
  String get depotImportIssueMissingDate => 'Datum fehlt';

  @override
  String get depotImportIssueMissingShares => 'Stückzahl fehlt';

  @override
  String get depotImportIssueMissingPrice => 'Kurs fehlt';

  @override
  String get depotImportIssueMissingAmount => 'Gesamtbetrag fehlt';

  @override
  String get depotImportIssueMissingFxRate =>
      'Kein Devisenkurs für eine Fremdwährung gefunden';

  @override
  String get depotImportIssueAmountMismatch =>
      'Betrag passt nicht zu Kurs x Stück +/- Kosten';

  @override
  String get depotImportIssueTotalMismatch =>
      'Gebuchter Betrag passt nicht zu Brutto abzüglich Kosten';

  @override
  String get depotImportIssueDuplicate => 'Mögliches Doppel';

  @override
  String get depotImportIssueInvalidIsin => 'ISIN-Prüfziffer ungültig';

  @override
  String get depotImportExportIssuesTitle => 'Mit Warnungen exportieren?';

  @override
  String depotImportExportIssuesBody(int count) {
    return '$count der ausgewählten Aktivitäten haben Warnungen (z.B. Betrag passt nicht zu Kurs x Stück). Die CSV wird trotzdem geschrieben.';
  }

  @override
  String get depotImportExportAnyway => 'Trotzdem exportieren';

  @override
  String get depotImportInvalidNumber => 'Zahl eingeben';

  @override
  String get depotImportInvalidDate => 'Format TT.MM.JJJJ';

  @override
  String get toolNamePaperless => 'Paperless';

  @override
  String get toolDescPaperless =>
      'Dokumente auf deinem Paperless-Server durchsuchen und hochladen';

  @override
  String get paperlessTabDocuments => 'Dokumente';

  @override
  String get paperlessTabUpload => 'Hochladen';

  @override
  String get paperlessTabStats => 'Statistik';

  @override
  String get paperlessNotConfiguredTitle => 'Paperless-Server verbinden';

  @override
  String get paperlessNotConfiguredBody =>
      'Gib die Serveradresse und einen API-Token ein oder melde dich einmal mit Benutzername und Passwort an. Der Token wird sicher auf diesem Gerät gespeichert.';

  @override
  String get paperlessConnect => 'Verbinden';

  @override
  String get paperlessSettingsTitle => 'Paperless-Einstellungen';

  @override
  String get paperlessConnected => 'Verbunden';

  @override
  String paperlessSignedInAs(String username) {
    return 'Angemeldet als $username';
  }

  @override
  String get paperlessTestConnection => 'Verbindung testen';

  @override
  String get paperlessDisconnect => 'Trennen';

  @override
  String get paperlessDisconnectConfirm =>
      'Gespeicherten API-Token von diesem Gerät entfernen? Die Serveradresse bleibt erhalten.';

  @override
  String get paperlessServerSection => 'Server';

  @override
  String get paperlessServerSectionHint =>
      'Die Adresse, mit der du Paperless im Browser öffnest.';

  @override
  String get paperlessServerUrl => 'Serveradresse';

  @override
  String get paperlessAuthSection => 'Anmeldung';

  @override
  String get paperlessAuthToken => 'API-Token';

  @override
  String get paperlessAuthPassword => 'Passwort';

  @override
  String get paperlessApiToken => 'API-Token';

  @override
  String get paperlessTokenHint =>
      'Zu finden in Paperless im Profil oder im Django-Admin unter Auth Token.';

  @override
  String get paperlessTokenKeepHint =>
      'Leer lassen, um den gespeicherten Token zu behalten.';

  @override
  String get paperlessUsername => 'Benutzername';

  @override
  String get paperlessPassword => 'Passwort';

  @override
  String get paperlessPasswordHint =>
      'Wird einmal genutzt, um einen API-Token anzufordern. Das Passwort wird nicht gespeichert.';

  @override
  String get paperlessSignIn => 'Anmelden';

  @override
  String get paperlessInvalidUrl =>
      'Vollständige Adresse mit http:// oder https:// eingeben';

  @override
  String get paperlessCredentialsRequired =>
      'Benutzername und Passwort eingeben';

  @override
  String get paperlessTokenRequired => 'API-Token eingeben';

  @override
  String paperlessConnectionOk(int count) {
    return 'Verbunden · $count Dokumente';
  }

  @override
  String paperlessConnectionOkVersion(int count, String version) {
    return 'Verbunden · $count Dokumente · Version $version';
  }

  @override
  String paperlessConnectionFailed(String error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String paperlessSavedButUnreachable(String error) {
    return 'Gespeichert, aber der Server ist nicht erreichbar: $error';
  }

  @override
  String paperlessErrorNetwork(String detail) {
    return 'Server nicht erreichbar ($detail)';
  }

  @override
  String get paperlessErrorUnauthorized =>
      'Der API-Token wurde abgelehnt. Prüfe ihn in den Einstellungen.';

  @override
  String get paperlessErrorInvalidCredentials =>
      'Benutzername oder Passwort falsch';

  @override
  String get paperlessErrorNotFound =>
      'Auf dem Server nicht gefunden. Prüfe die Serveradresse.';

  @override
  String paperlessErrorRejected(String detail) {
    return 'Paperless hat die Datei abgelehnt: $detail';
  }

  @override
  String get paperlessErrorRejectedNoDetail =>
      'Paperless hat die Datei ohne Begründung abgelehnt.';

  @override
  String paperlessErrorDuplicate(String detail) {
    return 'Duplikat: $detail';
  }

  @override
  String paperlessErrorDuplicateWithId(int id, String detail) {
    return 'Duplikat von Dokument #$id: $detail';
  }

  @override
  String paperlessErrorDuplicateNoDetail(int id) {
    return 'Duplikat von Dokument #$id: bereits in Paperless.';
  }

  @override
  String paperlessErrorServer(String detail) {
    return 'Serverfehler ($detail)';
  }

  @override
  String get paperlessErrorInvalidResponse =>
      'Der Server antwortet nicht wie Paperless. Stimmt die Adresse, oder ist ein Login-Proxy dazwischen?';

  @override
  String get paperlessSearchHint => 'Titel und Inhalt durchsuchen';

  @override
  String get paperlessSort => 'Sortierung';

  @override
  String get paperlessSortAddedNewest => 'Hinzugefügt, neueste zuerst';

  @override
  String get paperlessSortAddedOldest => 'Hinzugefügt, älteste zuerst';

  @override
  String get paperlessSortCreatedNewest => 'Dokumentdatum, neueste zuerst';

  @override
  String get paperlessSortCreatedOldest => 'Dokumentdatum, älteste zuerst';

  @override
  String get paperlessSortModifiedNewest => 'Geändert, neueste zuerst';

  @override
  String get paperlessSortTitle => 'Titel A–Z';

  @override
  String get paperlessFilters => 'Filter';

  @override
  String get paperlessAny => 'Alle';

  @override
  String get paperlessAutomatic => 'Automatisch';

  @override
  String get paperlessInboxOnly => 'Nur Posteingang';

  @override
  String get paperlessTags => 'Tags';

  @override
  String get paperlessNoTags => 'Keine Tags';

  @override
  String get paperlessFilterTags => 'Tags filtern';

  @override
  String get paperlessNoMatchingTags => 'Keine passenden Tags';

  @override
  String get paperlessCorrespondent => 'Korrespondent';

  @override
  String get paperlessDocumentType => 'Dokumenttyp';

  @override
  String paperlessDocumentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dokumente',
      one: '1 Dokument',
    );
    return '$_temp0';
  }

  @override
  String get paperlessNoDocuments => 'Keine Dokumente gefunden';

  @override
  String get paperlessCreated => 'Dokumentdatum';

  @override
  String get paperlessAdded => 'Hinzugefügt';

  @override
  String get paperlessArchiveNumber => 'Archiv-Seriennummer';

  @override
  String get paperlessOriginalFile => 'Originaldatei';

  @override
  String get paperlessOpenInBrowser => 'Browser';

  @override
  String paperlessDownloadFailed(String error) {
    return 'Download fehlgeschlagen: $error';
  }

  @override
  String get paperlessUploadTypeLabel => 'Dokumente';

  @override
  String get paperlessUploadDropTitle => 'Zu Paperless hochladen';

  @override
  String get paperlessUploadDropSubtitle =>
      'PDFs und Bilder. Aus anderen Tools teilen, um sie hier abzulegen.';

  @override
  String get paperlessUploadTitle => 'Titel';

  @override
  String get paperlessEditUpload => 'Details bearbeiten';

  @override
  String get paperlessAnalysisFailed => 'Dokument konnte nicht gelesen werden';

  @override
  String get paperlessAnalysisEmpty => 'Keine Vorschläge gefunden';

  @override
  String get paperlessAnalyzing => 'Dokument wird gelesen…';

  @override
  String get paperlessAnalyze => 'Details vorschlagen';

  @override
  String get paperlessUploadClearFinished => 'Erledigte entfernen';

  @override
  String get paperlessUploadNeedsConnection => 'Zum Hochladen Server verbinden';

  @override
  String get paperlessUploading => 'Lädt hoch…';

  @override
  String paperlessUploadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien hochladen',
      one: '1 Datei hochladen',
    );
    return '$_temp0';
  }

  @override
  String get paperlessUploadOptionsTitle => 'Für alle Uploads übernehmen';

  @override
  String get paperlessUploadOptionsHint =>
      'Auf Automatisch lassen, damit Paperless selbst zuordnet.';

  @override
  String get paperlessUploadStatusPending => 'Bereit zum Hochladen';

  @override
  String paperlessUploadStatusUploading(int percent) {
    return 'Lädt hoch $percent %';
  }

  @override
  String get paperlessUploadStatusProcessing =>
      'Paperless verarbeitet die Datei…';

  @override
  String get paperlessUploadStatusQueued =>
      'Gesendet · Paperless verarbeitet sie in Kürze';

  @override
  String get paperlessUploadStatusDone => 'Zu Paperless hinzugefügt';

  @override
  String get paperlessStatDocuments => 'Dokumente';

  @override
  String get paperlessStatInbox => 'Im Posteingang';

  @override
  String get paperlessStatCorrespondents => 'Korrespondenten';

  @override
  String get paperlessStatDocumentTypes => 'Dokumenttypen';

  @override
  String get paperlessStatTags => 'Tags';

  @override
  String get paperlessStatCharacters => 'Zeichen';

  @override
  String get paperlessStatFileTypes => 'Dateitypen';

  @override
  String get paperlessStatTopCorrespondents => 'Top-Korrespondenten';

  @override
  String get paperlessStatTopDocumentTypes => 'Top-Dokumenttypen';

  @override
  String get paperlessStatTopTags => 'Top-Tags';

  @override
  String get toolNameWifiHeatmap => 'WiFi Signal Heatmap';

  @override
  String get toolDescWifiHeatmap =>
      'Wi-Fi-Signalstärke über einen Raum kartieren';

  @override
  String get toolNameTotpAuth => 'TOTP Authenticator';

  @override
  String get toolDescTotpAuth => 'Zwei-Faktor-Authentifizierungscodes';

  @override
  String get totpSearchHint => 'Konten durchsuchen';

  @override
  String totpNoResults(String query) {
    return 'Keine Konten für „$query“ gefunden';
  }

  @override
  String get totpEmptyTitle => 'Noch keine Konten';

  @override
  String get totpEmptyDescription =>
      'Scanne einen Einrichtungscode, füge einen Einrichtungslink ein oder importiere eine Sicherung aus 2FAS, Aegis, andOTP und anderen Authenticator-Apps.';

  @override
  String get totpAddAccount => 'Konto hinzufügen';

  @override
  String get totpScanQr => 'QR-Code scannen';

  @override
  String get totpScanQrHint => 'Richte die Kamera auf den Einrichtungscode';

  @override
  String get totpEnterManually => 'Manuell eingeben';

  @override
  String get totpEnterManuallyHint =>
      'Einrichtungslink einfügen oder Geheimnis eingeben';

  @override
  String get totpImportAccounts => 'Konten importieren';

  @override
  String get totpBackupFileType => 'Authenticator-Sicherungen';

  @override
  String get totpImageFileType => 'Bilder';

  @override
  String get totpImportShortHint =>
      'Aus einem anderen Authenticator wiederherstellen';

  @override
  String get totpMoreActions => 'Weitere Aktionen';

  @override
  String get totpAccountActions => 'Kontoaktionen';

  @override
  String get totpUnnamedAccount => 'Unbenanntes Konto';

  @override
  String get totpCopyCode => 'Code kopieren';

  @override
  String totpCodeCopied(String title) {
    return 'Code für $title kopiert';
  }

  @override
  String get totpCopyUri => 'Einrichtungslink kopieren';

  @override
  String get totpUriCopied => 'Einrichtungslink kopiert';

  @override
  String get totpDeleteAccount => 'Konto löschen';

  @override
  String get totpDeleteTitle => 'Konto löschen?';

  @override
  String totpDeleteMessage(String title) {
    return '„$title“ wird von diesem Gerät entfernt. Du kannst es weiterhin aus einer Sicherung wiederherstellen.';
  }

  @override
  String totpAccountAdded(String title) {
    return '$title hinzugefügt';
  }

  @override
  String get totpEditAccount => 'Konto bearbeiten';

  @override
  String get totpFieldUri => 'Einrichtungslink (optional)';

  @override
  String get totpUriHelper =>
      'Füge einen otpauth://-Link ein, um die Felder automatisch auszufüllen.';

  @override
  String get totpPaste => 'Einfügen';

  @override
  String get totpFieldIssuer => 'Dienst / Aussteller';

  @override
  String get totpFieldAccount => 'Kontoname';

  @override
  String get totpFieldSecret => 'Geheimnis (Base32)';

  @override
  String get totpShowSecret => 'Geheimnis anzeigen';

  @override
  String get totpPreview => 'Vorschau';

  @override
  String get totpAdvancedOptions => 'Erweiterte Optionen';

  @override
  String get totpTypeTotp => 'Zeitbasiert';

  @override
  String get totpTypeHotp => 'Zählerbasiert';

  @override
  String get totpAlgorithm => 'Algorithmus';

  @override
  String get totpDigits => 'Stellen';

  @override
  String get totpPeriod => 'Zeitraum (s)';

  @override
  String get totpCounter => 'Zähler';

  @override
  String get totpInvalidSecret => 'Gib ein gültiges Base32-Geheimnis ein.';

  @override
  String get totpMissingFields => 'Gib einen Dienst- oder Kontonamen ein.';

  @override
  String get totpInvalidPeriod =>
      'Der Zeitraum muss zwischen 1 und 3600 Sekunden liegen.';

  @override
  String get totpInvalidCounter => 'Der Zähler muss null oder größer sein.';

  @override
  String get totpScanTitle => 'QR-Code scannen';

  @override
  String get totpScanHint =>
      'Richte die Kamera auf den Einrichtungscode des Authenticators.';

  @override
  String get totpScanImageHint =>
      'Öffne ein Bild, das den Einrichtungscode enthält.';

  @override
  String get totpChooseImage => 'Bild auswählen';

  @override
  String get totpNoQrFound => 'In diesem Bild wurde kein QR-Code gefunden.';

  @override
  String get totpNotOtpQr =>
      'Dieser QR-Code ist kein Einrichtungscode für einen Authenticator.';

  @override
  String get totpImportTitle => 'Konten importieren';

  @override
  String get totpImportHint =>
      'Wähle eine Sicherungsdatei aus einer anderen Authenticator-App. Die Geheimnisse werden direkt auf dieses Gerät importiert.';

  @override
  String get totpChooseFile => 'Sicherungsdatei auswählen';

  @override
  String get totpChooseAnotherFile => 'Andere Datei auswählen';

  @override
  String totpImportDetected(int count, String format) {
    return '$count Konten gefunden ($format)';
  }

  @override
  String get totpImportPassword => 'Sicherungspasswort';

  @override
  String get totpImportPasswordHint =>
      'Diese Sicherung ist mit einem Passwort verschlüsselt.';

  @override
  String get totpImportFormats =>
      'Unterstützt: 2FAS, Aegis (unverschlüsselt), andOTP, FreeOTP, Bitwarden, Google-Authenticator-Migration, otpauth-Links und ToolLab-Sicherungen.';

  @override
  String get totpImportErrorPasswordRequired =>
      'Diese Sicherung ist verschlüsselt. Gib das Passwort ein.';

  @override
  String get totpImportErrorWrongPassword =>
      'Die Sicherung konnte mit diesem Passwort nicht entschlüsselt werden.';

  @override
  String totpImportErrorEncrypted(String format) {
    return 'Verschlüsselte $format-Sicherungen werden nicht unterstützt. Exportiere stattdessen eine unverschlüsselte Sicherung.';
  }

  @override
  String get totpImportErrorEmpty =>
      'In dieser Datei wurden keine Konten gefunden.';

  @override
  String get totpImportErrorInvalid =>
      'Diese Datei konnte nicht gelesen werden.';

  @override
  String get totpImportErrorUnsupported =>
      'Dieses Sicherungsformat wird nicht unterstützt.';

  @override
  String totpImportSummary(int added, int skipped) {
    return '$added Konten importiert, $skipped Duplikate übersprungen';
  }

  @override
  String get totpImportNothing => 'Es wurden keine neuen Konten importiert.';

  @override
  String get totpExportBackup => 'Sicherung exportieren';

  @override
  String get totpExportTitle => 'Konten exportieren';

  @override
  String totpExportAccountCount(int count) {
    return '$count Konten werden exportiert';
  }

  @override
  String get totpExportEncrypted => 'Verschlüsselte Sicherung';

  @override
  String get totpExportEncryptedDesc =>
      'Passwortgeschützte .totpbackup-Datei. Empfohlen.';

  @override
  String get totpExportPlain => 'Unverschlüsselte JSON-Sicherung';

  @override
  String get totpExportPlainDesc =>
      'Lesbare Datei mit allen Geheimnissen im Klartext.';

  @override
  String get totpExportPlainWarning =>
      'Jeder mit dieser Datei kann deine Codes erzeugen. Bewahre sie sicher auf.';

  @override
  String get totpExportLinks => 'Einrichtungslinks';

  @override
  String get totpExportLinksDesc =>
      'Textdatei mit einem otpauth://-Link pro Konto.';

  @override
  String get totpExportPassword => 'Passwort';

  @override
  String get totpExportPasswordConfirm => 'Passwort bestätigen';

  @override
  String get totpExportAction => 'Exportieren';

  @override
  String get totpPasswordTooShort => 'Verwende mindestens 8 Zeichen.';

  @override
  String get totpPasswordMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String totpExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get totpBackupSaved => 'Sicherung exportiert';

  @override
  String get totpShowPassword => 'Passwort anzeigen';

  @override
  String get totpHidePassword => 'Passwort verbergen';

  @override
  String get toolLockTitle => 'Tool-Sicherheit';

  @override
  String get toolLockSetup => 'Verschlüsselungspasswort festlegen';

  @override
  String get toolLockSetupDescription =>
      'Verwende auf allen Geräten dasselbe Sync-Passwort. Ohne Passwort können verschlüsselte Daten nicht ohne Sicherung wiederhergestellt werden.';

  @override
  String get toolLockUnlock => 'Tool entsperren';

  @override
  String get toolLockPassword => 'Verschlüsselungspasswort';

  @override
  String get toolLockConfirmPassword => 'Passwort bestätigen';

  @override
  String get toolLockShowPassword => 'Passwort anzeigen';

  @override
  String get toolLockHidePassword => 'Passwort verbergen';

  @override
  String get toolLockPasswordTooShort => 'Verwende mindestens 8 Zeichen.';

  @override
  String get toolLockPasswordMismatch =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get toolLockWrongPassword => 'Falsches Passwort.';

  @override
  String get toolLockCreate => 'Daten schützen';

  @override
  String get toolLockUnlockAction => 'Entsperren';

  @override
  String get toolLockBiometric =>
      'Mit Fingerabdruck oder Gerätecode entsperren';

  @override
  String get toolLockReset => 'Lokale Daten zurücksetzen';

  @override
  String get toolLockResetTitle => 'Lokale Daten zurücksetzen?';

  @override
  String get toolLockResetDescription =>
      'Die lokalen Daten dieses Tools und ihr Verschlüsselungsschlüssel werden dauerhaft gelöscht. Backend-Daten bleiben erhalten und benötigen weiterhin das ursprüngliche Passwort.';

  @override
  String get toolLockResetConfirm => 'Lokale Daten löschen';

  @override
  String get toolLockSettings => 'Sicherheitseinstellungen';

  @override
  String get toolLockAutomatic => 'Ohne Entsperren öffnen';

  @override
  String get toolLockAutomaticDescription =>
      'Das Passwort wird sicher auf dem Gerät gespeichert. Lokale Daten bleiben verschlüsselt.';

  @override
  String get toolLockBiometricSetting =>
      'Fingerabdruck oder Gerätecode erlauben';

  @override
  String get toolLockBiometricTimeout => 'Erneut authentifizieren';

  @override
  String get toolLockBiometricEveryTime => 'Jedes Mal';

  @override
  String toolLockBiometricMinutes(int minutes) {
    return 'Nach $minutes Min.';
  }

  @override
  String get toolLockBiometricTimeoutDescription =>
      'Ab der letzten erfolgreichen Geräteauthentifizierung. Nach dem Beenden des App-Prozesses ist sie erneut erforderlich.';

  @override
  String get toolLockBiometricAutomaticWarning =>
      'Ohne Entsperren öffnen umgeht die Geräteauthentifizierung.';

  @override
  String get totpChangePassword => 'Passwort ändern';

  @override
  String get totpCurrentPassword => 'Aktuelles Passwort';

  @override
  String get totpNewPassword => 'Neues Passwort';

  @override
  String get totpConfirmNewPassword => 'Neues Passwort bestätigen';

  @override
  String get totpChangePasswordDescription =>
      'Aktualisiere ToolLab auf allen Geräten und schließe den Authenticator auf den anderen, bis die Änderung abgeschlossen ist. Bei einer Unterbrechung dieses Gerät mit dem alten Passwort entsperren und hier fortsetzen; nicht zurücksetzen. Automatisches und biometrisches Entsperren müssen danach erneut aktiviert werden. Bestehende Exporte behalten ihr ursprüngliches Passwort.';

  @override
  String get totpAdoptPasswordTitle => 'Sync-Passwort aktualisieren';

  @override
  String get totpAdoptPasswordDescription =>
      'Das Backend-Passwort unterscheidet sich von diesem Gerät. Gib das neue Passwort ein, um das Backend zu prüfen und dieses Gerät umzustellen. Lokale Konten bleiben erhalten. Automatisches und biometrisches Entsperren müssen danach erneut aktiviert werden.';

  @override
  String get totpRotationPending => 'Passwortänderung unvollständig';

  @override
  String get totpRotationPendingDescription =>
      'Lass andere Geräte geschlossen. Die Synchronisierung bleibt pausiert, bis du die Passwortänderung auf diesem Gerät fortsetzt.';

  @override
  String get totpRotationResume => 'Passwortänderung fortsetzen';

  @override
  String get totpPasswordChanged => 'Passwort aktualisiert';

  @override
  String get totpPasswordWrongCurrent => 'Das aktuelle Passwort ist falsch';

  @override
  String get totpPasswordSame => 'Wähle ein anderes Passwort';

  @override
  String toolLockError(String error) {
    return 'Sicherheitsvorgang fehlgeschlagen: $error';
  }

  @override
  String get toolLockBackupNeedsSetup =>
      'Öffne den Authenticator und schließe die Verschlüsselung ab, bevor du die Datenbank exportierst.';

  @override
  String get toolLockCleanupPending =>
      'Die Datenbankbereinigung wartet auf einen anderen Prozess. Schließe andere ToolLab-Fenster und versuche es erneut.';

  @override
  String get totpSyncPasswordMismatch =>
      'Das Authenticator-Sync-Passwort stimmt nicht mit den Backend-Daten überein. Verwende auf allen Geräten dasselbe Passwort.';

  @override
  String get totpSyncUnsupportedFormat =>
      'Das Backend enthält nicht unterstützte ältere Authenticator-Sync-Daten. Diese müssen vor der Synchronisierung im neuen Format entfernt werden.';

  @override
  String get totpSyncNow => 'Jetzt synchronisieren';

  @override
  String get totpSyncNotConfigured =>
      'Synchronisierung ist in den Einstellungen nicht eingerichtet';

  @override
  String totpSyncFailed(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String totpSyncFinished(int pulled, int pushed, int deleted) {
    return 'Synchronisierung abgeschlossen. Empfangen: $pulled, Gesendet: $pushed, Gelöscht: $deleted.';
  }

  @override
  String get totpHotpNext => 'Nächster Code';

  @override
  String get emfMapScanner => 'Scanner';

  @override
  String get emfMapAnomaly => 'Anomalie-Karte';

  @override
  String get emfMapRoom => 'Raum';

  @override
  String get emfMapWall => 'Wand';

  @override
  String get emfMapStartScanning =>
      'Scannen starten, um das Magnetfeld zu erfassen.';

  @override
  String emfMapSamples(int count) {
    return 'Messungen: $count';
  }

  @override
  String get emfMapClear => 'Leeren';

  @override
  String get toolNameSudoku => 'Sudoku';

  @override
  String get toolDescSudoku =>
      'Klassisches 9x9 Sudoku mit endlosen Rätseln und Schwierigkeitsstufen';

  @override
  String get sudokuNewGame => 'Neues Spiel';

  @override
  String get sudokuDifficultyEasy => 'Leicht';

  @override
  String get sudokuDifficultyMedium => 'Mittel';

  @override
  String get sudokuDifficultyHard => 'Schwer';

  @override
  String get sudokuDifficultyExpert => 'Experte';

  @override
  String get sudokuNotesOn => 'Notizen an';

  @override
  String get sudokuNotesOff => 'Notizen aus';

  @override
  String get sudokuHint => 'Hinweis';

  @override
  String get sudokuErase => 'Löschen';

  @override
  String get sudokuUndo => 'Rückgängig';

  @override
  String get sudokuPause => 'Pause';

  @override
  String get sudokuResume => 'Fortsetzen';

  @override
  String get sudokuCompleted => 'Rätsel gelöst!';

  @override
  String sudokuHintsUsed(int count) {
    return 'Hinweise: $count';
  }

  @override
  String get sudokuSelectDifficulty => 'Schwierigkeit wählen';

  @override
  String get sudokuSettingsTitle => 'Sudoku-Einstellungen';

  @override
  String get sudokuHaptics => 'Haptik';

  @override
  String get sudokuHapticsSubtitle => 'Vibration bei Eingabe';

  @override
  String get sudokuHighlightConflicts => 'Konflikte hervorheben';

  @override
  String get sudokuHighlightSameNumber => 'Gleiche Zahl hervorheben';

  @override
  String get sudokuShowTimer => 'Timer anzeigen';

  @override
  String get sudokuAutoCheck => 'Fehler automatisch prüfen';

  @override
  String get sudokuAutoNotes => 'Auto-Notizen';

  @override
  String get sudokuClearNotes => 'Notizen löschen';

  @override
  String get sudokuStats => 'Statistik';

  @override
  String get sudokuGamesPlayed => 'Gespielt';

  @override
  String get sudokuGamesWon => 'Gewonnen';

  @override
  String get sudokuBestTimes => 'Bestzeiten';

  @override
  String get sudokuCurrentStreak => 'Aktuelle Serie';

  @override
  String get sudokuBestStreak => 'Beste Serie';

  @override
  String get sudokuPerfectGame => 'Perfekt — keine Fehler oder Hinweise!';

  @override
  String get sudokuPlayAgain => 'Nochmal spielen';

  @override
  String get sudokuChangeDifficulty => 'Schwierigkeit ändern';

  @override
  String get sudokuPausedTitle => 'PAUSIERT';

  @override
  String get sudokuTapToResume => 'Zum Fortsetzen tippen';

  @override
  String get depotRiskTitle => 'Risiko und Konzentration';

  @override
  String depotRiskLargestSummary(String name, String weight) {
    return 'Größte Position: $name · $weight';
  }

  @override
  String get depotRiskNoPositions => 'Keine offenen Positionen';

  @override
  String get depotRiskPortfolioWeights =>
      'Anteile beziehen sich auf den Wert aller offenen Positionen, nicht nur auf den aktuellen Filter.';

  @override
  String depotRiskCoverage(String weight) {
    return 'Depotabdeckung: $weight';
  }

  @override
  String get depotRiskNoExposure => 'Keine Aufteilungsdaten';

  @override
  String get depotRiskMissingData => 'Fehlende Wertpapieraufteilungen';

  @override
  String get depotRiskOtherAssets => 'Andere Anlagearten';

  @override
  String get depotRiskOtherContributors => 'Weitere beitragende Positionen';

  @override
  String get depotRiskOpenAllocation => 'Aufteilung öffnen';

  @override
  String get depotRiskUnderlying => 'Größte bekannte enthaltene Positionen';

  @override
  String get depotRiskUnderlyingNote =>
      'Nur direkte Aktien und verfügbare größte Fondspositionen. Die Fondsabdeckung kann unvollständig sein.';

  @override
  String depotRiskVia(String names) {
    return 'Über: $names';
  }

  @override
  String get depotRiskValueChanges => 'Wertänderungen';

  @override
  String depotRiskPeriod(String period) {
    return 'Wertänderungen · $period';
  }

  @override
  String get depotRiskNoHistory =>
      'Für diesen Zeitraum sind nicht genügend Diagrammdaten vorhanden.';

  @override
  String get depotRiskTopThree => 'Drei größte Positionen';

  @override
  String get depotRiskCrypto => 'Krypto';

  @override
  String get depotRiskCurrentDrawdown => 'Aktueller Wertrückgang';

  @override
  String get depotRiskMaxDrawdown => 'Maximaler Wertrückgang';

  @override
  String get depotRiskBestDay => 'Beste tägliche Wertänderung';

  @override
  String get depotRiskWorstDay => 'Schlechteste tägliche Wertänderung';

  @override
  String get depotRiskCountry => 'Größtes bekanntes Land';

  @override
  String get depotRiskSector => 'Größter bekannter Sektor';

  @override
  String depotYieldOnCost(String value) {
    return 'Netto-Rendite auf Einstand (12 Monate): $value';
  }

  @override
  String get depotDividendMonthlyEstimate => 'Geschätzter Monatsdurchschnitt';

  @override
  String get depotQuoteUnknown => 'Zeit des letzten Kurses unbekannt';

  @override
  String depotQuoteFreshness(String date, String status) {
    return 'Letzter Kurs: $date · $status';
  }

  @override
  String get depotQuoteRecent => 'aktuell';

  @override
  String get depotSyncStale => 'veraltet';

  @override
  String get depotQuoteStale =>
      'über 24 Stunden alt; Börsen möglicherweise geschlossen';

  @override
  String get depotTaxExport => 'Gewähltes Jahr exportieren (CSV)';

  @override
  String get depotTaxExportFailed => 'Export fehlgeschlagen';

  @override
  String get depotBenchmarkTitle => 'Benchmark-Vergleich';

  @override
  String get depotBenchmarkNone => 'Aus';

  @override
  String get depotBenchmarkPortfolio => 'Depot (geschätzt)';

  @override
  String depotBenchmarkDifference(String value) {
    return 'Differenz: $value Prozentpunkte';
  }

  @override
  String get depotBenchmarkUnavailable =>
      'Vergleich für diesen Zeitraum oder diese Währung nicht verfügbar.';

  @override
  String get depotBenchmarkFailed =>
      'Benchmark konnte nicht geladen werden. Zum Wiederholen tippen.';

  @override
  String get depotBenchmarkModeIndex => 'Index %';

  @override
  String get depotBenchmarkModeMoney => 'Mit deinem Geld';

  @override
  String get depotBenchmarkDepot => 'Depot';

  @override
  String depotBenchmarkMoneyDifference(String value) {
    return 'Differenz: $value';
  }

  @override
  String get depotBenchmarkMoneyHint =>
      'Gleiche Ein- und Auszahlungen an denselben Tagen, alles im ETF. Deine Dividenden zählen als Auszahlung.';

  @override
  String get depotBenchmarkCurrency =>
      'Benchmark- und Depotwährung müssen übereinstimmen.';

  @override
  String get toolNameNews => 'News';

  @override
  String get toolDescNews =>
      'Ein Timeline-Nachrichtenleser mit kuratierten Feeds und eigenen Quellen';

  @override
  String get newsAddFeed => 'Feed hinzufügen';

  @override
  String get newsAdding => 'Feed wird geprüft…';

  @override
  String get newsAddSource => 'Quelle hinzufügen';

  @override
  String get newsAddSources => 'Quellen hinzufügen';

  @override
  String get newsAllSources => 'Alle';

  @override
  String get newsAlreadyAdded => 'Hinzugefügt';

  @override
  String get newsArticleFailedBody =>
      'Die Quelle hat keinen Artikeltext geliefert. Du kannst die Zusammenfassung lesen oder das Original öffnen.';

  @override
  String get newsArticleFailedTitle =>
      'Artikel konnte nicht vollständig geladen werden';

  @override
  String get newsArticleLinks => 'Links in diesem Artikel';

  @override
  String get newsArticleLoading => 'Artikel wird geladen…';

  @override
  String get newsBrowseTab => 'Entdecken';

  @override
  String get newsCategoryAll => 'Alle';

  @override
  String get newsCategoryBusiness => 'Wirtschaft';

  @override
  String get newsCategoryCulture => 'Kultur';

  @override
  String get newsCategoryCustom => 'Eigene';

  @override
  String get newsCategoryGermany => 'Deutschland';

  @override
  String get newsCategoryScience => 'Wissenschaft';

  @override
  String get newsCategorySport => 'Sport';

  @override
  String get newsCategoryTechnology => 'Technik';

  @override
  String get newsCategoryTop => 'Top-Themen';

  @override
  String get newsCategoryWorld => 'Welt';

  @override
  String get newsClearCache => 'Zwischengespeicherte Artikel löschen';

  @override
  String get newsClearCacheBody =>
      'Alle heruntergeladenen Artikel und Lesemarken werden entfernt.';

  @override
  String get newsClearCacheDone => 'Zwischengespeicherte Artikel gelöscht';

  @override
  String get newsClearCacheSubtitle =>
      'Entfernt heruntergeladene Artikel und Lesemarken. Quellen bleiben erhalten.';

  @override
  String get newsClearCacheTitle => 'Zwischengespeicherte Artikel löschen?';

  @override
  String get newsCustomHint =>
      'Füge eine Feed-URL ein. Feeds der meisten Nachrichtenseiten funktionieren.';

  @override
  String get newsCustomNameOptional => 'Name (optional)';

  @override
  String get newsCustomSection => 'Eigener RSS- oder Atom-Feed';

  @override
  String get newsCustomTab => 'Per URL';

  @override
  String get newsDataSection => 'Daten';

  @override
  String newsDeleteSourceBody(String name) {
    return 'Entfernt $name und die zwischengespeicherten Artikel.';
  }

  @override
  String get newsDeleteSourceTitle => 'Quelle entfernen?';

  @override
  String get newsEditSource => 'Quelle bearbeiten';

  @override
  String newsErrorHttpStatus(String status) {
    return 'Die Quelle antwortete mit HTTP $status';
  }

  @override
  String get newsErrorInvalidUrl => 'Ungültige Feed-URL';

  @override
  String get newsErrorInvalidXml => 'Der Feed ist kein gültiges XML';

  @override
  String get newsErrorNoArticleBody => 'Artikeltext nicht gefunden';

  @override
  String get newsErrorNoEntries => 'Der Feed enthält keine Einträge';

  @override
  String get newsErrorNotAFeed => 'Kein RSS- oder Atom-Feed';

  @override
  String get newsErrorNotHtml => 'Die Quelle ist keine Webseite';

  @override
  String get newsErrorTooLarge => 'Die Antwort ist zu groß';

  @override
  String get newsErrorUnreachable => 'Quelle nicht erreichbar';

  @override
  String get newsOpenFailed => 'Link konnte nicht geöffnet werden';

  @override
  String get newsSaveFailed => 'Quelle konnte nicht gespeichert werden';

  @override
  String get newsEmptyNoArticlesBody =>
      'Ziehe nach unten oder tippe auf Aktualisieren, um die neuesten Artikel zu laden.';

  @override
  String get newsEmptyNoArticlesTitle => 'Noch nichts zu lesen';

  @override
  String get newsEmptyNoSourcesBody =>
      'Füge RSS-Feeds hinzu oder wähle bekannte Nachrichtenquellen aus, um deine Timeline aufzubauen.';

  @override
  String get newsEmptyNoSourcesTitle => 'Noch keine Nachrichtenquellen';

  @override
  String get newsEmptyNoUnreadBody =>
      'In dieser Auswahl gibt es keine ungelesenen Artikel.';

  @override
  String get newsEmptyNoUnreadTitle => 'Alles gelesen';

  @override
  String get newsHideRead => 'Gelesene Artikel ausblenden';

  @override
  String get newsHideReadSubtitle =>
      'Beschränkt die Timeline auf ungelesene Beiträge';

  @override
  String get newsMarkAllRead => 'Alle als gelesen markieren';

  @override
  String get newsMarkAllReadDone => 'Alle Artikel als gelesen markiert';

  @override
  String get newsMarkReadAndRefresh =>
      'Als gelesen markieren und aktualisieren';

  @override
  String get newsMarkReadOnScroll => 'Beim Scrollen als gelesen markieren';

  @override
  String get newsMarkReadOnScrollSubtitle =>
      'Artikel, an denen du vorbeiscrollst, werden als gelesen markiert';

  @override
  String get newsNoSearchResults => 'Keine passenden Quellen';

  @override
  String get newsOpenInBrowser => 'Im Browser öffnen';

  @override
  String get newsPlayVideo => 'Video abspielen';

  @override
  String newsPlayVideoNumber(int number) {
    return 'Video $number abspielen';
  }

  @override
  String get newsVideoFailed => 'Das Video konnte nicht geöffnet werden.';

  @override
  String get newsShareLink => 'Link teilen';

  @override
  String get newsShareFailed => 'Der Link konnte nicht geteilt werden.';

  @override
  String get newsCopyLink => 'Link kopieren';

  @override
  String get newsLinkCopied => 'Link in die Zwischenablage kopiert';

  @override
  String get newsCopyFailed => 'Der Link konnte nicht kopiert werden.';

  @override
  String get newsOpenOriginal => 'Original öffnen';

  @override
  String newsReadingMinutes(int minutes) {
    return '$minutes Min. Lesezeit';
  }

  @override
  String get newsReaderSummaryLabel => 'Zusammenfassung';

  @override
  String get newsReaderFontSmaller => 'Text verkleinern';

  @override
  String get newsReaderFontLarger => 'Text vergrößern';

  @override
  String get newsListTextSize => 'Textgröße der Liste';

  @override
  String get newsReadingSection => 'Lesen';

  @override
  String newsReadOnSource(String source) {
    return 'Auf $source lesen';
  }

  @override
  String get newsRefresh => 'Aktualisieren';

  @override
  String newsRefreshAdded(int count) {
    return '$count neue Artikel';
  }

  @override
  String newsRefreshFailed(int count) {
    return '$count Quellen konnten nicht aktualisiert werden';
  }

  @override
  String get newsRefreshNoNew => 'Keine neuen Artikel';

  @override
  String get newsRefreshOnOpen => 'Beim Öffnen aktualisieren';

  @override
  String get newsRefreshOnOpenSubtitle =>
      'Höchstens alle 10 Minuten neue Artikel abrufen';

  @override
  String get newsSearchSources => 'Herausgeber und Kategorien durchsuchen';

  @override
  String get newsSettingsTitle => 'News-Einstellungen';

  @override
  String get newsShowAll => 'Alle anzeigen';

  @override
  String get newsSourceAdded => 'Quelle hinzugefügt';

  @override
  String get newsSourceCategory => 'Kategorie';

  @override
  String get newsSourceDeleted => 'Quelle entfernt';

  @override
  String get newsSourceEnabled => 'Aktiviert';

  @override
  String get newsSourceExists => 'Dieser Feed ist bereits in deiner Liste';

  @override
  String get newsSourceInvalid => 'Dieser Feed konnte nicht gelesen werden';

  @override
  String newsSourceInvalidDetail(String error) {
    return 'Feed konnte nicht gelesen werden: $error';
  }

  @override
  String get newsSourceInvalidUrl =>
      'Gib eine gültige http- oder https-Feed-URL ein';

  @override
  String get newsSourceLabel => 'Quelle';

  @override
  String get newsSourceName => 'Name';

  @override
  String get newsSourceNeverUpdated => 'Noch nie aktualisiert';

  @override
  String get newsSourceRequired => 'Gib eine Feed-URL ein';

  @override
  String get newsSourcesSection => 'Quellen';

  @override
  String get newsSourcesSectionHint =>
      'Aktiviere, bearbeite oder entferne die Feeds deiner Timeline.';

  @override
  String newsSourceUpdated(String time) {
    return 'Aktualisiert $time';
  }

  @override
  String get newsSourceUrl => 'Feed-URL';

  @override
  String get newsSourceUrlHint => 'https://example.com/feed.xml';

  @override
  String newsTimeDaysAgo(int count) {
    return 'vor $count T.';
  }

  @override
  String newsTimeHoursAgo(int count) {
    return 'vor $count Std.';
  }

  @override
  String get newsTimeJustNow => 'gerade eben';

  @override
  String newsTimeMinutesAgo(int count) {
    return 'vor $count Min.';
  }

  @override
  String get newsTimeYesterday => 'gestern';

  @override
  String get newsToday => 'Heute';

  @override
  String get newsUnknownSource => 'Unbekannte Quelle';

  @override
  String get newsUnreadOnly => 'Nur ungelesene';

  @override
  String get newsYesterday => 'Gestern';

  @override
  String get webLoginReload => 'Neu laden';

  @override
  String get videoPlayerFailed => 'Dieses Video konnte nicht abgespielt werden';

  @override
  String get videoPlayerPlay => 'Abspielen';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerMute => 'Stumm';

  @override
  String get videoPlayerUnmute => 'Ton an';

  @override
  String videoPlayerBack(int seconds) {
    return '$seconds s zurück';
  }

  @override
  String videoPlayerForward(int seconds) {
    return '$seconds s vor';
  }

  @override
  String get videoPlayerLive => 'LIVE';

  @override
  String get videoPlayerCopyFrame => 'Bild in Zwischenablage kopieren';

  @override
  String get videoPlayerQuality => 'Qualität';

  @override
  String get videoPlayerQualityAuto => 'Automatisch';

  @override
  String get videoSettingsTitle => 'Videoplayer';

  @override
  String get coreSettingsDialogVideoSubtitle =>
      'Springen, Geschwindigkeit, Gesten und Wiedergabe';

  @override
  String get videoSettingsSkip => 'Sprungweite';

  @override
  String get videoSettingsSkipHint =>
      'Sprungtasten, Wischen, Doppeltippen, Benachrichtigung und Medientasten';

  @override
  String videoSettingsSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get videoSettingsSpeed => 'Standardgeschwindigkeit';

  @override
  String get videoSettingsDoubleTap => 'Doppeltippen';

  @override
  String get videoSettingsDoubleTapSides =>
      'Seiten springen, Mitte startet/pausiert';

  @override
  String get videoSettingsDoubleTapPlayPause => 'Überall starten/pausieren';

  @override
  String get videoSettingsDoubleTapOff =>
      'Aus (Tippen zeigt die Steuerung ohne Verzögerung)';

  @override
  String get videoSettingsPip => 'Bild-im-Bild beim Verlassen';

  @override
  String get videoSettingsPipHint =>
      'In einem schwebenden Fenster weiterspielen, wenn du die App verlässt';

  @override
  String get videoSettingsMediaControls => 'Mediensteuerung';

  @override
  String get videoSettingsMediaControlsHint =>
      'Wiedergabe-Benachrichtigung, Medientasten und System-Mediensteuerung';

  @override
  String get videoSettingsHardwareDecoding => 'Hardware-Dekodierung';

  @override
  String get videoSettingsHardwareDecodingHint =>
      'Ausschalten, wenn Videos Bildfehler zeigen oder schwarz bleiben';

  @override
  String get videoSettingsSwipeSkip => 'Wischen zum Springen';

  @override
  String get videoSettingsSwipeSkipHint =>
      'Auf dem Video nach links oder rechts wischen';

  @override
  String get videoSettingsSwipeVolume => 'Wischen für Lautstärke';

  @override
  String get videoSettingsSwipeVolumeHint =>
      'Auf dem Video nach oben oder unten wischen';

  @override
  String get videoSettingsSwipeBrightness => 'Wischen für Helligkeit';

  @override
  String get videoSettingsSwipeBrightnessHint =>
      'Auf der linken Hälfte nach oben oder unten wischen; Lautstärke wandert auf die rechte Hälfte';

  @override
  String get videoSettingsVolumeTarget => 'Lautstärke-Wischen ändert';

  @override
  String get videoSettingsVolumeSystem => 'Medienlautstärke des Geräts';

  @override
  String get videoSettingsVolumePlayer => 'Nur Player-Lautstärke';

  @override
  String get videoSettingsSectionGestures => 'Gesten';

  @override
  String get videoSettingsSectionPlayback => 'Wiedergabe';

  @override
  String get videoSettingsSectionSubtitles => 'Untertitel & Audio';

  @override
  String get videoSettingsSectionSystem => 'System';

  @override
  String get videoSettingsArrowSeek => 'Sprungweite der Pfeiltasten';

  @override
  String get videoSettingsArrowSeekHint =>
      'Pfeiltasten links und rechts sowie TV-Fernbedienung';

  @override
  String get videoSettingsHideDelay => 'Steuerung ausblenden nach';

  @override
  String get videoSettingsSubtitleSize => 'Untertitelgröße';

  @override
  String get videoSettingsSubtitleBackground => 'Untertitel-Hintergrund';

  @override
  String get videoSettingsSubtitleBackgroundHint =>
      'Dunkler Kasten hinter dem Text statt einer Kontur';

  @override
  String get videoSettingsSidecar => 'Untertiteldateien automatisch laden';

  @override
  String get videoSettingsSidecarHint =>
      'Untertiteldateien neben dem Video mit gleichem Namen, z. B. film.de.srt';

  @override
  String get videoSettingsAudioLanguage => 'Bevorzugte Audiosprache';

  @override
  String get videoSettingsSubtitleLanguage => 'Bevorzugte Untertitelsprache';

  @override
  String get videoSettingsLanguageDefault => 'Wie in der Datei';

  @override
  String get videoSettingsLongPressHint =>
      'Video lange drücken für 2× solange gedrückt, mit zwei Fingern zoomen';

  @override
  String get videoSettingsReset => 'Auf Standard zurücksetzen';

  @override
  String get videoSettingsResetMessage =>
      'Alle Videoplayer-Einstellungen auf den Standard zurücksetzen?';

  @override
  String get videoSettingsResume => 'Dort fortsetzen, wo du aufgehört hast';

  @override
  String get videoSettingsResumeHint =>
      'Videos aus dem Videoplayer und der Dateiverwaltung starten an der letzten Stelle';

  @override
  String videoSettingsPercent(int percent) {
    return '$percent %';
  }

  @override
  String get videoPlayerSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get videoPlayerSpeedNormal => 'Normal';

  @override
  String get videoPlayerTracks => 'Audio & Untertitel';

  @override
  String get videoPlayerAudio => 'Audio';

  @override
  String get videoPlayerSubtitles => 'Untertitel';

  @override
  String get videoPlayerSubtitlesOff => 'Aus';

  @override
  String get videoPlayerLoadSubtitles => 'Untertiteldatei laden…';

  @override
  String get videoPlayerSync => 'Synchronisieren…';

  @override
  String get videoPlayerSyncTitle => 'Ton- & Untertitel-Sync';

  @override
  String get videoPlayerSubtitleDelay => 'Untertitel-Verzögerung';

  @override
  String get videoPlayerAudioDelay => 'Ton-Verzögerung';

  @override
  String get videoPlayerDelayEarlier => 'Früher';

  @override
  String get videoPlayerDelayLater => 'Später';

  @override
  String get videoPlayerSubtitleFailed =>
      'Untertiteldatei konnte nicht geladen werden';

  @override
  String videoPlayerTrack(int number) {
    return 'Spur $number';
  }

  @override
  String videoPlayerVolume(int percent) {
    return '$percent %';
  }

  @override
  String get videoPlayerPrevious => 'Vorheriges Video';

  @override
  String get videoPlayerNext => 'Nächstes Video';

  @override
  String videoPlayerBrightness(int percent) {
    return 'Helligkeit $percent %';
  }

  @override
  String videoPlayerZoom(int percent) {
    return 'Zoom $percent %';
  }

  @override
  String videoPlayerHoldSpeed(int speed) {
    return '$speed× solange gedrückt';
  }

  @override
  String get videoPlayerInfo => 'Videoinfo';

  @override
  String get videoPlayerInfoSource => 'Quelle';

  @override
  String get videoPlayerInfoFileSize => 'Dateigröße';

  @override
  String get videoPlayerInfoResolution => 'Auflösung';

  @override
  String get videoPlayerInfoDuration => 'Dauer';

  @override
  String get videoPlayerInfoVideoCodec => 'Videocodec';

  @override
  String get videoPlayerInfoDecoder => 'Decoder';

  @override
  String get videoPlayerInfoFrameRate => 'Bildrate';

  @override
  String get videoPlayerInfoVideoBitrate => 'Video-Bitrate';

  @override
  String get videoPlayerInfoAudioCodec => 'Audiocodec';

  @override
  String get videoPlayerInfoSampleRate => 'Abtastrate';

  @override
  String get videoPlayerInfoChannels => 'Audiokanäle';

  @override
  String get videoPlayerInfoAudioBitrate => 'Audio-Bitrate';

  @override
  String get videoPlayerPictureInPicture => 'Bild-im-Bild';

  @override
  String get videoPlayerNotificationTitle => 'Video';

  @override
  String videoPlayerQualityFallback(String quality) {
    return 'Lädt nicht, auf $quality gewechselt';
  }

  @override
  String get toolNameXFeed => 'X Feed';

  @override
  String get toolDescXFeed =>
      'Deine X-Timeline ohne Werbung, mit nativer Videowiedergabe und Teilen';

  @override
  String get xFeedForYou => 'Für dich';

  @override
  String get xFeedFollowing => 'Folge ich';

  @override
  String get xFeedBookmarks => 'Lesezeichen';

  @override
  String get xFeedBookmarksEmpty => 'Noch keine Lesezeichen';

  @override
  String get xFeedNoMorePosts => 'Keine weiteren Posts';

  @override
  String get xFeedLoadMoreAgain => 'Erneut nachladen';

  @override
  String get xFeedEmpty => 'Hier ist noch nichts';

  @override
  String get xFeedRefresh => 'Aktualisieren';

  @override
  String get xFeedMoreActions => 'Weitere Aktionen';

  @override
  String get xFeedPostTitle => 'Post';

  @override
  String get xFeedPosts => 'Posts';

  @override
  String get xFeedMedia => 'Medien';

  @override
  String get xFeedNow => 'jetzt';

  @override
  String xFeedMinutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String xFeedHoursShort(int hours) {
    return '$hours Std.';
  }

  @override
  String get xFeedBroadcastReplay => 'Aufzeichnung';

  @override
  String get xFeedBroadcastUpcoming => 'Demnächst';

  @override
  String get xFeedBroadcastTitle => 'Liveübertragung';

  @override
  String get xFeedBroadcastLoading => 'Übertragung wird geladen…';

  @override
  String get xFeedBroadcastFailed =>
      'Diese Übertragung konnte nicht geladen werden';

  @override
  String get xFeedBroadcastNotStarted =>
      'Diese Übertragung hat noch nicht begonnen';

  @override
  String get xFeedBroadcastGeoblocked =>
      'Diese Übertragung ist in deiner Region nicht verfügbar';

  @override
  String get xFeedGifBadge => 'GIF';

  @override
  String xFeedReplyingTo(String handle) {
    return 'Antwort an @$handle';
  }

  @override
  String get xFeedSeenSent => 'Gesehen, an X gemeldet';

  @override
  String get xFeedSeenPending => 'Gesehen, noch nicht an X gesendet';

  @override
  String xFeedReposted(String name) {
    return '$name hat repostet';
  }

  @override
  String xFeedFollowingCount(String count) {
    return '$count Folge ich';
  }

  @override
  String xFeedFollowersCount(String count) {
    return '$count Follower';
  }

  @override
  String get xFeedReplies => 'Antworten';

  @override
  String get xFeedRepost => 'Reposten';

  @override
  String get xFeedUndoRepost => 'Repost rückgängig';

  @override
  String get xFeedLike => 'Gefällt mir';

  @override
  String get xFeedUnlike => 'Gefällt mir nicht mehr';

  @override
  String get xFeedBookmark => 'Lesezeichen setzen';

  @override
  String get xFeedRemoveBookmark => 'Lesezeichen entfernen';

  @override
  String get xFeedActionFailed => 'X hat die Aktion nicht angenommen';

  @override
  String get xFeedPlayMedia => 'Video abspielen';

  @override
  String get xFeedViewImage => 'Bild ansehen';

  @override
  String get xFeedShareMedia => 'Medien teilen';

  @override
  String get xFeedSaveMedia => 'Medien speichern';

  @override
  String get xFeedCopyImage => 'Bild kopieren';

  @override
  String get xFeedCopyMediaLink => 'Videolink kopieren';

  @override
  String get xFeedShareLink => 'Link teilen';

  @override
  String get xFeedTranslateTo => 'Posts übersetzen nach';

  @override
  String get xFeedTranslateToApp => 'App-Sprache';

  @override
  String get xFeedAutoTranslate => 'Automatisch übersetzen';

  @override
  String get xFeedAutoTranslateSubtitle =>
      'Posts, die weder auf Englisch noch auf Deutsch sind, einzeln, sobald sie ins Bild kommen';

  @override
  String get xFeedTranslate => 'Post übersetzen';

  @override
  String get xFeedShowOriginal => 'Original anzeigen';

  @override
  String xFeedTranslatedFrom(String language) {
    return 'Übersetzt aus $language';
  }

  @override
  String get xFeedTranslationUnavailable => 'Keine Übersetzung verfügbar';

  @override
  String get xFeedCopyLink => 'Link kopieren';

  @override
  String get xFeedLinkCopied => 'Link kopiert';

  @override
  String get xFeedOpenInBrowser => 'Im Browser öffnen';

  @override
  String get xFeedOpenFailed => 'Keine App kann diesen Link öffnen';

  @override
  String xFeedViewProfile(String handle) {
    return 'Profil von @$handle';
  }

  @override
  String get xFeedDownloading => 'Wird heruntergeladen…';

  @override
  String get xFeedDownloadFailed => 'Download fehlgeschlagen';

  @override
  String get xFeedSearchHint => 'X durchsuchen';

  @override
  String get xFeedSearchTop => 'Top';

  @override
  String get xFeedSearchLatest => 'Neueste';

  @override
  String get xFeedSearchEmpty => 'Keine Ergebnisse';

  @override
  String get xFeedErrorUnauthorized =>
      'X hat die Sitzung abgelehnt. Bitte neu anmelden.';

  @override
  String get xFeedErrorRateLimited =>
      'X begrenzt gerade die Anfragen. In ein paar Minuten erneut versuchen.';

  @override
  String get xFeedErrorNetwork => 'X ist nicht erreichbar. Verbindung prüfen.';

  @override
  String get xFeedErrorUnsupported =>
      'X hat seine Web-API geändert. API-Daten in den Einstellungen aktualisieren oder später erneut versuchen.';

  @override
  String get xFeedErrorServer => 'X hat mit einem Fehler geantwortet';

  @override
  String get xFeedLoginIntro =>
      'Melde dich bei deinem X-Konto an, um deine Timeline zu sehen';

  @override
  String get xFeedLoginPrivacy =>
      'Die Sitzung bleibt im sicheren Speicher dieses Geräts. Die App spricht direkt mit x.com, wie ein Browser.';

  @override
  String get xFeedSessionExpired =>
      'Deine X-Sitzung ist abgelaufen. Bitte neu anmelden.';

  @override
  String get xFeedLoginTitle => 'Bei X anmelden';

  @override
  String get xFeedLogIn => 'Anmelden';

  @override
  String get xFeedLogInAgain => 'Neu anmelden';

  @override
  String get xFeedLogInSubtitle =>
      'Öffnet die Anmeldeseite von x.com in der App';

  @override
  String get xFeedLoggedIn => 'Angemeldet';

  @override
  String xFeedLoggedInAs(String handle) {
    return 'Angemeldet als @$handle';
  }

  @override
  String get xFeedLogOut => 'Abmelden';

  @override
  String get xFeedLogOutBody => 'Entfernt die X-Sitzung von diesem Gerät.';

  @override
  String get xFeedPasteSessionTitle => 'Sitzungs-Cookies eingeben';

  @override
  String get xFeedPasteSessionSubtitle =>
      'auth_token und ct0 aus einem angemeldeten Browser kopieren';

  @override
  String get xFeedPasteSessionHint =>
      'Öffne in einem Browser, in dem du bei x.com angemeldet bist, die Entwicklertools, gehe zu Anwendung (Speicher) › Cookies › https://x.com und kopiere die Werte von auth_token und ct0.';

  @override
  String get xFeedPairReceiveTitle => 'Mit dem Handy anmelden';

  @override
  String get xFeedPairReceiveSubtitle =>
      'Hier einen Code anzeigen und mit ToolLab auf einem angemeldeten Handy scannen';

  @override
  String get xFeedPairReceiveHint =>
      'Öffne auf dem Handy ToolLab › X Feed › Einstellungen › Anmeldung an einen Fernseher senden und scanne diesen Code. Beide Geräte müssen im selben Netzwerk sein.';

  @override
  String get xFeedPairNoNetwork =>
      'Dieses Gerät hat keine Netzwerkadresse, um die Anmeldung zu empfangen.';

  @override
  String get xFeedPairFailed =>
      'Der Empfang der Anmeldung konnte nicht gestartet werden';

  @override
  String get xFeedPairSendTitle => 'Anmeldung an einen Fernseher senden';

  @override
  String get xFeedPairSendSubtitle =>
      'Den Code scannen, den ein Fernseher unter Mit dem Handy anmelden zeigt';

  @override
  String get xFeedPairSendHint =>
      'Richte die Kamera auf den Code am Fernseher. Die Anmeldung wird verschlüsselt über dein lokales Netzwerk gesendet.';

  @override
  String get xFeedPairSent => 'Anmeldung an den Fernseher gesendet';

  @override
  String get xFeedPairSendFailed =>
      'Der Fernseher ist nicht erreichbar. Prüfe, ob beide Geräte im selben Netzwerk sind.';

  @override
  String get xFeedSettingsTitle => 'X-Feed-Einstellungen';

  @override
  String get xFeedAccountSection => 'Konto';

  @override
  String get xFeedFeedSection => 'Feed';

  @override
  String get xFeedStartTab => 'Starten mit';

  @override
  String get xFeedHideReposts => 'Reposts ausblenden';

  @override
  String get xFeedHideReplies => 'Antworten ausblenden';

  @override
  String get xFeedCropPortrait => 'Hochkant-Medien zuschneiden';

  @override
  String get xFeedCropPortraitSubtitle =>
      'Hochformatige Bilder und Videos breiter im Format 4:5 zeigen, oben und unten beschnitten';

  @override
  String get xFeedBoost => 'Boosten: als geteilt melden';

  @override
  String get xFeedBoosted => 'Geboostet';

  @override
  String get xFeedNotInterested => 'Kein Interesse an diesem Beitrag';

  @override
  String get xFeedNotInterestedDone =>
      'Danke. Du siehst künftig weniger Beiträge wie diesen.';

  @override
  String get xFeedUndo => 'Rückgängig';

  @override
  String get xFeedTextSize => 'Schriftgröße der Beiträge';

  @override
  String xFeedTextSizePercent(int percent) {
    return '$percent %';
  }

  @override
  String get xFeedAdvancedSection => 'Erweitert';

  @override
  String get xFeedApiRefreshHint =>
      'Die App liest die Query-IDs und Feature-Flags von X aus x.com und aktualisiert sie alle paar Stunden oder wenn eine Anfrage abgelehnt wird.';

  @override
  String get xFeedApiRefresh => 'API-Daten jetzt aktualisieren';

  @override
  String get xFeedApiRefreshed => 'API-Daten aktualisiert';

  @override
  String get xFeedHistory => 'Verlauf';

  @override
  String get xFeedHistoryEmpty => 'Noch keine angesehenen Videos';

  @override
  String get xFeedHistoryToday => 'Heute';

  @override
  String get xFeedHistoryWeek => 'Letzte 7 Tage';

  @override
  String get xFeedHistoryMonth => 'Letzte 30 Tage';

  @override
  String get xFeedHistoryYear => 'Letzte 12 Monate';

  @override
  String get xFeedHistoryOlder => 'Älter';

  @override
  String xFeedHistoryVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Videos',
      one: '1 Video',
    );
    return '$_temp0';
  }

  @override
  String xFeedHistoryPlays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wiedergaben',
      one: '1 Wiedergabe',
    );
    return '$_temp0';
  }

  @override
  String xFeedHistoryWatchedTotal(String time) {
    return '$time angesehen';
  }

  @override
  String xFeedHistoryWatched(String time) {
    return '$time angesehen';
  }

  @override
  String xFeedHistoryTopAuthor(String name) {
    return 'meist @$name';
  }

  @override
  String get xFeedHistoryRemove => 'Aus dem Verlauf entfernen';

  @override
  String get xFeedHistoryRemoved => 'Aus dem Verlauf entfernt';

  @override
  String get xFeedHistoryUnavailable => 'Dieses Video ist nicht mehr verfügbar';

  @override
  String get xFeedHistoryOpenOnX => 'Post auf X öffnen';

  @override
  String get xFeedHistorySection => 'Wiedergabeverlauf';

  @override
  String get xFeedHistoryThreshold => 'Gilt als angesehen nach';

  @override
  String get xFeedHistoryThresholdSubtitle =>
      'Kürzere Videos zählen, sobald die Hälfte lief';

  @override
  String xFeedHistorySeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get xFeedHistoryClear => 'Alten Verlauf löschen';

  @override
  String get xFeedHistoryClearSubtitle =>
      'Videos entfernen, die zuletzt vor einem gewählten Zeitpunkt liefen';

  @override
  String get xFeedHistoryClearAll => 'Alles';

  @override
  String xFeedHistoryOlderThanDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return 'Älter als $_temp0';
  }

  @override
  String xFeedHistoryOlderThanMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months Monate',
      one: '1 Monat',
    );
    return 'Älter als $_temp0';
  }

  @override
  String xFeedHistoryOlderThanYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years Jahre',
      one: '1 Jahr',
    );
    return 'Älter als $_temp0';
  }

  @override
  String xFeedHistoryCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Videos entfernt',
      one: '1 Video entfernt',
      zero: 'Nichts zu entfernen',
    );
    return '$_temp0';
  }

  @override
  String get textAiTitle => 'KI-Textwerkzeuge';

  @override
  String get textAiOpen => 'KI-Textwerkzeuge';

  @override
  String get textAiProofread => 'Korrigieren';

  @override
  String get textAiFormal => 'Förmlich';

  @override
  String get textAiShorter => 'Kürzer';

  @override
  String get textAiFriendly => 'Freundlicher';

  @override
  String get textAiTranslate => 'Übersetzen';

  @override
  String textAiTooLong(int limit) {
    return 'Der Text ist zu lang. Markiere einen Abschnitt mit höchstens $limit Zeichen.';
  }

  @override
  String get textAiLanguageUnknown =>
      'Die Sprache des Texts wurde nicht erkannt.';

  @override
  String get textAiDownloadingLanguage => 'Sprachmodell wird heruntergeladen…';

  @override
  String textAiTranslatedFrom(String source, String target) {
    return 'Übersetzt $source → $target';
  }

  @override
  String get textAiCopied => 'In die Zwischenablage kopiert';

  @override
  String get textAiInsert => 'Darunter einfügen';

  @override
  String get textAiReplace => 'Ersetzen';

  @override
  String get textAiTargetAuto => 'Automatisch';

  @override
  String get stringTransformerTypeTranslate => 'Übersetzen (auf dem Gerät)';

  @override
  String stringTransformerDetected(String language) {
    return 'Erkannt: $language';
  }

  @override
  String get stringTransformerTranslating => 'Übersetze…';

  @override
  String get textAiSummaryTitle => 'Zusammenfassung (KI)';

  @override
  String get imgViewPixelateFaces => 'Gesichter verpixeln';

  @override
  String get imgViewNoFacesFound => 'Keine Gesichter gefunden';

  @override
  String imgViewFacesPixelated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gesichter verpixelt',
      one: '1 Gesicht verpixelt',
    );
    return '$_temp0';
  }

  @override
  String imgViewPixelateFacesFailed(String error) {
    return 'Gesichtserkennung fehlgeschlagen: $error';
  }

  @override
  String get imgViewInsightTitle => 'Bildanalyse';

  @override
  String get imgViewInsightTooltip => 'Bild analysieren';

  @override
  String get imgViewLabels => 'Erkannter Inhalt';

  @override
  String get imgViewNoLabels => 'Nichts erkannt';

  @override
  String get imgViewLabelsFailed => 'Bilderkennung fehlgeschlagen';

  @override
  String get imgViewDescription => 'Beschreibung (Alt-Text)';

  @override
  String get imgViewDescribe => 'Beschreiben';

  @override
  String get sketchInkToText => 'Handschrift zu Text';

  @override
  String get sketchInkToShape => 'Form glätten';

  @override
  String get sketchInkRecognizing =>
      'Erkenne… (das Modell wird beim ersten Mal geladen)';

  @override
  String get sketchInkNothingRecognized => 'Nichts erkannt';

  @override
  String sketchInkFailed(String error) {
    return 'Erkennung fehlgeschlagen: $error';
  }

  @override
  String get groceryVoiceTitle => 'Per Sprache hinzufügen';

  @override
  String get groceryVoiceHint =>
      'Sag die Artikel, z. B. „zwei Liter Milch, Brot und fünf Äpfel“.';

  @override
  String get groceryVoiceExample => '2 Liter Milch, Brot, 5 Äpfel';

  @override
  String get voiceInputUnavailable =>
      'Spracherkennung ist auf diesem Gerät nicht verfügbar. Du kannst den Text auch eintippen.';

  @override
  String get voiceInputStart => 'Zuhören starten';

  @override
  String get voiceInputStop => 'Zuhören beenden';

  @override
  String get groceryScanReceipt => 'Kassenbon scannen';

  @override
  String get groceryReadingReceipt => 'Kassenbon wird gelesen…';

  @override
  String groceryReceiptFailed(String error) {
    return 'Kassenbon konnte nicht gelesen werden: $error';
  }

  @override
  String get groceryNothingRecognized => 'Keine Artikel erkannt';

  @override
  String groceryDraftsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel erkannt',
      one: '1 Artikel erkannt',
    );
    return '$_temp0';
  }

  @override
  String groceryDraftsAdd(int count) {
    return '$count hinzufügen';
  }

  @override
  String get groceryReceiptFromFile => 'Kassenbon aus Datei';

  @override
  String get sfTranscribe => 'Transkribieren';

  @override
  String get sfShowTranscript => 'Transkript anzeigen';

  @override
  String get sfTranscriptTitle => 'Transkript';

  @override
  String get sfTranscribingHint =>
      'Läuft offline auf dem Gerät und geht weiter, wenn du dieses Fenster schließt.';

  @override
  String get sfTranscriptNotification => 'Memo wird transkribiert';

  @override
  String get sfTranscriptEmpty => 'Keine Sprache erkannt.';

  @override
  String sfTranscriptFailed(String error) {
    return 'Transkription fehlgeschlagen: $error';
  }

  @override
  String get sfTranscriptSection => 'Transkription';

  @override
  String get sfTranscriptModelTitle => 'Spracherkennungsmodell';

  @override
  String get sfTranscriptModelHint =>
      'Memos werden offline mit Whisper transkribiert. Das Modell wird einmal geladen und bleibt auf dem Gerät.';

  @override
  String get sfTranscriptModelBase => 'Base';

  @override
  String sfTranscriptModelBaseHint(int size) {
    return '$size MB · schneller';
  }

  @override
  String get sfTranscriptModelSmall => 'Small (empfohlen)';

  @override
  String sfTranscriptModelSmallHint(int size) {
    return '$size MB · genauer';
  }

  @override
  String get sfTranscriptLanguage => 'Sprache';

  @override
  String get sfTranscriptLanguageAuto => 'Automatisch erkennen';

  @override
  String get sfTranscriptLanguageDe => 'Deutsch';

  @override
  String get sfTranscriptLanguageEn => 'Englisch';

  @override
  String get sfTranscriptDownload => 'Herunterladen';

  @override
  String get sfTranscriptDownloading => 'Wird heruntergeladen…';

  @override
  String sfTranscriptDownloadingPercent(int percent) {
    return 'Wird heruntergeladen… $percent %';
  }

  @override
  String get sfTranscriptDownloadFailed =>
      'Download fehlgeschlagen. Prüfe die Verbindung und versuche es erneut.';

  @override
  String get sfTranscriptNoModel => 'Noch kein Modell geladen.';

  @override
  String sfTranscriptModelInstalled(String model, int size) {
    return 'Modell: $model ($size MB)';
  }

  @override
  String get sfTranscriptChooseModel => 'Modell wählen';

  @override
  String get sfTranscriptChangeModel => 'Modell wechseln';

  @override
  String get sfTranscriptRemoveModel => 'Modell entfernen';

  @override
  String get sfTranscriptSummary => 'Zusammenfassung';

  @override
  String get sfTranscriptSummarize => 'Zusammenfassen';

  @override
  String get sfTranscriptAsNote => 'Als Notiz';

  @override
  String get sfTranscriptRetranscribe => 'Neu transkribieren';

  @override
  String get sfTranscriptDelete => 'Transkript löschen';

  @override
  String get sfTranscriptCancel => 'Transkription abbrechen';

  @override
  String sfTranscriptCancelling(String time) {
    return 'Wird nach dem aktuellen Abschnitt beendet, noch ca. $time.';
  }

  @override
  String get sfTranscriptPreparing => 'Audio wird vorbereitet…';

  @override
  String sfTranscriptChunk(int current, int total) {
    return 'Abschnitt $current von $total';
  }

  @override
  String sfTranscriptRemaining(String time) {
    return 'noch ca. $time';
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
      'Wird nach dem aktuellen Abschnitt beendet. Das kann noch einige Minuten dauern.';

  @override
  String get toolNameTranslator => 'Übersetzer';

  @override
  String get toolDescTranslator =>
      'Text offline übersetzen – getippt, vom Foto oder gesprochen – und das Ergebnis vorlesen.';

  @override
  String get translatorDetectLanguage => 'Sprache erkennen';

  @override
  String translatorDetected(String language) {
    return 'Auto: $language';
  }

  @override
  String get translatorSourceLanguage => 'Ausgangssprache';

  @override
  String get translatorTargetLanguage => 'Zielsprache';

  @override
  String get translatorSwap => 'Sprachen tauschen';

  @override
  String get translatorInputHint => 'Text eingeben oder einfügen';

  @override
  String get translatorOutputHint => 'Hier erscheint die Übersetzung.';

  @override
  String get translatorFromCamera => 'Text von der Kamera';

  @override
  String get translatorFromImage => 'Text aus Bild';

  @override
  String get translatorNoTextFound => 'Kein Text im Bild gefunden.';

  @override
  String translatorImageFailed(String error) {
    return 'Bild konnte nicht gelesen werden: $error';
  }

  @override
  String get translatorVoiceTitle => 'Sprechen';

  @override
  String get translatorVoiceHint =>
      'Sprich in der Ausgangssprache. Bei automatischer Erkennung wird die App-Sprache verwendet.';

  @override
  String get translatorSpeak => 'Vorlesen';

  @override
  String get translatorStopSpeaking => 'Vorlesen beenden';

  @override
  String get translatorSpeechUnavailable =>
      'Sprachausgabe ist auf diesem Gerät nicht verfügbar.';

  @override
  String translatorSpeechLanguageMissing(String language) {
    return 'Keine Stimme für $language installiert. Du kannst sie in den System-Einstellungen zur Sprachausgabe hinzufügen.';
  }

  @override
  String get translatorCopied => 'Übersetzung kopiert';

  @override
  String get translatorDetecting => 'Sprache wird erkannt…';

  @override
  String translatorDownloadingModel(String language) {
    return 'Sprachmodell $language wird geladen (ca. 30 MB, einmalig)…';
  }

  @override
  String get translatorTranslating => 'Wird übersetzt…';

  @override
  String get translatorUndetermined =>
      'Sprache nicht erkannt. Wähle die Ausgangssprache.';

  @override
  String translatorFailed(String error) {
    return 'Übersetzung fehlgeschlagen: $error';
  }

  @override
  String get translatorModelsTitle => 'Sprachmodelle';

  @override
  String get translatorModelsHint =>
      'Übersetzt wird offline mit einem Modell pro Sprache (je ca. 30 MB). Fehlende Modelle werden beim ersten Gebrauch geladen.';

  @override
  String get translatorModelBuiltIn => 'Integriert';

  @override
  String get translatorModelDownloaded => 'Heruntergeladen';

  @override
  String get translatorModelNotDownloaded => 'Nicht heruntergeladen';

  @override
  String get translatorModelDownload => 'Herunterladen';

  @override
  String translatorModelChangeFailed(String language) {
    return 'Das Modell für $language konnte nicht geändert werden.';
  }

  @override
  String get translatorUnsupportedPlatform =>
      'Der Offline-Übersetzer nutzt ML Kit und ist nur unter Android verfügbar.';

  @override
  String get chatAiBackendTooltip => 'KI-Modell';

  @override
  String get chatAiBackendNano => 'Gemini Nano (auf dem Gerät)';

  @override
  String get chatAiBackendDeepSeek => 'DeepSeek (Web-Konto)';

  @override
  String chatAiDeepSeekSignedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String get chatAiDeepSeekSignOut => 'Von DeepSeek abmelden';

  @override
  String get chatAiDeepSeekLoginTitle => 'Bei DeepSeek anmelden';

  @override
  String get chatAiDeepSeekLoginBody =>
      'Chatte mit deinem DeepSeek-Konto wie auf chat.deepseek.com. Einmal anmelden, die Anmeldung bleibt auf diesem Gerät. Das nutzt die inoffizielle Web-Schnittstelle von DeepSeek, die sich jederzeit ändern oder den Zugang sperren kann.';

  @override
  String get chatAiDeepSeekLoginButton => 'Anmelden';

  @override
  String get chatAiDeepSeekPasteToken => 'Token einfügen';

  @override
  String get chatAiDeepSeekTokenHelp =>
      'Öffne in einem Browser, der bei chat.deepseek.com angemeldet ist, die Entwicklertools und kopiere den Wert von userToken aus dem Local Storage.';

  @override
  String get chatAiDeepSeekSignedIn => 'Bei DeepSeek angemeldet';

  @override
  String get chatAiDeepThink => 'DeepThink';

  @override
  String get chatAiDeepSeekSearch => 'Suche';

  @override
  String get chatAiThoughts => 'Gedanken';

  @override
  String get chatAiDeepSeekErrorUnauthorized =>
      'Die DeepSeek-Anmeldung ist nicht mehr gültig. Bitte neu anmelden.';

  @override
  String get chatAiDeepSeekErrorBanned => 'DeepSeek hat dieses Konto gesperrt.';

  @override
  String get chatAiDeepSeekErrorChallenge =>
      'Die Sicherheitsprüfung von DeepSeek ist fehlgeschlagen. Versuch es später nochmal.';

  @override
  String get chatAiDeepSeekErrorNetwork => 'Keine Verbindung zu DeepSeek.';

  @override
  String chatAiDeepSeekErrorServer(String detail) {
    return 'DeepSeek-Fehler: $detail';
  }

  @override
  String get chatAiModeLocal => 'Lokal';

  @override
  String get chatAiYou => 'Du';

  @override
  String get chatAiDeepSeekCopyToken => 'Token kopieren';

  @override
  String get chatAiDeepSeekSetToken => 'Token setzen';

  @override
  String get chatAiDeepSeekTokenCopied =>
      'Token kopiert. Halte ihn geheim: Er gibt vollen Zugriff auf dein DeepSeek-Konto.';

  @override
  String get chatAiDeepSeekSignOutConfirm =>
      'Auf diesem Gerät von DeepSeek abmelden? Um wieder mit DeepSeek zu chatten, musst du dich neu anmelden oder den Token setzen.';

  @override
  String get toolNameVideoPlayer => 'Videoplayer';

  @override
  String get toolDescVideoPlayer =>
      'Videodateien mit Gesten, Geschwindigkeit und Untertiteln abspielen';

  @override
  String get videoPlayerToolTypeLabel => 'Videos';

  @override
  String get videoPlayerToolDropTitle => 'Video öffnen';

  @override
  String get videoPlayerToolDropSubtitle => 'Videodatei hier ablegen';

  @override
  String get videoPlayerToolRecent => 'Zuletzt angesehen';

  @override
  String get videoPlayerToolClearRecent => 'Liste leeren';

  @override
  String get videoPlayerToolClearRecentMessage =>
      'Alle Videos aus der Liste entfernen? Gespeicherte Positionen gehen verloren.';

  @override
  String get videoPlayerToolRemoveRecent => 'Aus der Liste entfernen';

  @override
  String get videoPlayerToolWatched => 'Angesehen';

  @override
  String get videoPlayerToolMissing => 'Datei nicht gefunden';

  @override
  String videoPlayerToolProgress(String position, String duration) {
    return '$position von $duration';
  }

  @override
  String get toolNameTodo => 'Aufgaben';

  @override
  String get toolDescTodo =>
      'Aufgaben mit Listen, Ordnern, Tags, Fälligkeiten, wiederkehrenden Erinnerungen und Weckern';

  @override
  String get todoMyDay => 'Mein Tag';

  @override
  String get todoImportant => 'Wichtig';

  @override
  String get todoPlanned => 'Geplant';

  @override
  String get todoAllTasks => 'Alle Aufgaben';

  @override
  String get todoCompleted => 'Erledigt';

  @override
  String get todoDefaultList => 'Aufgaben';

  @override
  String get todoTags => 'Tags';

  @override
  String get todoNewList => 'Neue Liste';

  @override
  String get todoNewFolder => 'Neuer Ordner';

  @override
  String get todoFolderEmpty => 'Keine Listen in diesem Ordner';

  @override
  String get todoFolderName => 'Ordnername';

  @override
  String get todoFolder => 'Ordner';

  @override
  String get todoNoFolder => 'Kein Ordner';

  @override
  String get todoRenameFolder => 'Ordner umbenennen';

  @override
  String get todoDeleteFolder => 'Ordner löschen';

  @override
  String get todoDeleteFolderHint => 'Enthaltene Listen bleiben erhalten';

  @override
  String get todoEditList => 'Liste bearbeiten';

  @override
  String get todoListName => 'Listenname';

  @override
  String get todoEmoji => 'Symbol';

  @override
  String get todoDeleteListTitle => 'Liste löschen';

  @override
  String todoDeleteListMessage(String name) {
    return '\"$name\" und alle Aufgaben darin löschen?';
  }

  @override
  String get todoList => 'Liste';

  @override
  String get todoToday => 'Heute';

  @override
  String get todoTomorrow => 'Morgen';

  @override
  String get todoYesterday => 'Gestern';

  @override
  String get todoNextWeek => 'Nächste Woche';

  @override
  String get todoLaterToday => 'Später heute';

  @override
  String get todoAddTaskHint =>
      'Aufgabe hinzufügen – z. B. \"morgen 9:00 #haus !\"';

  @override
  String get todoSearchHint =>
      'Aufgaben, Notizen, Schritte und Tags durchsuchen';

  @override
  String get todoSearchResults => 'Suchergebnisse';

  @override
  String todoCompletedCount(int count) {
    return 'Erledigt ($count)';
  }

  @override
  String todoCompletedSnack(String title) {
    return '\"$title\" erledigt';
  }

  @override
  String todoDeletedSnack(String title) {
    return '\"$title\" gelöscht';
  }

  @override
  String get todoUndo => 'Rückgängig';

  @override
  String todoStepsProgress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get todoGroupOverdue => 'Überfällig';

  @override
  String get todoGroupThisWeek => 'Diese Woche';

  @override
  String get todoGroupLater => 'Später';

  @override
  String get todoEmptyMyDay =>
      'Konzentriere dich auf deinen Tag. Füge hier Aufgaben hinzu oder wähle sie aus deinen Listen.';

  @override
  String get todoEmptyImportant =>
      'Markiere Aufgaben mit einem Stern, um sie hier zu sehen.';

  @override
  String get todoEmptyPlanned =>
      'Aufgaben mit Fälligkeitsdatum erscheinen hier.';

  @override
  String get todoEmptyCompleted => 'Noch nichts erledigt.';

  @override
  String get todoEmptyList => 'Noch keine Aufgaben. Füge unten eine hinzu.';

  @override
  String get todoEmptySearch => 'Keine passenden Aufgaben.';

  @override
  String get todoTaskMissing => 'Diese Aufgabe existiert nicht mehr.';

  @override
  String get todoAddNote => 'Notiz hinzufügen';

  @override
  String get todoAddStep => 'Schritt hinzufügen';

  @override
  String get todoNextStep => 'Nächster Schritt';

  @override
  String get todoAddToMyDay => 'Zu „Mein Tag“ hinzufügen';

  @override
  String get todoAddedToMyDay => 'Zu „Mein Tag“ hinzugefügt';

  @override
  String get todoRemindMe => 'Erinnern';

  @override
  String get todoAddReminder => 'Weitere Erinnerung hinzufügen';

  @override
  String get todoReminder => 'Erinnerung';

  @override
  String get todoAlarm => 'Wecker';

  @override
  String get todoAlarmHint =>
      'Klingelt und erscheint im Vollbild, auch bei gesperrtem Telefon';

  @override
  String get todoMakeAlarm => 'In Wecker umwandeln';

  @override
  String get todoMakeReminder => 'In Erinnerung umwandeln';

  @override
  String get todoAddDueDate => 'Fälligkeitsdatum hinzufügen';

  @override
  String todoDueOn(String date) {
    return 'Fällig $date';
  }

  @override
  String get todoDue => 'Fällig';

  @override
  String get todoRepeat => 'Wiederholen';

  @override
  String get todoRemove => 'Entfernen';

  @override
  String get todoPickDate => 'Datum wählen';

  @override
  String get todoPickDateTime => 'Datum und Uhrzeit wählen';

  @override
  String get todoAddTimeQuestion => 'Uhrzeit hinzufügen?';

  @override
  String get todoAllDay => 'Ganztägig';

  @override
  String get todoSetTime => 'Uhrzeit festlegen';

  @override
  String get todoAtDueTime => 'Zur Fälligkeit';

  @override
  String get todoOnDueDate => 'Am Fälligkeitstag';

  @override
  String get todoDayBefore => 'Am Vortag';

  @override
  String todoMinutesBefore(int minutes) {
    return '$minutes Min. vorher';
  }

  @override
  String get todoHourBefore => '1 Stunde vorher';

  @override
  String get todoRepeatDaily => 'Täglich';

  @override
  String get todoRepeatWeekdays => 'Werktags';

  @override
  String get todoRepeatWeekly => 'Wöchentlich';

  @override
  String get todoRepeatMonthly => 'Monatlich';

  @override
  String get todoRepeatYearly => 'Jährlich';

  @override
  String todoRepeatEveryDays(int count) {
    return 'Alle $count Tage';
  }

  @override
  String todoRepeatEveryWeeks(int count) {
    return 'Alle $count Wochen';
  }

  @override
  String todoRepeatEveryMonths(int count) {
    return 'Alle $count Monate';
  }

  @override
  String todoRepeatEveryYears(int count) {
    return 'Alle $count Jahre';
  }

  @override
  String todoRepeatUntil(String date) {
    return 'bis $date';
  }

  @override
  String get todoRepeatForever => 'Endet nie';

  @override
  String get todoRepeatCustom => 'Benutzerdefiniert';

  @override
  String get todoRepeatEvery => 'Alle';

  @override
  String get todoUnitDays => 'Tage';

  @override
  String get todoUnitWeeks => 'Wochen';

  @override
  String get todoUnitMonths => 'Monate';

  @override
  String get todoUnitYears => 'Jahre';

  @override
  String todoMonthlyOnDay(int day) {
    return 'Am $day.';
  }

  @override
  String get todoNthFirst => 'Ersten';

  @override
  String get todoNthSecond => 'Zweiten';

  @override
  String get todoNthThird => 'Dritten';

  @override
  String get todoNthFourth => 'Vierten';

  @override
  String get todoNthLast => 'Letzten';

  @override
  String get todoAddTag => 'Tag hinzufügen';

  @override
  String get todoAddFile => 'Datei hinzufügen';

  @override
  String get todoTakePhoto => 'Foto aufnehmen';

  @override
  String get todoShare => 'Teilen';

  @override
  String get todoDeleteAttachment => 'Anhang löschen?';

  @override
  String todoAttachmentTooLarge(String size) {
    return 'Anhänge dürfen höchstens $size groß sein.';
  }

  @override
  String todoCreatedOn(String date) {
    return 'Erstellt $date';
  }

  @override
  String todoCompletedOn(String date) {
    return 'Erledigt $date';
  }

  @override
  String get todoSort => 'Sortieren';

  @override
  String get todoSortManual => 'Manuell';

  @override
  String get todoSortDue => 'Fälligkeitsdatum';

  @override
  String get todoSortImportance => 'Wichtigkeit';

  @override
  String get todoSortAlphabetical => 'Alphabetisch';

  @override
  String get todoSortCreated => 'Erstellungsdatum';

  @override
  String get todoSyncNow => 'Jetzt synchronisieren';

  @override
  String get todoSyncNotConfigured =>
      'Sync ist aus. Richte in den Sync-Einstellungen einen Server ein und aktiviere ihn für Aufgaben.';

  @override
  String get todoSyncFailed =>
      'Synchronisierung fehlgeschlagen. Neuer Versuch später.';

  @override
  String get todoSettings => 'Aufgaben-Einstellungen';

  @override
  String get todoPermissionBanner =>
      'Erinnerungen kommen eventuell verspätet oder gar nicht an.';

  @override
  String get todoPermissionNotifications => 'Benachrichtigungen erlauben';

  @override
  String get todoPermissionExact => 'Exakte Wecker erlauben';

  @override
  String get todoPermissionFullScreen => 'Vollbild-Wecker erlauben';

  @override
  String get todoPermissionGranted => 'Erlaubt';

  @override
  String get todoPermissionMissing =>
      'Nicht erlaubt – tippen zum Öffnen der Einstellungen';

  @override
  String get todoBackgroundTitle => 'Hintergrundaktualisierung';

  @override
  String get todoBackgroundSubtitle =>
      'Synchronisiert, übernimmt Widget-Aktionen und plant wiederkehrende Erinnerungen';

  @override
  String get todoDesktopRemindersTitle => 'Desktop-Erinnerungen';

  @override
  String get todoDesktopRemindersSubtitle =>
      'Erinnerungen erscheinen als Systembenachrichtigung, solange ToolLab läuft.';

  @override
  String get todoQuickAddHelpTitle => 'Schnell hinzufügen';

  @override
  String get todoSwipeTitle => 'Wischgesten';

  @override
  String get todoSwipeRight => 'Nach rechts wischen';

  @override
  String get todoSwipeLeft => 'Nach links wischen';

  @override
  String get todoSwipeHint =>
      'Wischgesten, die am Bildschirmrand beginnen, werden ignoriert, damit die Zurück-Geste nichts auslöst.';

  @override
  String get todoSwipeNone => 'Aus';

  @override
  String get todoSwipeComplete => 'Als erledigt markieren';

  @override
  String get todoSwipeDelete => 'Löschen';

  @override
  String get todoSwipeImportant => 'Wichtig umschalten';

  @override
  String get todoSwipeMyDay => 'Mein Tag umschalten';

  @override
  String get todoDefaultReminderTime => 'Standard-Erinnerungszeit';

  @override
  String get todoDefaultReminderTimeHint =>
      'Gilt für Erinnerungen bei ganztägiger Fälligkeit und für Datumsvorschläge.';

  @override
  String get todoSwipeTomorrow => 'Auf morgen verschieben';

  @override
  String get todoSwipeNextWeek => 'Auf nächste Woche verschieben';

  @override
  String todoMovedTomorrowSnack(String title) {
    return '\"$title\" auf morgen verschoben';
  }

  @override
  String todoMovedNextWeekSnack(String title) {
    return '\"$title\" auf nächste Woche verschoben';
  }

  @override
  String get todoMoveOverdue => 'Verschieben';

  @override
  String todoMovedOverdueSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben verschoben',
      one: '1 Aufgabe verschoben',
    );
    return '$_temp0';
  }

  @override
  String get todoRepeatAfterCompletion => 'Ab Erledigung';

  @override
  String get todoRepeatAfterCompletionHint =>
      'Zählt den Abstand ab dem Tag, an dem die Aufgabe erledigt wird';

  @override
  String get todoEditNote => 'Notiz bearbeiten';

  @override
  String get todoShortcutsTitle => 'Tastenkürzel';

  @override
  String get todoShortcutsHelp =>
      'Strg+N neue Aufgabe · Strg+F Suche\n↑ ↓ auswählen · Enter öffnen · Esc abwählen\nLeertaste erledigt · Entf löschen · I wichtig · M Mein Tag · T morgen';

  @override
  String get todoUpcomingTitle => 'Anstehende Erinnerungen';

  @override
  String get todoUpcomingSubtitle => 'Was als Nächstes geplant ist';

  @override
  String get todoUpcomingEmpty => 'Keine Erinnerungen geplant';

  @override
  String get todoSnoozed => 'Geschlummert';

  @override
  String get todoCalendarView => 'Kalenderansicht';

  @override
  String get todoListView => 'Listenansicht';

  @override
  String get todoPreviousMonth => 'Vorheriger Monat';

  @override
  String get todoNextMonth => 'Nächster Monat';

  @override
  String get todoCalendarEmptyDay => 'An diesem Tag ist nichts fällig';

  @override
  String get todoCalendarDragHint =>
      'Aufgabe lange drücken und auf einen Tag ziehen, um sie zu verschieben';

  @override
  String todoMovedToDaySnack(String title, String day) {
    return '\"$title\" auf $day verschoben';
  }

  @override
  String get todoQuickAddHelp =>
      'heute, morgen, freitag, 24.12., in 3 tagen · 9:00, um 18 · #tag · ! wichtig · täglich, werktags, jeden montag, alle 2 wochen';

  @override
  String get todoShowLists => 'Listen';

  @override
  String get todoThisWeek => 'Diese Woche';

  @override
  String get todoNoDate => 'Ohne Datum';

  @override
  String get todoDigestTitle => 'Dein Tag';

  @override
  String todoDigestDue(int count) {
    return '$count heute fällig';
  }

  @override
  String todoDigestOverdue(int count) {
    return '$count überfällig';
  }

  @override
  String todoDigestMyDay(int count) {
    return '$count in Mein Tag';
  }

  @override
  String todoMinutes(int count) {
    return '$count Min.';
  }

  @override
  String todoDays(int count) {
    return '$count Tage';
  }

  @override
  String get todoOff => 'Aus';

  @override
  String get todoNever => 'Nie';

  @override
  String get todoSnoozeLength => 'Schlummerdauer';

  @override
  String get todoSnoozeLengthHint =>
      'Für die Schlummern-Taste bei Erinnerungen und Alarmen';

  @override
  String get todoAlarmSound => 'Alarmton';

  @override
  String get todoAlarmSoundHint => 'Ton in den Systemeinstellungen wählen';

  @override
  String get todoAlarmPlaySound => 'Alarmton abspielen';

  @override
  String get todoAlarmVibrate => 'Bei Alarm vibrieren';

  @override
  String get todoAlarmRingHint =>
      'Endet nach einer Minute; die Benachrichtigung bleibt';

  @override
  String get todoRepeatReminders => 'Erinnerungen wiederholen';

  @override
  String get todoRepeatRemindersHint =>
      'Meldet sich in diesem Abstand erneut, bis die Aufgabe erledigt, geschlummert oder geschlossen ist';

  @override
  String get todoRepeatAllTasks => 'Für alle Aufgaben wiederholen';

  @override
  String get todoRepeatAllTasksHint => 'Aus: nur wichtige Aufgaben';

  @override
  String get todoDigest => 'Tägliche Übersicht';

  @override
  String get todoDigestHint =>
      'Eine Benachrichtigung mit allem, was fällig und überfällig ist';

  @override
  String get todoDigestTime => 'Uhrzeit der Übersicht';

  @override
  String get todoCleanup => 'Erledigte Aufgaben entfernen';

  @override
  String get todoCleanupHint => 'Löscht erledigte Aufgaben nach dieser Zeit';

  @override
  String get todoTrash => 'Zuletzt gelöscht';

  @override
  String get todoTrashHint =>
      'Gelöschte Aufgaben bleiben 30 Tage auf diesem Gerät';

  @override
  String get todoTrashEmpty => 'Zuletzt wurde nichts gelöscht';

  @override
  String get todoRestore => 'Wiederherstellen';

  @override
  String get todoRestoreAll => 'Alle wiederherstellen';

  @override
  String get todoEmptyTrash => 'Leeren';

  @override
  String get todoEmptyTrashTitle => 'Zuletzt gelöscht leeren?';

  @override
  String get todoEmptyTrashMessage =>
      'Diese Aufgaben lassen sich dann nicht mehr wiederherstellen.';

  @override
  String todoRestoredSnack(String title) {
    return '„$title“ wiederhergestellt';
  }

  @override
  String todoDeletedOn(String date) {
    return 'Gelöscht $date';
  }

  @override
  String get todoStartDate => 'Ausblenden bis';

  @override
  String todoHiddenUntil(String date) {
    return 'Ausgeblendet bis $date';
  }

  @override
  String todoStartsMeta(String date) {
    return 'Ab $date';
  }

  @override
  String todoDeferredCount(int count) {
    return 'Später ($count)';
  }

  @override
  String get todoFilters => 'Filter';

  @override
  String get todoNewFilter => 'Neuer Filter';

  @override
  String get todoEditFilter => 'Filter bearbeiten';

  @override
  String get todoDeleteFilter => 'Filter löschen';

  @override
  String todoDeleteFilterMessage(String title) {
    return 'Filter „$title“ löschen? Die Aufgaben bleiben erhalten.';
  }

  @override
  String get todoFilterName => 'Name';

  @override
  String get todoFilterList => 'Liste';

  @override
  String get todoFilterTag => 'Tag';

  @override
  String get todoFilterAny => 'Alle';

  @override
  String get todoFilterDue => 'Fällig';

  @override
  String get todoFilterDueOverdue => 'Überfällig';

  @override
  String get todoFilterDueToday => 'Bis heute';

  @override
  String get todoFilterDueNext7 => 'Nächste 7 Tage';

  @override
  String get todoFilterImportantOnly => 'Nur wichtige';

  @override
  String get todoEmptyFilter => 'Keine Aufgabe passt zu diesem Filter';

  @override
  String get toolNameWeather => 'Wetter';

  @override
  String get toolDescWeather =>
      'DWD-Vorhersage, Live-Messwerte, Unwetterwarnungen und Regenradar';

  @override
  String get weatherMyLocation => 'Mein Standort';

  @override
  String get weatherAddPlace => 'Ort hinzufügen';

  @override
  String get weatherSearchHint => 'Stadt oder Ort suchen';

  @override
  String get weatherSearchPlaces => 'Orte';

  @override
  String get weatherSearchStations => 'Wetterstationen';

  @override
  String get weatherSearchNoResults => 'Keine Orte gefunden';

  @override
  String get weatherSearchFailed => 'Suche fehlgeschlagen. Verbindung prüfen.';

  @override
  String get weatherSearchPrompt => 'Mit Enter suchen';

  @override
  String get weatherUseMyLocation => 'Meinen Standort verwenden';

  @override
  String get weatherLocalStation => 'Lokale Wetterstation';

  @override
  String get weatherLocalStationSubtitle =>
      'Eigenen Stations-Server über seine Adresse abfragen';

  @override
  String get weatherLocalStationAddress => 'Server-Adresse';

  @override
  String get weatherLocalStationHelper =>
      'Die App liest weather-station.json unter dieser Adresse';

  @override
  String get weatherLocalStationCheck => 'Prüfen';

  @override
  String get weatherLocalStationAdd => 'Hinzufügen';

  @override
  String get weatherLocalStationInvalidAddress =>
      'Eine http- oder https-Adresse eingeben';

  @override
  String get weatherLocalStationUnreachable =>
      'Der Server ist nicht erreichbar';

  @override
  String get weatherLocalStationNotFound =>
      'Keine weather-station.json unter dieser Adresse';

  @override
  String get weatherLocalStationInvalid =>
      'Die Antwort ist keine gültige Stationsbeschreibung';

  @override
  String weatherLocalStationVersion(int version) {
    return 'Die Station nutzt Schnittstellenversion $version, die diese App noch nicht unterstützt';
  }

  @override
  String get weatherLocalStationOffers => 'Liefert';

  @override
  String get weatherLocalStationMeasurements => 'Messwerte';

  @override
  String get weatherLocalStationForecast => 'Vorhersage';

  @override
  String get weatherLocalStationWarnings => 'Warnungen';

  @override
  String get weatherLocalStationDays => 'Sonnenauf- und -untergang';

  @override
  String weatherLocalStationFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Werte',
      one: '1 Wert',
    );
    return '$_temp0';
  }

  @override
  String get weatherLocalStationFallback =>
      'Was die Station nicht liefert, ergänzt der DWD für ihren Standort.';

  @override
  String weatherSourceLocal(String station) {
    return '$station (lokal)';
  }

  @override
  String get weatherSearchAttribution =>
      'Ortssuche © OpenStreetMap-Mitwirkende';

  @override
  String get weatherEmptyTitle => 'Wetter für deine Orte';

  @override
  String get weatherEmptyMessage =>
      'Füge einen Ort hinzu, um DWD-Vorhersage, Live-Messwerte und Warnungen zu sehen.';

  @override
  String get weatherPlaces => 'Orte';

  @override
  String get weatherDefaultPlace => 'Standard-Ort';

  @override
  String get weatherSetDefault => 'Als Standard festlegen';

  @override
  String get weatherRename => 'Umbenennen';

  @override
  String get weatherRenameTitle => 'Ort umbenennen';

  @override
  String get weatherStations => 'Stationen';

  @override
  String get weatherDelete => 'Entfernen';

  @override
  String weatherRemovedSnack(String name) {
    return '„$name“ entfernt';
  }

  @override
  String get weatherUndo => 'Rückgängig';

  @override
  String get weatherRefresh => 'Aktualisieren';

  @override
  String get weatherSettings => 'Einstellungen';

  @override
  String weatherFeelsLike(String temp) {
    return 'Gefühlt $temp';
  }

  @override
  String weatherMeasuredAt(String time, String station) {
    return 'Gemessen $time · $station';
  }

  @override
  String get weatherForecastValue => 'Vorhersage für diese Stunde';

  @override
  String weatherUpdated(String time) {
    return 'Stand $time';
  }

  @override
  String get weatherOffline => 'Offline – gespeicherte Daten';

  @override
  String get weatherLoadFailed => 'Wetterdaten konnten nicht geladen werden.';

  @override
  String get weatherRetry => 'Erneut versuchen';

  @override
  String get weatherHourly => 'Nächste 48 Stunden';

  @override
  String get weatherDaily => '10-Tage-Vorhersage';

  @override
  String get weatherDetails => 'Details';

  @override
  String get weatherTrend => '10-Tage-Verlauf';

  @override
  String get weatherNow => 'Jetzt';

  @override
  String get weatherToday => 'Heute';

  @override
  String get weatherTomorrow => 'Morgen';

  @override
  String get weatherTemperature => 'Temperatur';

  @override
  String get weatherWind => 'Wind';

  @override
  String weatherGusts(String value) {
    return 'Böen $value';
  }

  @override
  String get weatherHumidity => 'Luftfeuchte';

  @override
  String get weatherDewPoint => 'Taupunkt';

  @override
  String get weatherPressure => 'Luftdruck';

  @override
  String get weatherVisibility => 'Sicht';

  @override
  String get weatherCloudCover => 'Bewölkung';

  @override
  String get weatherPrecipitation => 'Niederschlag';

  @override
  String weatherPrecipitation24h(String value) {
    return '$value in den letzten 24 h';
  }

  @override
  String get weatherPrecipitationProbability => 'Regenrisiko';

  @override
  String get weatherSunshine => 'Sonnenschein';

  @override
  String weatherSunshineHours(String hours) {
    return '$hours Std.';
  }

  @override
  String get weatherSun => 'Sonne';

  @override
  String get weatherSunrise => 'Aufgang';

  @override
  String get weatherSunset => 'Untergang';

  @override
  String weatherDaylight(String duration) {
    return '$duration Tageslicht';
  }

  @override
  String get weatherMoon => 'Mond';

  @override
  String get weatherMoonPhase0 => 'Neumond';

  @override
  String get weatherMoonPhase1 => 'Zunehmende Sichel';

  @override
  String get weatherMoonPhase2 => 'Erstes Viertel';

  @override
  String get weatherMoonPhase3 => 'Zunehmender Mond';

  @override
  String get weatherMoonPhase4 => 'Vollmond';

  @override
  String get weatherMoonPhase5 => 'Abnehmender Mond';

  @override
  String get weatherMoonPhase6 => 'Letztes Viertel';

  @override
  String get weatherMoonPhase7 => 'Abnehmende Sichel';

  @override
  String get weatherCondClear => 'Klar';

  @override
  String get weatherCondMostlyClear => 'Heiter';

  @override
  String get weatherCondPartlyCloudy => 'Wolkig';

  @override
  String get weatherCondCloudy => 'Stark bewölkt';

  @override
  String get weatherCondOvercast => 'Bedeckt';

  @override
  String get weatherCondFog => 'Nebel';

  @override
  String get weatherCondDrizzle => 'Nieselregen';

  @override
  String get weatherCondFreezingDrizzle => 'Gefrierender Niesel';

  @override
  String get weatherCondLightRain => 'Leichter Regen';

  @override
  String get weatherCondRain => 'Regen';

  @override
  String get weatherCondHeavyRain => 'Starkregen';

  @override
  String get weatherCondFreezingRain => 'Gefrierender Regen';

  @override
  String get weatherCondSleet => 'Schneeregen';

  @override
  String get weatherCondLightSnow => 'Leichter Schneefall';

  @override
  String get weatherCondSnow => 'Schneefall';

  @override
  String get weatherCondHeavySnow => 'Starker Schneefall';

  @override
  String get weatherCondHail => 'Hagel';

  @override
  String get weatherCondRainShower => 'Regenschauer';

  @override
  String get weatherCondSleetShower => 'Schneeregenschauer';

  @override
  String get weatherCondSnowShower => 'Schneeschauer';

  @override
  String get weatherCondThunderstorm => 'Gewitter';

  @override
  String get weatherDir0 => 'N';

  @override
  String get weatherDir1 => 'NNO';

  @override
  String get weatherDir2 => 'NO';

  @override
  String get weatherDir3 => 'ONO';

  @override
  String get weatherDir4 => 'O';

  @override
  String get weatherDir5 => 'OSO';

  @override
  String get weatherDir6 => 'SO';

  @override
  String get weatherDir7 => 'SSO';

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
  String get weatherWarningLevel1 => 'Wetterwarnung';

  @override
  String get weatherWarningLevel2 => 'Markantes Wetter';

  @override
  String get weatherWarningLevel3 => 'Unwetterwarnung';

  @override
  String get weatherWarningLevel4 => 'Extremes Unwetter';

  @override
  String weatherWarningFrom(String time) {
    return 'ab $time';
  }

  @override
  String weatherWarningUntil(String time) {
    return 'bis $time';
  }

  @override
  String get weatherWarningInstruction => 'Handlungsempfehlung';

  @override
  String get weatherWarningNowcast => 'Kurzfristwarnung';

  @override
  String get weatherWarningSource => 'Quelle: Deutscher Wetterdienst';

  @override
  String weatherWarningsMore(int count) {
    return '+$count weitere';
  }

  @override
  String get weatherStationForecast => 'Vorhersagestation';

  @override
  String get weatherStationObservation => 'Messstation';

  @override
  String get weatherStationAuto => 'Automatisch (nächste)';

  @override
  String weatherStationDistance(String distance, String elevation) {
    return '$distance km · $elevation m';
  }

  @override
  String weatherSourceForecast(String station) {
    return 'Vorhersage: $station';
  }

  @override
  String weatherSourceObservation(String station) {
    return 'Messwerte: $station';
  }

  @override
  String get weatherSourceAttribution => 'Daten: Deutscher Wetterdienst (DWD)';

  @override
  String get weatherUnits => 'Einheiten';

  @override
  String get weatherAutoRefresh => 'Aktualisieren, solange geöffnet';

  @override
  String get weatherRefreshOff => 'Aus';

  @override
  String weatherRefreshMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get weatherNotifyLevel => 'Benachrichtigen ab';

  @override
  String get weatherNotifyLevelHint =>
      'Jede Auswahl gilt ab dieser Stufe aufwärts. Benachrichtigungen gelten für den Standard-Ort; bei geschlossener App braucht das die Aktualisierung im Hintergrund.';

  @override
  String get weatherNotificationsBlocked =>
      'Benachrichtigungen sind für ToolLab ausgeschaltet';

  @override
  String get weatherNotificationsAllow => 'Erlauben';

  @override
  String get weatherAnimatedIcons => 'Animierte Wettersymbole';

  @override
  String get weatherSettingsPlaces => 'Orte';

  @override
  String get weatherDefaultPlaceHint =>
      'Wird zuerst geöffnet und für Hintergrund-Aktualisierung und Warnungen genutzt';

  @override
  String get weatherDefaultPlaceFirst => 'Erster Ort in der Liste';

  @override
  String get weatherSettingsDisplay => 'Anzeige';

  @override
  String get weatherSettingsWarnings => 'Warnungen';

  @override
  String get weatherShowLevel => 'In Übersicht und Widget anzeigen ab';

  @override
  String get weatherSettingsWidget => 'Startbildschirm-Widget';

  @override
  String get weatherWidgetDetails => 'Zusatzinfos';

  @override
  String get weatherWidgetDetailsHint =>
      'Zeilen, die ein breites Widget neben der Temperatur zeigt, wenn Platz ist.';

  @override
  String get weatherFeelsLikeLabel => 'Gefühlt';

  @override
  String get weatherMoveUp => 'Nach oben';

  @override
  String get weatherMoveDown => 'Nach unten';

  @override
  String get weatherOpenMap => 'Auf Karte zeigen';

  @override
  String get weatherSettingsBackground => 'Aktualisierung im Hintergrund';

  @override
  String get weatherSettingsBackgroundHint =>
      'Hält das Wetter aktuell, während die App geschlossen ist. Android legt den genauen Zeitpunkt fest und bündelt Läufe mit anderen Apps, um Akku zu sparen.';

  @override
  String get weatherBackgroundTask => 'Wetter aktualisieren';

  @override
  String get weatherBackgroundTaskHint => 'Lädt nur Daten, die veraltet sind';

  @override
  String get weatherBackgroundScope => 'Zu aktualisierende Orte';

  @override
  String get weatherBackgroundScopeDefault => 'Standard-Ort';

  @override
  String get weatherBackgroundScopeAll => 'Alle Orte';

  @override
  String get weatherQuietHours => 'Nachts pausieren';

  @override
  String get weatherQuietHoursHint =>
      'In dieser Zeit keine Aktualisierung im Hintergrund';

  @override
  String get weatherQuietFrom => 'Von';

  @override
  String get weatherQuietTo => 'Bis';

  @override
  String get weatherWifiOnly => 'Nur über WLAN';

  @override
  String get weatherWifiOnlyHint => 'Spart mobile Daten';

  @override
  String get weatherBatteryNotLow => 'Bei schwachem Akku pausieren';

  @override
  String get weatherBatteryNotLowHint =>
      'Wartet, bis der Akku wieder geladen ist';

  @override
  String get weatherSettingsRadar => 'Regenradar';

  @override
  String get weatherRadarBaseMap => 'Karte';

  @override
  String get weatherRadarPanelSetting => 'Radar neben der Vorhersage';

  @override
  String get weatherRadarPanelSettingHint =>
      'Auf breiten Bildschirmen statt der Vorschaukarte';

  @override
  String get weatherSettingsData => 'Daten';

  @override
  String get weatherClearCache => 'Gespeicherte Wetterdaten löschen';

  @override
  String get weatherClearCacheHint =>
      'Vorhersagen, Messwerte und Radarkarten werden neu geladen; Orte bleiben erhalten';

  @override
  String get weatherCacheCleared => 'Gespeicherte Wetterdaten gelöscht';

  @override
  String get weatherHistory => 'Verlauf';

  @override
  String get weatherHistoryOpen => 'Verlauf öffnen';

  @override
  String get weatherHistoryDay => 'Tag';

  @override
  String get weatherHistoryWeek => 'Woche';

  @override
  String get weatherHistoryMonth => 'Monat';

  @override
  String get weatherHistoryYear => 'Jahr';

  @override
  String get weatherHistoryPrevious => 'Vorheriger Zeitraum';

  @override
  String get weatherHistoryNext => 'Nächster Zeitraum';

  @override
  String get weatherHistoryPickDate => 'Datum wählen';

  @override
  String get weatherHistoryEmpty =>
      'Für diesen Zeitraum ist kein Wetter aufgezeichnet.';

  @override
  String get weatherHistoryStartsNow =>
      'Der Verlauf wird ab jetzt bei jeder Aktualisierung aufgezeichnet; die Aktualisierung im Hintergrund füllt die Lücken.';

  @override
  String get weatherHistoryLast7 => 'Letzte 7 Tage';

  @override
  String get weatherHistoryLowest => 'Tiefstwert';

  @override
  String get weatherHistoryHighest => 'Höchstwert';

  @override
  String get weatherHistoryAverage => 'Mittel';

  @override
  String get weatherHistoryRainDays => 'Regentage (≥ 1 mm)';

  @override
  String get weatherHistoryMaxGust => 'Stärkste Böe';

  @override
  String get weatherHistoryWarmestDay => 'Wärmster Tag';

  @override
  String get weatherHistoryColdestDay => 'Kältester Tag';

  @override
  String get weatherHistoryWettestDay => 'Nassester Tag';

  @override
  String weatherHistoryCoverage(int recorded, int measured) {
    return '$recorded % der Stunden erfasst · $measured % gemessen';
  }

  @override
  String weatherHistoryCompare(String year) {
    return 'Im Vergleich zu $year';
  }

  @override
  String weatherHistoryWarmer(String value) {
    return 'im Mittel $value wärmer';
  }

  @override
  String weatherHistoryColder(String value) {
    return 'im Mittel $value kälter';
  }

  @override
  String get weatherHistorySameTemperature => 'Gleiche Durchschnittstemperatur';

  @override
  String weatherHistoryMoreRain(String value) {
    return '$value mehr Niederschlag';
  }

  @override
  String weatherHistoryLessRain(String value) {
    return '$value weniger Niederschlag';
  }

  @override
  String get weatherHistoryTemperatureChart => 'Temperatur: Tief, Mittel, Hoch';

  @override
  String get weatherHistoryKeep => 'Verlauf behalten';

  @override
  String weatherHistoryKeepMonths(int months) {
    return '$months Monate';
  }

  @override
  String get weatherHistoryKeepForever => 'Unbegrenzt';

  @override
  String weatherHistorySize(int count, String size) {
    return '$count Stunden gespeichert, etwa $size';
  }

  @override
  String get weatherHistoryClear => 'Verlauf löschen';

  @override
  String get weatherHistoryClearHint =>
      'Löscht das aufgezeichnete Wetter aller Orte';

  @override
  String get weatherHistoryCleared => 'Verlauf gelöscht';

  @override
  String get weatherLocationDenied => 'Standortberechtigung verweigert';

  @override
  String get weatherLocationOff => 'Standortdienste sind ausgeschaltet';

  @override
  String get weatherLocationFailed => 'Standort konnte nicht ermittelt werden';

  @override
  String get weatherLocationUnsupported =>
      'Standort ist auf diesem Gerät nicht verfügbar';

  @override
  String get weatherDayDetails => 'Stündlich';

  @override
  String get weatherRadarTitle => 'Regenradar';

  @override
  String get weatherRadarOpen => 'Regenradar öffnen';

  @override
  String get weatherRadarForecast => 'Vorhersage';

  @override
  String get weatherRadarObserved => 'Radar';

  @override
  String get weatherRadarNowLabel => 'Jetzt';

  @override
  String weatherRadarInMinutes(int minutes) {
    return 'in $minutes Min.';
  }

  @override
  String weatherRadarMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String weatherRadarRainIn(int minutes) {
    return 'Regen in etwa $minutes Min.';
  }

  @override
  String get weatherRadarRainNow => 'Es regnet gerade';

  @override
  String weatherRadarRainStops(int minutes) {
    return 'Regen lässt in etwa $minutes Min. nach';
  }

  @override
  String get weatherRadarNoRain => 'Kein Regen in den nächsten 2 Stunden';

  @override
  String get weatherRadarLoadingShort => 'Radar wird geladen…';

  @override
  String get weatherRadarNoRainNow => 'Gerade kein Regen';

  @override
  String get weatherRadarLayers => 'Kartenebenen';

  @override
  String get weatherRadarBaseLight => 'Hell';

  @override
  String get weatherRadarBaseDark => 'Dunkel';

  @override
  String get weatherRadarBaseSatellite => 'Satellit';

  @override
  String get weatherRadarLightning => 'Blitze';

  @override
  String get weatherRadarWarnings => 'Warnungen';

  @override
  String get weatherRadarLegend => 'Legende';

  @override
  String get weatherRadarPlay => 'Abspielen';

  @override
  String get weatherRadarPause => 'Pause';

  @override
  String get weatherRadarStepBack => '5 Minuten zurück';

  @override
  String get weatherRadarStepForward => '5 Minuten vor';

  @override
  String get weatherRadarSpeed => 'Abspielgeschwindigkeit';

  @override
  String weatherRadarLoading(int loaded, int total) {
    return 'Lade Radar $loaded/$total';
  }

  @override
  String get weatherRadarUnavailable =>
      'Regenradar konnte nicht geladen werden';

  @override
  String get weatherRadarCenter => 'Auf Ort zentrieren';

  @override
  String get weatherRadarZoomIn => 'Vergrößern';

  @override
  String get weatherRadarZoomOut => 'Verkleinern';

  @override
  String get weatherRadarAttribution => 'Radar © Deutscher Wetterdienst';

  @override
  String get weatherRadarClose => 'Regenradar ausblenden';

  @override
  String get depotTabSimulation => 'Rente';

  @override
  String get depotSimNavInputs => 'Annahmen';

  @override
  String get depotSimNavResult => 'Ergebnis';

  @override
  String get depotSimNavChart => 'Verlauf';

  @override
  String get depotSimNavStrategies => 'Strategien';

  @override
  String get depotSimNavDividends => 'Dividenden';

  @override
  String get depotSimInputsTitle => 'Annahmen';

  @override
  String get depotSimInputsHint =>
      'Leere Felder nehmen die Werte aus dem Depot. Beträge in heutiger Kaufkraft.';

  @override
  String get depotSimGroupPerson => 'Person';

  @override
  String get depotSimGroupMoney => 'Geld';

  @override
  String get depotSimGroupMarket => 'Markt';

  @override
  String get depotSimGroupTax => 'Steuer und Ziel';

  @override
  String get depotSimAge => 'Alter heute';

  @override
  String get depotSimRetireAge => 'Rente ab';

  @override
  String get depotSimPensionAge => 'Gesetzl. Rente ab';

  @override
  String get depotSimEndAge => 'Planen bis Alter';

  @override
  String get depotSimUnitYears => 'J.';

  @override
  String depotSimUnitPerMonth(String currency) {
    return '$currency/Mon.';
  }

  @override
  String get depotSimExpenses => 'Ausgaben';

  @override
  String get depotSimPension => 'Rente (netto)';

  @override
  String get depotSimSavings => 'Sparrate';

  @override
  String get depotSimStartValue => 'Depotwert';

  @override
  String get depotSimInflation => 'Inflation';

  @override
  String get depotSimDividendYield => 'Dividendenrendite';

  @override
  String get depotSimReturnAdjustment => 'Rendite-Korrektur';

  @override
  String get depotSimManualReturn => 'Rendite p.a.';

  @override
  String get depotSimManualVolatility => 'Schwankung p.a.';

  @override
  String get depotSimTaxRate => 'Steuersatz';

  @override
  String get depotSimPartialExemption => 'Teilfreistellung';

  @override
  String get depotSimTargetSuccess => 'Ziel-Erfolgsquote';

  @override
  String get depotSimSource => 'Renditen aus';

  @override
  String get depotSimSourceWorld => 'MSCI World';

  @override
  String get depotSimSourceSp500 => 'S&P 500';

  @override
  String get depotSimSourceDepot => 'Mein Depot';

  @override
  String get depotSimSourceManual => 'Manuell';

  @override
  String get depotSimSourceIndexHint =>
      'Zufällige Jahre aus der Monatshistorie des Index seit 1985 (Kursindex in US-Dollar); die Dividendenrendite kommt obendrauf.';

  @override
  String get depotSimSourceDepotHint =>
      'Zufällige Jahre aus deinen eigenen zeitgewichteten Monatsrenditen. Aussagekräftig erst mit langer Historie.';

  @override
  String get depotSimSourceManualHint =>
      'Jahresrenditen aus einer Log-Normalverteilung mit eingegebener Rendite und Schwankung.';

  @override
  String depotSimSuccess(int age) {
    return 'Geld reicht (Rente mit $age)';
  }

  @override
  String depotSimEarliestAge(String target) {
    return 'Frühester Rentenbeginn bei $target';
  }

  @override
  String get depotSimAtRetirement => 'Depot bei Rentenbeginn (Median)';

  @override
  String get depotSimLastsUntil => 'Reicht mindestens bis (schlechteste 10 %)';

  @override
  String depotSimAgeValue(int age) {
    return 'Alter $age';
  }

  @override
  String depotSimAgeBeyond(int age) {
    return 'über $age';
  }

  @override
  String depotSimResultHint(int runs, String history) {
    return '$runs simulierte Lebensläufe$history. Werte in heutiger Kaufkraft, nach Steuern. Ein Modell, keine Prognose.';
  }

  @override
  String depotSimHistoryYears(int years) {
    return ', gezogen aus $years Jahren Historie';
  }

  @override
  String depotSimShortHistory(int years) {
    return 'Deine Depot-Historie umfasst nur $years Jahre, zu kurz für Jahrzehnte. Besser einen Index wählen.';
  }

  @override
  String get depotSimIndexFailed =>
      'Die Index-Historie konnte nicht geladen werden. Verbindung prüfen oder Depot bzw. manuelle Renditen wählen.';

  @override
  String get depotSimNoHistory =>
      'Noch zu wenige Monatsrenditen für eine Simulation.';

  @override
  String get depotSimChartTitle => 'Depotwert nach Alter';

  @override
  String get depotSimChartHint =>
      'Gestrichelt: Rentenbeginn und gesetzliche Rente.';

  @override
  String depotSimChartTooltip(int age, String low, String median, String high) {
    return 'Alter $age: $low · $median · $high';
  }

  @override
  String get depotSimLegendOuter => '10–90 %';

  @override
  String get depotSimLegendInner => '25–75 %';

  @override
  String get depotSimLegendMedian => 'Median';

  @override
  String depotSimLegendExpected(String rate) {
    return 'Konstant $rate p.a.';
  }

  @override
  String get depotSimStrategiesTitle => 'Entnahmestrategien';

  @override
  String get depotSimStrategyFixed => 'Fest';

  @override
  String get depotSimStrategyGuardrails => 'Leitplanken';

  @override
  String get depotSimRowSuccess => 'Geld reicht';

  @override
  String get depotSimRowLastsUntil => 'Schlechteste 10 % bis';

  @override
  String depotSimRowMedianEnd(int age) {
    return 'Median mit $age';
  }

  @override
  String get depotSimRowWorstSpending => 'Ausgaben in schlechten Zeiten';

  @override
  String get depotSimStrategyFixedHint =>
      'Fest: jedes Jahr die geplanten Ausgaben, mit der Inflation steigend, egal wie der Markt läuft.';

  @override
  String get depotSimStrategyGuardrailsHint =>
      'Leitplanken: Entnahmen sinken um 10 %, wenn sie 20 % über der Startquote liegen, und steigen wieder, wenn das Depot sich erholt. Das Geld reicht öfter, dafür gibt es magere Jahre.';

  @override
  String get depotSimDividendsTitle => 'Von Dividenden leben';

  @override
  String get depotSimDividendsNow => 'Netto-Dividenden heute pro Monat';

  @override
  String get depotSimDividendsCoverage => 'Anteil an der Ausgabenlücke';

  @override
  String get depotSimDividendsAgeMedian => 'Decken die Lücke ab (Median)';

  @override
  String get depotSimDividendsAgeLate =>
      'Decken die Lücke ab (9 von 10 Läufen)';

  @override
  String get depotSimDividendsHint =>
      'Weiter sparen und reinvestieren, bis die Netto-Dividenden Ausgaben minus Rente zahlen, ohne Anteile zu verkaufen. Nutzt die Dividendenrendite oben.';

  @override
  String get toolNameTrimz => 'Trimz';

  @override
  String get toolDescTrimz => 'KI-Serien von trimz.tv entdecken und ansehen';

  @override
  String get trimzRefresh => 'Aktualisieren';

  @override
  String get trimzSearchHint => 'Serien suchen';

  @override
  String get trimzSearchPrompt => 'Nach Titel oder Ersteller suchen.';

  @override
  String trimzNoResults(String query) {
    return 'Keine Serien zu „$query“ gefunden.';
  }

  @override
  String get trimzAllGenres => 'Alle';

  @override
  String get trimzContinueWatching => 'Weiterschauen';

  @override
  String get trimzMyList => 'Meine Liste';

  @override
  String get trimzLoadFailed =>
      'trimz.tv konnte nicht geladen werden. Prüfe deine Verbindung.';

  @override
  String get trimzEmpty => 'Hier ist noch nichts.';

  @override
  String trimzEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episoden',
      one: '1 Episode',
    );
    return '$_temp0';
  }

  @override
  String trimzViews(String views) {
    return '$views Aufrufe';
  }

  @override
  String trimzEpisode(int number) {
    return 'Episode $number';
  }

  @override
  String trimzEpisodeOf(int number, int count) {
    return 'Episode $number von $count';
  }

  @override
  String trimzEpisodeTitle(String series, int number, int count) {
    return '$series · Episode $number/$count';
  }

  @override
  String trimzRuntimeHours(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String trimzRuntimeMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String trimzBy(String name) {
    return 'von $name';
  }

  @override
  String get trimzPlay => 'Abspielen';

  @override
  String trimzContinueEpisode(int number) {
    return 'Weiter mit Episode $number';
  }

  @override
  String get trimzStartOver => 'Von vorn';

  @override
  String get trimzAddToList => 'Zu meiner Liste';

  @override
  String get trimzOnList => 'Auf meiner Liste';

  @override
  String get trimzWatched => 'Gesehen';

  @override
  String get trimzMarkWatched => 'Als gesehen markieren';

  @override
  String get trimzMarkUnwatched => 'Als ungesehen markieren';

  @override
  String get trimzNoEpisodes => 'Diese Serie hat keine abspielbaren Episoden.';

  @override
  String get trimzOpenOnWeb => 'Auf trimz.tv öffnen';

  @override
  String get trimzOpenFailed => 'Link konnte nicht geöffnet werden';

  @override
  String get trimzRemoveFromContinue => 'Aus „Weiterschauen“ entfernen?';

  @override
  String get trimzSettingsPlayback => 'Wiedergabe';

  @override
  String get trimzAdaptiveStream => 'Adaptives Streaming';

  @override
  String get trimzAdaptiveStreamSubtitle =>
      'Passt die Qualität an deine Verbindung an. Aus spielt die Originaldatei in voller Qualität, etwa 60 MB pro Minute.';

  @override
  String get trimzAutoplayNext => 'Nächste Episode automatisch abspielen';

  @override
  String get trimzAutoplayNextSubtitle =>
      'Episoden laufen nacheinander wie eine lange Sendung';

  @override
  String get trimzPlayerSettings => 'Player-Einstellungen';

  @override
  String get trimzPlayerSettingsSubtitle =>
      'Gesten, Geschwindigkeit, Fortsetzen und mehr';

  @override
  String get trimzSettingsCatalog => 'Katalog';

  @override
  String get trimzTranslatedTitles => 'Übersetzte Titel';

  @override
  String get trimzTranslatedTitlesSubtitle =>
      'Zeilen und Titel in der App-Sprache, sofern trimz.tv sie anbietet';

  @override
  String get trimzSettingsData => 'Gespeicherte Daten';

  @override
  String get trimzClearHistory => 'Verlauf löschen';

  @override
  String get trimzClearHistorySubtitle =>
      'Vergessen, wo du in jeder Serie warst';

  @override
  String get trimzClearHistoryBody =>
      '„Weiterschauen“ wird geleert und jede Serie beginnt wieder bei Episode 1.';

  @override
  String get trimzClearList => 'Meine Liste leeren';

  @override
  String get trimzClearListBody => 'Entfernt alle Serien von deiner Liste.';

  @override
  String get trimzCleared => 'Gelöscht';

  @override
  String get trimzAbout =>
      'Die Serien stammen von trimz.tv, wo Nutzer sie mit KI erstellen.';

  @override
  String get toolNameCaseLog => 'Vorgänge';

  @override
  String get toolDescCaseLog =>
      'Längere Kommunikationen, Fristen und Nachweise chronologisch protokollieren';

  @override
  String get caseLogSearchHint => 'Vorgänge, Kontakte, Notizen suchen...';

  @override
  String get caseLogFilterAll => 'Alle';

  @override
  String get caseLogFilterActive => 'Aktiv';

  @override
  String get caseLogStatusActionNeeded => 'Ich bin dran';

  @override
  String get caseLogStatusWaiting => 'Warte';

  @override
  String get caseLogStatusDeadline => 'Frist läuft';

  @override
  String get caseLogStatusClosed => 'Abgeschlossen';

  @override
  String get caseLogDirOutgoing => 'Gesendet';

  @override
  String get caseLogDirIncoming => 'Empfangen';

  @override
  String get caseLogDirCall => 'Telefonat / Termin';

  @override
  String get caseLogDirNote => 'Notiz';

  @override
  String get caseLogChannelEmail => 'E-Mail';

  @override
  String get caseLogChannelLetter => 'Brief';

  @override
  String get caseLogChannelPhone => 'Telefon';

  @override
  String get caseLogChannelChat => 'Chat';

  @override
  String get caseLogChannelInPerson => 'Persönlich';

  @override
  String get caseLogChannelOther => 'Sonstiges';

  @override
  String get caseLogNewCase => 'Neuer Vorgang';

  @override
  String get caseLogEditCase => 'Vorgang bearbeiten';

  @override
  String get caseLogDeleteCase => 'Vorgang löschen';

  @override
  String caseLogDeleteCaseConfirm(String title) {
    return '„$title“ inkl. aller Einträge und Anhänge löschen?';
  }

  @override
  String get caseLogEmptyTitle => 'Noch keine Vorgänge';

  @override
  String get caseLogEmptySubtitle =>
      'Protokolliere längere Themen wie Vermieter-Mängel, Garantie oder Behörden chronologisch inkl. Nachweis-Export.';

  @override
  String get caseLogSelectHint =>
      'Vorgang auswählen, um Stand und Verlauf zu sehen';

  @override
  String get caseLogFieldTitle => 'Titel';

  @override
  String get caseLogFieldTitleHint => 'z.B. Heizung Schlafzimmer defekt';

  @override
  String get caseLogFieldCounterparty => 'Gegenpartei / Kontakt';

  @override
  String get caseLogFieldCounterpartyHint => 'z.B. Hausverwaltung Müller';

  @override
  String get caseLogFieldReference => 'Aktenzeichen / Ticket-Nr.';

  @override
  String get caseLogFieldReferenceHint => 'z.B. Az. 2026-441';

  @override
  String get caseLogFieldStatus => 'Status';

  @override
  String get caseLogFieldSummary => 'Aktueller Stand / Zusammenfassung';

  @override
  String get caseLogFieldSummaryHint => 'Wo wir gerade stehen...';

  @override
  String get caseLogFieldNextStep => 'Nächster Schritt';

  @override
  String get caseLogFieldNextStepHint =>
      'Was als Nächstes ansteht oder nach Fristablauf passiert...';

  @override
  String get caseLogFieldDeadline => 'Frist';

  @override
  String get caseLogNoDeadline => 'Keine Frist';

  @override
  String caseLogDeadlineOverdue(String date) {
    return 'Überfällig: $date';
  }

  @override
  String caseLogDeadlineDue(String date) {
    return 'Frist: $date';
  }

  @override
  String get caseLogTimelineTitle => 'Chronologisches Protokoll';

  @override
  String get caseLogTimelineEmpty =>
      'Noch keine Einträge. Füge die erste Mail, ein Telefonat oder eine Notiz hinzu.';

  @override
  String get caseLogAddEntry => 'Eintrag hinzufügen';

  @override
  String get caseLogEditEntry => 'Eintrag bearbeiten';

  @override
  String get caseLogDeleteEntry => 'Eintrag löschen';

  @override
  String get caseLogDeleteEntryConfirm =>
      'Diesen Protokolleintrag inkl. Anhängen löschen?';

  @override
  String get caseLogEntryDirection => 'Art';

  @override
  String get caseLogEntryChannel => 'Kanal';

  @override
  String get caseLogEntryDate => 'Datum & Uhrzeit';

  @override
  String get caseLogEntrySubject => 'Kurzfassung / Betreff';

  @override
  String get caseLogEntrySubjectHint =>
      'z.B. Mangelanzeige mit 14-Tage-Frist gesendet';

  @override
  String get caseLogEntryBody => 'Details / Zitat';

  @override
  String get caseLogEntryBodyHint =>
      'Kernaussagen, eingefügter Mailtext oder Gesprächsnotiz...';

  @override
  String get caseLogAttachments => 'Belege / Anhänge';

  @override
  String get caseLogAddFile => 'Datei hinzufügen';

  @override
  String get caseLogTakePhoto => 'Foto aufnehmen';

  @override
  String caseLogAttachmentTooLarge(String limit) {
    return 'Datei überschreitet das Limit von $limit';
  }

  @override
  String get caseLogSortNewest => 'Neueste zuerst';

  @override
  String get caseLogSortOldest => 'Älteste zuerst';

  @override
  String caseLogEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
      zero: 'Keine Einträge',
    );
    return '$_temp0';
  }

  @override
  String get caseLogExportPdf => 'PDF-Nachweis exportieren';

  @override
  String get caseLogExportMarkdown => 'Markdown exportieren';

  @override
  String caseLogExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get caseLogTodoSection => 'Todo-Nachfassen';

  @override
  String get caseLogTodoCreate => 'Nachfass-Todo anlegen';

  @override
  String get caseLogTodoOpen => 'Im Todo öffnen';

  @override
  String get caseLogTodoSyncDeadline => 'Frist ins Todo übernehmen';

  @override
  String get caseLogTodoLinkedDone => 'Nachfass-Todo erledigt';

  @override
  String caseLogTodoLinkedDue(String date) {
    return 'Nachfassen fällig am $date';
  }

  @override
  String get caseLogTodoLinkedOpen => 'Nachfass-Todo offen';

  @override
  String get caseLogTodoCreatedSnack => 'Nachfass-Todo angelegt';

  @override
  String get caseLogTodoSyncedSnack => 'Frist im Todo aktualisiert';

  @override
  String caseLogTodoPrefix(String title) {
    return 'Nachfassen: $title';
  }

  @override
  String caseLogPdfGenerated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get caseLogTitleRequired => 'Bitte einen Titel eingeben';

  @override
  String get caseLogMissing => 'Vorgang nicht gefunden';

  @override
  String get todoCaseSectionTitle => 'Vorgang';

  @override
  String get todoCaseConvert => 'In Vorgang umwandeln';

  @override
  String get todoCaseConvertSubtitle =>
      'Kommunikation, Stand und Nachweise chronologisch protokollieren';

  @override
  String get todoCaseOpen => 'Vorgang öffnen';

  @override
  String get todoCaseUnlink => 'Verknüpfung lösen';

  @override
  String get todoCaseConvertedSnack => 'Vorgang angelegt und verknüpft';

  @override
  String get todoCaseBadge => 'Vorgang';

  @override
  String get caseLogContacts => 'Kontakte / Beteiligte';

  @override
  String get caseLogAddContactHint =>
      'Kontakt hinzufügen (z.B. Vermieter, CC: Mieterverein)...';

  @override
  String get caseLogAddContact => 'Hinzufügen';

  @override
  String get caseLogEntryParticipants => 'Empfänger / Beteiligte (An, CC, Von)';

  @override
  String get caseLogEntryParticipantsHint => 'Empfänger oder CC hinzufügen...';

  @override
  String get caseLogLogNextStep => 'Als Eintrag übernehmen';

  @override
  String get caseLogTodoAdd => 'Todo anlegen';

  @override
  String get caseLogTodoEmpty => 'Noch keine Nachfass-Todos verknüpft';

  @override
  String get caseLogMarkdownPreview => 'Vorschau';

  @override
  String get caseLogMarkdownEdit => 'Bearbeiten';

  @override
  String get caseLogToolbarQuote => 'Zitat';

  @override
  String get caseLogImportTitle => 'Aus Markdown importieren';

  @override
  String get caseLogImportMenu => 'Markdown importieren';

  @override
  String get caseLogImportLoadFile => '.md-Datei laden';

  @override
  String get caseLogImportPaste => 'Zwischenablage einfügen';

  @override
  String get caseLogImportButton => 'Vorgang importieren';

  @override
  String get caseLogImportInputLabel => 'Markdown-Inhalt';

  @override
  String get caseLogImportInputHint =>
      'Markdown mit YAML-Frontmatter hier einfügen oder .md-Datei laden...';

  @override
  String get caseLogImportPreviewTitle => 'Import-Vorschau';

  @override
  String get caseLogImportEmptyError =>
      'Bitte zuerst Markdown einfügen oder eine Datei laden.';

  @override
  String get caseLogImportNoTitleError =>
      'Titel fehlt (`title:` im YAML-Frontmatter oder `# Titel`-Überschrift angeben).';

  @override
  String caseLogImportSuccessSnack(String title, int count) {
    return '„$title“ importiert ($count Einträge)';
  }

  @override
  String get caseLogImportGuideTitle => 'Format-Erklärung & KI-Prompt';

  @override
  String get caseLogImportGuideSubtitle =>
      'So bereitest du deinen Verlauf auf, damit alle Felder & Einträge sauber importiert werden';

  @override
  String get caseLogImportCopyPrompt => 'KI-Prompt kopieren';

  @override
  String get caseLogImportPromptCopied => 'KI-Prompt in Zwischenablage kopiert';

  @override
  String get caseLogImportAiPromptTitle => 'Fertiger Prompt für die KI';

  @override
  String get caseLogImportFormatSummary =>
      'Starte die Datei mit YAML-Frontmatter (`---`) für title, status, contacts, reference, deadline, next_step und tags. Den aktuellen Stand unter `## Stand` und jeden chronologischen Eintrag unter `## Verlauf` als `### YYYY-MM-DD HH:MM | typ | kanal | betreff` (optional direkt darunter `Participants: ...`, dann Markdown-Text).';

  @override
  String get caseLogFieldTags => 'Schlagworte';

  @override
  String get caseLogAddTagHint =>
      'Schlagwort hinzufügen (z. B. Wohnung, Garantie)...';

  @override
  String caseLogDeleteAttachmentConfirm(String name) {
    return 'Anhang „$name“ löschen?';
  }

  @override
  String get caseLogNoMatches => 'Keine passenden Vorgänge';

  @override
  String caseLogFileReadError(String error) {
    return 'Datei konnte nicht gelesen werden: $error';
  }

  @override
  String get caseLogAiContextCopy => 'KI-Auszug kopieren';

  @override
  String get caseLogAiContextCopied =>
      'Vorgangs-Auszug & KI-Prompt in Zwischenablage kopiert';

  @override
  String get caseLogAiContextSaveFile => 'KI-Auszug speichern (.md)';

  @override
  String get caseLogAppendMenu => 'Aus Markdown ergänzen';

  @override
  String get caseLogAppendTitle => 'Vorgang aus Markdown ergänzen';

  @override
  String get caseLogAppendButton => 'Änderungen übernehmen';

  @override
  String get caseLogAppendNothingError =>
      'Keine neuen Einträge oder geänderten Felder erkannt.';

  @override
  String caseLogAppendSuccessSnack(String title, int count) {
    return '„$title“ aktualisiert (+$count neue Einträge)';
  }

  @override
  String caseLogAppendDuplicatesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bereits vorhandene Einträge übersprungen',
      one: '1 bereits vorhandener Eintrag übersprungen',
    );
    return '$_temp0';
  }

  @override
  String caseLogAppendNewEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Einträge',
      one: '1 neuer Eintrag',
      zero: 'Keine neuen Einträge',
    );
    return '$_temp0';
  }

  @override
  String get caseLogAppendUpdateSummary =>
      'Stand / Zusammenfassung aktualisieren';

  @override
  String get caseLogAppendUpdateMeta =>
      'Metadaten aktualisieren (Status, Frist, Nächster Schritt, Kontakte/Tags)';

  @override
  String get caseLogAppendGuideSubtitle =>
      'Neue Verlaufseinträge oder Stand-Updates aus dem KI-Chat an diesen Vorgang anhängen';

  @override
  String get caseLogAppendFormatSummary =>
      'Füge neue `### YYYY-MM-DD HH:MM | typ | kanal | betreff`-Einträge ein (mit oder ohne `## Verlauf`). Optional YAML-Frontmatter (`status`, `deadline`, `next_step`, `contacts`, `tags`) oder `## Stand` zum Aktualisieren. Bereits vorhandene Einträge werden automatisch übersprungen.';

  @override
  String get caseLogPdfAttachmentIndex => 'Anlagenverzeichnis';

  @override
  String get caseLogPdfAttachmentCaseLevel => 'Allgemeiner Vorgangs-Anhang';

  @override
  String get markdownPasteAsMarkdown => 'Markdown einfügen';

  @override
  String get markdownPasteEmpty => 'Zwischenablage ist leer';

  @override
  String get markdownRawSyntax => 'Markdown-Syntax';

  @override
  String get unsavedChangesTitle => 'Ungespeicherte Änderungen';

  @override
  String get unsavedChangesMessage =>
      'Du hast ungespeicherte Änderungen. Vor dem Verlassen speichern?';

  @override
  String get unsavedChangesDiscard => 'Verwerfen';

  @override
  String get unsavedChangesKeepEditing => 'Weiter bearbeiten';

  @override
  String get toolNameFileHub => 'File Hub';

  @override
  String get toolDescFileHub =>
      'Jede Datei öffnen: reicht sie an das passende Tool weiter oder zeigt sie selbst an';

  @override
  String get fileHubTypeLabel => 'Beliebige Datei';

  @override
  String get fileHubDropTitle => 'Dateien öffnen';

  @override
  String get fileHubDropSubtitle =>
      'Dateien hier ablegen, auswählen oder teilen – Mails, Archive, Kalender, Kontakte, Zertifikate und mehr';

  @override
  String get fileHubClearAll => 'Alle entfernen';

  @override
  String get fileHubSettings => 'File-Hub-Einstellungen';

  @override
  String get fileHubOpenWith => 'Öffnen mit';

  @override
  String get fileHubBuiltInViewer => 'Eingebaute Ansicht';

  @override
  String fileHubSetDefault(String mime) {
    return '$mime immer hiermit öffnen';
  }

  @override
  String get fileHubClearDefault => 'Standard entfernen';

  @override
  String get fileHubShare => 'Teilen';

  @override
  String get fileHubOpenExternally => 'Andere App';

  @override
  String get fileHubSaveCopy => 'Kopie speichern';

  @override
  String get fileHubRemove => 'Entfernen';

  @override
  String get fileHubCopy => 'Kopieren';

  @override
  String fileHubCopyFailed(String name) {
    return '„$name“ konnte nicht gelesen werden';
  }

  @override
  String get fileHubSize => 'Größe';

  @override
  String get fileHubDeclaredType => 'Typ';

  @override
  String get fileHubDetectedType => 'Am Inhalt erkannt';

  @override
  String get fileHubFrom => 'Entnommen aus';

  @override
  String get fileHubSource => 'Quelle';

  @override
  String get fileHubSourceStream => 'Gestreamt, nicht kopiert';

  @override
  String get fileHubSourceLocal => 'Lokale Datei';

  @override
  String fileHubMimeMismatch(String mime) {
    return 'Name und Inhalt passen nicht zusammen: sieht aus wie $mime';
  }

  @override
  String get fileHubComputeHash => 'SHA-256 berechnen';

  @override
  String fileHubParseFailed(String error) {
    return 'Datei konnte nicht gelesen werden: $error';
  }

  @override
  String fileHubTooLarge(String size) {
    return 'Zu groß für die eingebaute Ansicht ($size). Mit einem anderen Tool öffnen.';
  }

  @override
  String get fileHubViewerEmail => 'E-Mail';

  @override
  String get fileHubViewerArchive => 'Archiv';

  @override
  String get fileHubViewerCalendar => 'Kalender';

  @override
  String get fileHubViewerContacts => 'Kontakte';

  @override
  String get fileHubViewerCertificate => 'Zertifikat';

  @override
  String get fileHubViewerTrack => 'GPS-Strecke';

  @override
  String get fileHubViewerTable => 'Tabelle';

  @override
  String get fileHubViewerJson => 'JSON-Baum';

  @override
  String get fileHubNoSubject => '(kein Betreff)';

  @override
  String get fileHubMailFrom => 'Von';

  @override
  String get fileHubMailTo => 'An';

  @override
  String get fileHubMailCc => 'Cc';

  @override
  String get fileHubMailReplyTo => 'Antwort an';

  @override
  String get fileHubMailDate => 'Datum';

  @override
  String get fileHubMailHtml => 'Formatiert';

  @override
  String get fileHubMailText => 'Nur Text';

  @override
  String get fileHubMailNoBody => 'Diese Nachricht enthält keinen Text';

  @override
  String get fileHubMailHeaders => 'Alle Kopfzeilen';

  @override
  String fileHubAttachments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anhänge',
      one: '1 Anhang',
    );
    return '$_temp0';
  }

  @override
  String get fileHubRemoteImagesBlocked => 'Externe Bilder sind blockiert';

  @override
  String get fileHubLoadImages => 'Laden';

  @override
  String fileHubArchiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0';
  }

  @override
  String get fileHubArchivePassword => 'Dieses Archiv braucht ein Passwort';

  @override
  String get fileHubDecompressed => 'Entpackte Datei';

  @override
  String fileHubExtractFailed(String name) {
    return '„$name“ konnte nicht entpackt werden';
  }

  @override
  String get fileHubFilter => 'Filtern';

  @override
  String get fileHubCalendarEmpty => 'Keine Termine in diesem Kalender';

  @override
  String get fileHubCalendarInvitation => 'Einladung';

  @override
  String get fileHubCalendarCancellation => 'Absage';

  @override
  String fileHubCalendarEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get fileHubCalendarWhen => 'Wann';

  @override
  String get fileHubCalendarWhere => 'Wo';

  @override
  String get fileHubCalendarOrganizer => 'Organisator';

  @override
  String fileHubCalendarAttendees(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teilnehmer',
      one: '1 Teilnehmer',
    );
    return '$_temp0';
  }

  @override
  String get fileHubCalendarRepeats => 'Wiederholung';

  @override
  String get fileHubCalendarStatus => 'Status';

  @override
  String get fileHubCalendarDescription => 'Beschreibung';

  @override
  String get fileHubContactsEmpty => 'Keine Kontakte in dieser Datei';

  @override
  String get fileHubContactsUnnamed => 'Ohne Namen';

  @override
  String get fileHubContactsPhone => 'Telefon';

  @override
  String get fileHubContactsEmail => 'E-Mail';

  @override
  String get fileHubContactsAddress => 'Adresse';

  @override
  String get fileHubContactsBirthday => 'Geburtstag';

  @override
  String get fileHubContactsNote => 'Notiz';

  @override
  String get fileHubCertValid => 'Gültig';

  @override
  String get fileHubCertExpired => 'Abgelaufen';

  @override
  String get fileHubCertNotYetValid => 'Noch nicht gültig';

  @override
  String get fileHubCertSelfSigned => 'Selbstsigniert';

  @override
  String get fileHubCertSubject => 'Inhaber';

  @override
  String get fileHubCertIssuer => 'Aussteller';

  @override
  String get fileHubCertValidity => 'Gültig';

  @override
  String get fileHubCertAltNames => 'Alternative Namen';

  @override
  String get fileHubCertKey => 'Öffentlicher Schlüssel';

  @override
  String get fileHubCertSignature => 'Signatur';

  @override
  String get fileHubCertSerial => 'Seriennummer';

  @override
  String fileHubCertBlockHidden(String size) {
    return '$size, wird nicht angezeigt';
  }

  @override
  String get fileHubTrackEmpty =>
      'Keine Strecke und kein Wegpunkt in dieser Datei';

  @override
  String get fileHubTrackDistance => 'Distanz';

  @override
  String get fileHubTrackDuration => 'Dauer';

  @override
  String get fileHubTrackSpeed => 'Ø Tempo';

  @override
  String get fileHubTrackElevation => 'Auf- / Abstieg';

  @override
  String get fileHubTrackPoints => 'Punkte';

  @override
  String get fileHubTableEmpty => 'Diese Tabelle ist leer';

  @override
  String get fileHubTableHeaderRow => 'Erste Zeile ist Kopfzeile';

  @override
  String fileHubTableSummary(int rows, int columns, String delimiter) {
    return '$rows Zeilen · $columns Spalten · Trenner $delimiter';
  }

  @override
  String get fileHubJsonExpandAll => 'Alles aufklappen';

  @override
  String get fileHubJsonCollapseAll => 'Alles zuklappen';

  @override
  String get fileHubSettingsOpening => 'Öffnen';

  @override
  String get fileHubSettingsAutoOpen => 'Mit dem Standard sofort öffnen';

  @override
  String get fileHubSettingsAutoOpenHint =>
      'Eine einzelne Datei mit markiertem Standard überspringt die Hub-Seite';

  @override
  String get fileHubSettingsRemoteImages => 'Externe Bilder in E-Mails laden';

  @override
  String get fileHubSettingsRemoteImagesHint =>
      'Aus verhindert, dass Absender sehen, wann du eine Mail öffnest';

  @override
  String get fileHubSettingsDefaults => 'Standards nach Typ';

  @override
  String get fileHubSettingsDefaultsHint =>
      'Mit dem Stern neben einer Option festlegen';

  @override
  String get fileHubSettingsNoDefaults => 'Noch keine Standards';

  @override
  String get wifiHeatmapScan => 'Scannen';

  @override
  String get wifiHeatmapToggleHeatmap => 'Heatmap umschalten';

  @override
  String get wifiHeatmapClearSamples => 'Messwerte löschen';

  @override
  String get wifiHeatmapAndroidOnly =>
      'WLAN-Scan wird nur unter Android unterstützt.';

  @override
  String get wifiHeatmapSelectNetwork => 'Netzwerk auswählen';

  @override
  String get wifiHeatmapTapCellToSample =>
      'Tippen Sie auf eine Zelle, um einen Messwert zu erfassen';

  @override
  String wifiHeatmapSamples(int count) {
    return 'Messwerte: $count';
  }

  @override
  String get wifiHeatmapSignalPoor => 'Schlecht';

  @override
  String get wifiHeatmapSignalFair => 'Mittel';

  @override
  String get wifiHeatmapSignalGood => 'Gut';

  @override
  String get compassSimulation => 'SIMULATION';

  @override
  String get compassSimulatedDemo => 'SIMULIERT (DEMO)';

  @override
  String get compassActivateSensors => 'Sensoren aktivieren';

  @override
  String get compassActivateSimulation => 'Simulation aktivieren';

  @override
  String get compassSwipeHint =>
      'Horizontal auf der Wähscheibe wischen, um zu drehen';
}
