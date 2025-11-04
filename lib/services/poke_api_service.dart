import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';


class PokeApiService {
  final http.Client client;

  PokeApiService({http.Client? client}) : this.client = client ?? http.Client();

  // Função genérica para buscar uma lista de nomes/URLs
  Future<List<Map<String, dynamic>>> fetchFilterList(String filterType) async {
    // filterType pode ser 'generation', 'pokemon-habitat', ou 'type'
    final response = await client.get(Uri.parse('${Constants.apiBaseUrl}/$filterType/'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Retorna a lista de resultados
      return List<Map<String, dynamic>>.from(data['results']);
    } else {
      throw Exception('Falha ao carregar lista de $filterType');
    }
  }

  // Busca os Pokémon de uma categoria específica
  Future<List<Map<String, dynamic>>> fetchPokemonListByCategory(String filterType, String id) async {
    final response = await client.get(Uri.parse('${Constants.apiBaseUrl}/$filterType/$id/'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // A API retorna listas com chaves diferentes
      if (filterType == 'type') {
        // 'type' retorna 'pokemon' que contém 'pokemon'
        return List<Map<String, dynamic>>.from(data['pokemon'].map((p) => p['pokemon']));
      } else {
        // 'generation' e 'pokemon-habitat' retornam 'pokemon_species'
        return List<Map<String, dynamic>>.from(data['pokemon_species']);
      }
    } else {
      throw Exception('Falha ao carregar Pokémon por $filterType');
    }
  }

  // Busca os detalhes de um Pokémon específico por nome ou ID
  // Retorna um mapa com os dados dos dois endpoints
  Future<Map<String, dynamic>> fetchPokemonDetails(String nameOrId) async {
    final pokemonUrl = '${Constants.apiBaseUrl}/pokemon/${nameOrId.toLowerCase()}';
    final speciesUrl = '${Constants.apiBaseUrl}/pokemon-species/${nameOrId.toLowerCase()}';

    try {
      final pokemonResponse = await client.get(Uri.parse(pokemonUrl));
      final speciesResponse = await client.get(Uri.parse(speciesUrl));

      if (pokemonResponse.statusCode == 200 && speciesResponse.statusCode == 200) {
        final pokemonData = json.decode(pokemonResponse.body);
        final speciesData = json.decode(speciesResponse.body);

        // Combina os dados dos dois endpoints
        return {
          'pokemon': pokemonData,
          'species': speciesData,
        };
      } else {
        throw Exception('Pokemon não encontrado');
      }
    } catch (e) {
      throw Exception('Falha ao buscar detalhes do Pokémon: $e');
    }
  }

  // Busca dados de um URL genérico (usado para a cadeia de evolução)
  Future<Map<String, dynamic>> fetchGenericUrl(String url) async {
    final response = await client.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Falha ao carregar dados do URL: $url');
    }
  }
}