import 'package:flutter/material.dart';
import 'package:pokedex_app/services/poke_api_service.dart';
import 'package:pokedex_app/utils/colors.dart';
import 'package:pokedex_app/screens/detail/widgets/stat_bar.dart';
import 'package:pokedex_app/screens/detail/widgets/evolution_dialog.dart';

class DetailScreen extends StatefulWidget {
  final String pokemonIdentifier; // Pode ser nome ou ID

  const DetailScreen({super.key, required this.pokemonIdentifier});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final PokeApiService _apiService = PokeApiService();
  late Future<Map<String, dynamic>> _detailsFuture;

  @override
  void initState() {
    super.initState();
    _detailsFuture = _apiService.fetchPokemonDetails(widget.pokemonIdentifier);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(        
        title: const Text('Detalhes do Pokémon'),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _detailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {            
            return Center(child: Text('Erro ao carregar dados: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('Pokémon não encontrado.'));
          }

          final pokemonData = snapshot.data!['pokemon'];
          final speciesData = snapshot.data!['species'];

          final name = pokemonData['name'];
          final id = pokemonData['id'];

          
          final imageUrl = pokemonData['sprites']['other']['official-artwork']
                  ['front_default'] ??
              pokemonData['sprites']['front_default']; 

          final stats = List<Map<String, dynamic>>.from(pokemonData['stats']);
          final types = List<Map<String, dynamic>>.from(pokemonData['types']);
          final height = pokemonData['height'] / 10; // Em metros
          final weight = pokemonData['weight'] / 10; // Em kg

          final habitat = speciesData['habitat']?['name'] ?? 'desconhecido';
          final evolutionChainUrl = speciesData['evolution_chain']['url'];
          final isBaby = speciesData['is_baby'];
          final isLegendary = speciesData['is_legendary'];
          final isMythical = speciesData['is_mythical'];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Imagem e Nome
                Text(
                  '#$id - ${name[0].toUpperCase()}${name.substring(1)}',
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 200,
                  width: 200,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: PokedexColors.pokedexScreenBg.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Image.network(
                    imageUrl, 
                    fit: BoxFit.contain,
                    errorBuilder: (c, e, s) =>
                        const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
                const SizedBox(height: 16),

                // Tags (Lendário, Mítico, Bebê)
                Wrap(
                  spacing: 8.0,
                  runSpacing: 4.0,
                  alignment: WrapAlignment.center,
                  children: [
                    if (isLegendary)
                      const Chip(
                        label: const Text('Lendário'),
                        backgroundColor: PokedexColors.pokedexYellowLight,
                      ),
                    if (isMythical)
                      const Chip(
                        label: const Text('Mítico'),
                        backgroundColor: PokedexColors.pokedexBlueLight,
                      ),
                    if (isBaby)
                      const Chip(
                        label: const Text('Bebê'),
                        backgroundColor: Color.fromARGB(255, 248, 187, 208),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Tipos
                _buildSectionTitle('Tipos'),
                Wrap(
                  spacing: 8.0,
                  alignment: WrapAlignment.center,
                  children: types.map((typeInfo) {
                    return Chip(label: Text(typeInfo['type']['name']));
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Info
                _buildSectionTitle('Informações'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _infoColumn('Altura', '$height m'),
                        _infoColumn('Peso', '$weight kg'),
                        _infoColumn('Habitat', habitat),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Stats
                _buildSectionTitle('Status Base'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: stats.map((stat) {
                        return StatBar(
                          label: stat['stat']['name'],
                          value: stat['base_stat'],
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Evoluções
                _buildSectionTitle('Evoluções'),
                FilledButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => EvolutionDialog(
                        evolutionChainUrl: evolutionChainUrl,
                      ),
                    );
                  },
                  child: const Text('Ver Cadeia de Evolução'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: PokedexColors.pokedexRed),
    );
  }

  Widget _infoColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}