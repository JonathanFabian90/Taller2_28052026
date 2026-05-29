class PokemonData {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final double height;  // en metros
  final double weight;  // en kg
  final int baseXp;
  final List<Map<String, dynamic>> stats;

  const PokemonData({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.height,
    required this.weight,
    required this.baseXp,
    required this.stats,
  });
}