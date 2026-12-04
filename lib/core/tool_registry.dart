import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/calculator/config.dart';
import 'package:tool_lab/tools/bubble_level/config.dart';
import 'package:tool_lab/tools/emf_detector/config.dart';
import 'package:tool_lab/tools/device_info/config.dart';
import 'package:tool_lab/tools/nfc_tag_lab/config.dart';
import 'package:tool_lab/tools/pdf_viewer/config.dart';
import 'package:tool_lab/tools/notes/config.dart';
import 'package:tool_lab/tools/grocery_list/config.dart';
import 'package:tool_lab/tools/todo/config.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/weather/config.dart';
import 'package:tool_lab/tools/markdown_viewer/config.dart';
import 'package:tool_lab/tools/image_viewer/config.dart';
import 'package:tool_lab/tools/fast_drop/config.dart';
import 'package:tool_lab/tools/images_to_pdf/config.dart';
import 'package:tool_lab/tools/chiptune/config.dart';
import 'package:tool_lab/tools/focus_noise/config.dart';
import 'package:tool_lab/tools/signatures/config.dart';
import 'package:tool_lab/tools/qr_code/config.dart';
import 'package:tool_lab/tools/document_scanner/config.dart';
import 'package:tool_lab/tools/gps_location_store/config.dart';
import 'package:tool_lab/tools/chat_ai/config.dart';
import 'package:tool_lab/tools/hex_editor/config.dart';
import 'package:tool_lab/tools/file_converter/config.dart';
import 'package:tool_lab/tools/sketch_board/config.dart';
import 'package:tool_lab/tools/unit_converter/config.dart';
import 'package:tool_lab/tools/code_highlight/config.dart';
import 'package:tool_lab/tools/bluetooth_scanner/config.dart';
import 'package:tool_lab/tools/renpho_ble_probe/config.dart';
import 'package:tool_lab/tools/string_transformer/config.dart';
import 'package:tool_lab/tools/treadmill_control/config.dart';
import 'package:tool_lab/tools/sound_finder/config.dart';
import 'package:tool_lab/tools/compass/config.dart';
import 'package:tool_lab/tools/file_manager/config.dart';
import 'package:tool_lab/tools/file_hub/config.dart';
import 'package:tool_lab/tools/health_dashboard/config.dart';
import 'package:tool_lab/tools/sqlite_viewer/config.dart';
import 'package:tool_lab/tools/text_editor/config.dart';
import 'package:tool_lab/tools/ricochet/config.dart';
import 'package:tool_lab/tools/twenty48/config.dart';
import 'package:tool_lab/tools/chaindrop/config.dart';
import 'package:tool_lab/tools/luma_well/config.dart';
import 'package:tool_lab/tools/drift_bloom/config.dart';
import 'package:tool_lab/tools/voice_distorter/config.dart';
import 'package:tool_lab/tools/depot/config.dart';
import 'package:tool_lab/tools/paperless/config.dart';
import 'package:tool_lab/tools/totp_auth/config.dart';
import 'package:tool_lab/tools/wifi_heatmap/config.dart';
import 'package:tool_lab/tools/sudoku/config.dart';
import 'package:tool_lab/tools/news/config.dart';
import 'package:tool_lab/tools/trimz/config.dart';
import 'package:tool_lab/tools/x_feed/config.dart';
import 'package:tool_lab/tools/translator/config.dart';
import 'package:tool_lab/tools/video_player/config.dart';

class ToolRegistry {
  static final Map<String, ToolSection> sections = {
    'sensors': ToolSection(
      id: 'sensors',
      title: 'Devices',
      icon: Icons.sensors,
      description: 'Tools using device sensors and system information',
      titleL10n: (AppLocalizations l10n) => l10n.sectionTitleDevices,
    ),
    'utilities': ToolSection(
      id: 'utilities',
      title: 'Utilities',
      icon: Icons.build_outlined,
      titleL10n: (AppLocalizations l10n) => l10n.sectionTitleUtilities,
    ),
    'games': ToolSection(
      id: 'games',
      title: 'Games',
      icon: Icons.sports_esports_outlined,
      titleL10n: (AppLocalizations l10n) => l10n.sectionTitleGames,
    ),
  };

  static final List<ToolModel> all = [
    CalculatorTool.config,
    BubbleLevelTool.config,
    CompassTool.config,
    EmfDetectorTool.config,
    SoundFinderTool.config,
    DeviceInfoTool.config,
    NfcTagLabTool.config,
    PdfViewerTool.config,
    NotesTool.config,
    GroceryListTool.config,
    TodoTool.config,
    CaseLogTool.config,
    WeatherTool.config,
    MarkdownViewerTool.config,
    ImageViewerTool.config,
    VideoPlayerTool.config,
    FastDropTool.config,
    ImagesToPdfTool.config,
    ChiptuneTool.config,
    FocusNoiseTool.config,
    SignaturesTool.config,
    QrCodeTool.config,
    DocumentScannerTool.config,
    GpsLocationStoreTool.config,
    ChatAiTool.config,
    HexEditorTool.config,
    SqliteViewerTool.config,
    FileConverterTool.config,
    SketchBoardTool.config,
    UnitConverterTool.config,
    CodeHighlightTool.config,
    BluetoothScannerTool.config,
    RenphoBleProbeTool.config,
    StringTransformerTool.config,
    TreadmillControlTool.config,
    HealthDashboardTool.config,
    FileManagerTool.config,
    FileHubTool.config,
    TextEditorTool.config,
    RicochetTool.config,
    Twenty48Tool.config,
    ChainDropTool.config,
    LumaWellTool.config,
    DriftBloomTool.config,
    VoiceDistorterTool.config,
    DepotTool.config,
    PaperlessTool.config,
    WifiHeatmapTool.config,
    TotpAuthTool.config,
    SudokuTool.config,
    NewsTool.config,
    XFeedTool.config,
    TranslatorTool.config,
    TrimzTool.config,
  ];
}
