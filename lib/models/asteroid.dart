class Asteroid {
  final String name;
  final double missDistanceKm;

  Asteroid({required this.name, required this.missDistanceKm});

  factory Asteroid.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    final cadList = (json['close_approach_data'] as List)
        .map((e) => e as Map<String, dynamic>)
        .map((e) {
          final date = DateTime.parse(e['close_approach_date'] as String);
          final km = double.parse(e['miss_distance']['kilometers'] as String);
          return {'date': date, 'km': km};
        })
        .toList()
      ..sort((a, b) => (a['date'] as DateTime)
          .compareTo(b['date'] as DateTime));

    // Verificação para evitar erro se a lista estiver vazia
    if (cadList.isEmpty) {
      return Asteroid(
        name: json['name_limited'] as String,
        missDistanceKm: 0,
      );
    }

    final nextEntry = cadList.firstWhere(
      (e) => (e['date'] as DateTime).isAfter(now),
      orElse: () => cadList.last,
    );

    return Asteroid(
      name: json['name_limited'] as String,
      missDistanceKm: nextEntry['km'] as double,
    );
  }
}