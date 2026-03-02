import 'package:url_launcher/url_launcher.dart';

class NavigationUtils {
  static Future<void> openInGoogleMaps({
    required double latitude,
    required double longitude,
    String? label,
  }) async {
    final query = label != null ? Uri.encodeComponent(label) : '$latitude,$longitude';
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude&query_place_id=$query',
    );
    final fallback = Uri.parse(
      'https://maps.google.com/?q=$latitude,$longitude',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(fallback, mode: LaunchMode.externalApplication);
    }
  }
}
