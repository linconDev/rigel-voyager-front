// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use, unused_local_variable

import 'dart:html' as html;
import 'dart:typed_data';

Future<void> downloadImage(Uint8List bytes, String fileName) async {
  final blob = html.Blob([bytes], 'image/jpeg');
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..setAttribute("download", fileName)
    ..click();
  html.Url.revokeObjectUrl(url);
}