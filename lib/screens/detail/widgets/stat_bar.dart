import 'package:flutter/material.dart';
import 'package:pokedex_app/utils/colors.dart'; 

class StatBar extends StatelessWidget {
  final String label;
  final int value;

  const StatBar({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    const double maxValue = 255.0;
    final double percentage = (value / maxValue).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              _formatLabel(label),
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              value.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 12,
                backgroundColor: Colors.grey[300],
                color: percentage > 0.5
                    ? PokedexColors.pokedexGreenLight
                    : PokedexColors.pokedexRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatLabel(String label) {
    switch (label) {
      case 'hp': return 'HP';
      case 'attack': return 'Ataque';
      case 'defense': return 'Defesa';      
      case 'special-attack': return 'Sp. Atk'; 
      case 'special-defense': return 'Sp. Def';
      case 'speed': return 'Velocidade';
      default: return label;
    }
  }
}