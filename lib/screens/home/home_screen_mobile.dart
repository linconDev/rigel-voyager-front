// import 'dart:typed_data';
// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_front/l10n/app_localizations.dart';
import 'package:rigel_voyager_front/services/downloader/download_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter_tts/flutter_tts.dart';
import '../../providers.dart';
import '../../widgets/star_field.dart';
import '../../widgets/app_navigation_drawer.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  DateTime? _currentDate;
  final FlutterTts _flutterTts = FlutterTts();
  // final HomeWidgetService _widgetService = HomeWidgetService();

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _currentDate ?? DateTime.now(),
      firstDate: DateTime(1995, 6, 16), // Data de início do APOD
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _currentDate) {
      setState(() {
        _currentDate = picked;
      });
    }
  }

  Future<void> _downloadImage(
      Map<String, dynamic> apod, Uint8List imageBytes) async {
    try {
      final imageName = 'apod_${apod['date']}.jpg';
      await downloadImage(imageBytes, imageName);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.imageSaved)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.errorOccurred)),
      );
    }
  }

  Future<void> _shareApod(
      Map<String, dynamic> apod, Uint8List imageBytes) async {
    try {
      final text =
          '${apod["title"]}\n\n${apod["explanation"]}\n\nhttps://rigel.webtechcompany.com.br/';

      if (kIsWeb) {
        await Share.share(text);
      } else {
        final tempDir = await getTemporaryDirectory();
        final file = File(p.join(tempDir.path, 'apod_share.jpg'));
        await file.writeAsBytes(imageBytes, flush: true);
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.errorOccurred)),
      );
    }
  }

  Future<void> _speakApod(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  // Future<void> _updateWidget(Map<String, dynamic> apod, Uint8List bytes) async {
  //   await _widgetService.updateApodWidget(apod, bytes);
  // }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLargeScreen = MediaQuery.of(context).size.width >= 700;
    final apodAsyncValue = ref.watch(apodProvider(_currentDate));

    return Scaffold(
      drawer: const AppNavigationDrawer(),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.imageOfTheDay),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.translate),
            tooltip: AppLocalizations.of(context)!.language,
            onSelected: (String lang) {
              ref.read(settingsServiceProvider).setLanguage(lang);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'pt',
                child: Text('Português 🇧🇷'),
              ),
              const PopupMenuItem<String>(
                value: 'en',
                child: Text('English 🇺🇸'),
              ),
              const PopupMenuItem<String>(
                value: 'es',
                child: Text('Español 🇪🇸'),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: _selectDate,
            tooltip: AppLocalizations.of(context)!.selectDate,
          ),
          apodAsyncValue.when(
            data: (apod) {
              final imageAsyncValue = ref.watch(apodImageProvider(apod['url']));
              return imageAsyncValue.when(
                data: (imageBytes) => Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.download),
                      onPressed: () => _downloadImage(apod, imageBytes),
                      tooltip: AppLocalizations.of(context)!.downloadImage,
                    ),
                    IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () => _shareApod(apod, imageBytes),
                      tooltip: AppLocalizations.of(context)!.share,
                    ),
                    IconButton(
                      icon: const Icon(Icons.volume_up),
                      onPressed: () => _speakApod(apod['explanation']),
                      tooltip: 'TTS',
                    ),
                    // IconButton(
                    //   icon: const Icon(Icons.widgets),
                    //   onPressed: () => _updateWidget(apod, imageBytes),
                    //   tooltip: 'Widget',
                    // ),
                  ],
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: SizedBox.shrink(),
                ),
                error: (_, __) => const Icon(Icons.error_outline),
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
      body: Stack(
        children: [
          if (isDark) const Positioned.fill(child: StarField()),
          apodAsyncValue.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text(err.toString())),
            data: (apod) {
              if (isLargeScreen) {
                return _buildLargeScreenLayout(apod);
              } else {
                return _buildSmallScreenLayout(apod);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLargeScreenLayout(Map<String, dynamic> apod) {
    final imageAsyncValue = ref.watch(apodImageProvider(apod['url']));
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Card(
          elevation: 12,
          clipBehavior: Clip.antiAlias,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: imageAsyncValue.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, s) => Center(
                      child: Text(
                          AppLocalizations.of(context)!.errorLoadingImage)),
                  data: (bytes) => Image.memory(
                    bytes,
                    fit: BoxFit.cover,
                    semanticLabel: apod['title'],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        apod["title"] ?? '',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            apod["explanation"] ?? '',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallScreenLayout(Map<String, dynamic> apod) {
    final imageAsyncValue = ref.watch(apodImageProvider(apod['url']));
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          imageAsyncValue.when(
            loading: () => const SizedBox(
              height: 250,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, s) => Center(
                child: Text(AppLocalizations.of(context)!.errorLoadingImage)),
            data: (bytes) => ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                bytes,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            apod["title"] ?? '',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(apod["explanation"] ?? '',
              style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
