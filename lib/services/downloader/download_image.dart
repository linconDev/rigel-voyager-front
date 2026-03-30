export 'download_image_stub.dart'
  if (dart.library.html) 'download_image_web.dart'
  if (dart.library.io) 'download_image_mobile.dart';
