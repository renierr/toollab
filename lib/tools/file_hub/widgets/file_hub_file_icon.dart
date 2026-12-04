import 'package:material_ui/material_ui.dart';

class FileHubFileIcon extends StatelessWidget {
  final String mime;
  final double size;

  const FileHubFileIcon({super.key, required this.mime, this.size = 24});

  static IconData iconFor(String mime) {
    if (mime.startsWith('image/')) return Icons.image_outlined;
    if (mime.startsWith('video/')) return Icons.movie_outlined;
    if (mime.startsWith('audio/')) return Icons.audiotrack_outlined;
    if (mime == 'application/pdf') return Icons.picture_as_pdf_outlined;
    if (mime == 'message/rfc822') return Icons.mail_outline;
    if (mime == 'text/calendar') return Icons.event_outlined;
    if (mime.contains('vcard')) return Icons.contacts_outlined;
    if (mime.contains('zip') ||
        mime.contains('tar') ||
        mime.contains('gzip') ||
        mime.contains('compressed')) {
      return Icons.folder_zip_outlined;
    }
    if (mime.contains('x509') ||
        mime.contains('pem') ||
        mime.contains('pkix')) {
      return Icons.verified_user_outlined;
    }
    if (mime.startsWith('text/') || mime.contains('json')) {
      return Icons.description_outlined;
    }
    return Icons.insert_drive_file_outlined;
  }

  @override
  Widget build(BuildContext context) => Icon(iconFor(mime), size: size);
}
