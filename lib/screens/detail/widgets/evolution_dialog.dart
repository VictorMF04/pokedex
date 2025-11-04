import 'package:flutter/material.dart';
import 'package:pokedex_app/services/poke_api_service.dart';
import 'package:pokedex_app/screens/detail/detail_screen.dart';

class EvolutionDialog extends StatefulWidget {
  final String evolutionChainUrl;

  const EvolutionDialog({super.key, required this.evolutionChainUrl});

  @override
  State<EvolutionDialog> createState() => _EvolutionDialogState();
}

class _EvolutionDialogState extends State<EvolutionDialog> {
  final PokeApiService _apiService = PokeApiService();
  late Future<Map<String, dynamic>> _evolutionChainFuture;

  @override
  void initState() {
    super.initState();
    _evolutionChainFuture = _apiService.fetchGenericUrl(widget.evolutionChainUrl);
  }

  
  List<Widget> _buildEvolutionWidgets(BuildContext context, Map<String, dynamic> chainLink) {
    List<Widget> widgets = [];

   
    final speciesName = chainLink['species']['name'] as String;
    final speciesUrl = chainLink['species']['url'] as String;
    

    final id = speciesUrl.split('/').where((s) => s.isNotEmpty).last;
    final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

    widgets.add(
      ListTile(
        leading: Image.network(imageUrl, width: 50, height: 50),
        title: Text(speciesName[0].toUpperCase() + speciesName.substring(1)),
        onTap: () {
          
          Navigator.of(context).pop(); 
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(pokemonIdentifier: id),
            ),
          );
        },
      ),
    );

    // Adiciona as próximas evoluções
    final evolutions = List<Map<String, dynamic>>.from(chainLink['evolves_to']);
    if (evolutions.isNotEmpty) {
      widgets.add(const Icon(Icons.arrow_downward, size: 16, color: Colors.grey));
      for (var evolution in evolutions) {
        widgets.addAll(_buildEvolutionWidgets(context, evolution));
      }
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Cadeia de Evolução'),
      content: SizedBox(
        width: double.maxFinite,
        child: FutureBuilder<Map<String, dynamic>>(
          future: _evolutionChainFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Text('Erro: ${snapshot.error}');
            }
            if (!snapshot.hasData) {
              return const Text('Nenhuma evolução encontrada.');
            }

            final evolutionChain = snapshot.data!['chain'];
            final evolutionWidgets = _buildEvolutionWidgets(context, evolutionChain);

            return ListView(
              shrinkWrap: true,
              children: evolutionWidgets,
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Fechar'),
        ),
      ],
    );
  }
}