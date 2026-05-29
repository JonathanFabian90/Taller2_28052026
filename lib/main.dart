import 'package:flutter/material.dart';
import 'package:taller2/screens/pokemon_detail_screen.dart';

void main() => runApp(const PokedexApp());

   class PokedexApp extends StatelessWidget {
    const PokedexApp({super.key});
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'Pokédex',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kBgDark,
          appBarTheme: const AppBarTheme(
            backgroundColor: kPokeRed,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const PokemonDetailScreen(pokemon: kPikachuData),
      );
    }
  }
