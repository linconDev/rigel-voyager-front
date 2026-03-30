import 'dart:typed_data';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';

Future<void> downloadImage(Uint8List bytes, String fileName) async {
  final status = await Permission.storage.request();
  if (!status.isGranted) {
    throw Exception('Permission denied');
  }
  await ImageGallerySaver.saveImage(bytes, quality: 100, name: fileName);
}