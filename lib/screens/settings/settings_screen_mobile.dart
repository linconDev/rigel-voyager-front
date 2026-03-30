import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_front/l10n/app_localizations.dart';
import '../../widgets/star_field.dart';
import '../../widgets/app_navigation_drawer.dart';
import '../../providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late String _language;
  late double _textScaleFactor;
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    // Inicializa com o valor do provider
    final settings = ref.read(settingsServiceProvider);
    _language = settings.language;
    _textScaleFactor = settings.textScaleFactor;
    _themeMode = settings.themeMode;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLargeScreen = MediaQuery.of(context).size.width >= 600;
    final settings = ref.watch(settingsServiceProvider);

    Future<void> saveSettings() async {
      final result = await settings.updateSettings(_language);
      await settings.setTextScaleFactor(_textScaleFactor);
      await settings.setThemeMode(_themeMode);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result)),
        );
      }
    }

    Widget buildContent({required CrossAxisAlignment crossAxisAlignment}) {
      return Column(
        crossAxisAlignment: crossAxisAlignment,
        children: [
          const SizedBox(height: 20),
          // Language Dropdown
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.language,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              DropdownButton<String>(
                value: _language,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _language = value);
                  }
                },
                items: const [
                  DropdownMenuItem(
                    value: 'pt',
                    child: Text('Português 🇧🇷'),
                  ),
                  DropdownMenuItem(
                    value: 'en',
                    child: Text('English 🇺🇸'),
                  ),
                  DropdownMenuItem(
                    value: 'es',
                    child: Text('Español 🇪🇸'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.textSize,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Slider(
                value: _textScaleFactor,
                min: 0.8,
                max: 1.6,
                divisions: 8,
                label: _textScaleFactor.toStringAsFixed(1),
                onChanged: (v) => setState(() => _textScaleFactor = v),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.theme,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              DropdownButton<ThemeMode>(
                value: _themeMode,
                onChanged: (mode) {
                  if (mode != null) {
                    setState(() => _themeMode = mode);
                  }
                },
                items: const [
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text('System'),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light'),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.dark,
                    child: Text('Dark'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: saveSettings,
            child: Text(AppLocalizations.of(context)!.saveSettings,
                style: const TextStyle(fontSize: 16, color: Colors.white)),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.settings)),
      drawer: const AppNavigationDrawer(),
      body: Stack(
        children: [
          if (isDark) const Positioned.fill(child: StarField()),
          if (isLargeScreen)
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child:
                    buildContent(crossAxisAlignment: CrossAxisAlignment.start),
              ),
            )
          else
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child:
                  buildContent(crossAxisAlignment: CrossAxisAlignment.stretch),
            ),
        ],
      ),
    );
  }
}
