import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rigel_voyager_app/l10n/app_localizations.dart';
import 'package:rigel_voyager_app/screens/distance_map_widget.dart';
import 'package:rigel_voyager_app/widgets/app_navigation_drawer.dart';
import '../providers.dart';

class AsteroidDistanceMapScreen extends ConsumerWidget {
  const AsteroidDistanceMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncList = ref.watch(asteroidListProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.distanceMap),
      ),
      drawer: const AppNavigationDrawer(),
      body: asyncList.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
        data: (list) {
          final distances = list.map((a) => a.missDistanceKm).toList();
          final names = list.map((a) => a.name).toList();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: DistanceMapWidget(
                    astroDistancesKm: distances,
                    astroNames: names,
                  ),
                ),
                const SizedBox(height: 16),
                DataTable(
                  columns: const [
                    DataColumn(label: Text('Nome')),
                    DataColumn(label: Text('Distância (km)')),
                  ],
                  rows: list.map((asteroid) {
                    return DataRow(
                      cells: [
                        DataCell(Text(asteroid.name)),
                        DataCell(Text(asteroid.missDistanceKm.toStringAsFixed(0))),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}