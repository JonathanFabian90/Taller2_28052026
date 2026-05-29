import 'package:flutter/material.dart';
import 'package:taller2/models/datos_pokemon.dart';

import '../config/app_theme.dart';

class PokemonDetailScreen extends StatelessWidget {
  final PokemonData pokemon;
  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pokédex',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [
          Image.network(
            pokemon.imageUrl,
            height: 220,
            fit: BoxFit.contain,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return const SizedBox(
                height: 220,
                child: Center(
                  child: CircularProgressIndicator(color: kPokeYellow),
                ),
              );
            },
            errorBuilder: (context, error, stack) => const Icon(
              Icons.catching_pokemon,
              size: 80,
              color: kPokeYellow,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${pokemon.id.toString().padLeft(3, '0')}",
                  style: TextStyle(color: kTextMuted, fontSize: 14),
                ),

                // TODO FASE 4b: muestra el nombre en mayúsculas
                // Usa Text con:
                //   - pokemon.name.toUpperCase()
                Text("{$pokemon.name.toUpperCase()}")
                //   - fontSize: 32, fontWeight: bold, color: kTextLight

                // TODO FASE 4c: muestra los tipos como Chips de color
                // Usa Row + _TypeChip (widget personalizado — Fase 6)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
