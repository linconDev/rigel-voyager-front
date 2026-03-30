import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_app/l10n/app_localizations.dart';
import '../widgets/star_field.dart';
import '../widgets/app_navigation_drawer.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLargeScreen = MediaQuery.of(context).size.width >= 600;

    Widget content = Center(
      child: Text(
        'Lincon Venicios',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.profile)),
      drawer: const AppNavigationDrawer(),
      body: Stack(
        children: [
          if (isDark) const Positioned.fill(child: StarField()),
          if (isLargeScreen) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(child: content),
                ],
              ),
            ),
          ] else ...[
            LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: content,
                  ),
                );
              },
            ),
          ]
        ],
      ),
    );
  }
}
