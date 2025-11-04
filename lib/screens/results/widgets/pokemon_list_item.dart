import 'package:flutter/material.dart';
import 'package:pokedex_app/screens/detail/detail_screen.dart';
import 'package:pokedex_app/utils/colors.dart';

class PokemonListItem extends StatelessWidget {
  final String name;
  final String id;

  const PokemonListItem({
    super.key,
    required this.name,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {    
    final imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/$id.svg';

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(pokemonIdentifier: id),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,                  
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                  },
                  // Em caso de erro troca pra png
                  errorBuilder: (context, error, stackTrace) {
                    
                    return Image.network(
                      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
                      errorBuilder: (c, e, s) => const Icon(Icons.error, color: Colors.red),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '#$id - ${name[0].toUpperCase()}${name.substring(1)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}