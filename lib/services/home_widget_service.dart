import 'dart:convert';
import 'dart:typed_data';
import 'package:home_widget/home_widget.dart';

class HomeWidgetService {
  Future<void> updateApodWidget(Map<String, dynamic> apod, Uint8List bytes) async {
    await HomeWidget.saveWidgetData('title', apod['title']);
    await HomeWidget.saveWidgetData('date', apod['date']);
    await HomeWidget.saveWidgetData('imageBytes', base64Encode(bytes));
    await HomeWidget.updateWidget(name: 'ApodWidgetProvider');
  }
}
