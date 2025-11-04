import 'package:flutter/material.dart';
import 'package:pokedex_app/services/poke_api_service.dart';
import 'package:pokedex_app/screens/results/widgets/pokemon_list_item.dart';

class ResultsScreen extends StatefulWidget {
  final String filterType;
  final String filterId;
  final String filterName;

  const ResultsScreen({
    super.key,
    required this.filterType,
    required this.filterId,
    required this.filterName,
  });

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  final PokeApiService _apiService = PokeApiService();
  late Future<List<Map<String, dynamic>>> _pokemonListFuture;

  @override
  void initState() {
    super.initState();
    _pokemonListFuture = _apiService.fetchPokemonListByCategory(
      widget.filterType,
      widget.filterId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.filterName.toUpperCase()),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _pokemonListFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum Pokémon encontrado.'));
          }

          final pokemonList = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(8.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, 
              childAspectRatio: 1.0, 
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
            ),
            itemCount: pokemonList.length,
            itemBuilder: (context, index) {
              final pokemon = pokemonList[index];

              
              final name = pokemon['name'] as String;
              final url = pokemon['url'] as String;             
              final id = url.split('/').where((s) => s.isNotEmpty).last;
              return PokemonListItem(
                name: name,
                id: id,
              );
            },
          );
        },
      ),
    );
  }
}