import 'package:flutter/material.dart';
import 'package:pokedex_app/screens/results/results_screen.dart';
import 'package:pokedex_app/services/poke_api_service.dart';
import 'package:pokedex_app/utils/colors.dart';

class CategorySearchScreen extends StatefulWidget {
  final String filterType; 
  final String appBarTitle;

  const CategorySearchScreen({
    super.key,
    required this.filterType,
    required this.appBarTitle,
  });

  @override
  State<CategorySearchScreen> createState() => _CategorySearchScreenState();
}

class _CategorySearchScreenState extends State<CategorySearchScreen> {
  final PokeApiService _apiService = PokeApiService();
  late Future<List<Map<String, dynamic>>> _filterListFuture;
  Map<String, dynamic>? _selectedItem;

  @override
  void initState() {
    super.initState();
    _filterListFuture = _apiService.fetchFilterList(widget.filterType);
  }

  void _search() {
    if (_selectedItem != null) {      
      final url = _selectedItem!['url'] as String;
      final id = url.split('/').where((s) => s.isNotEmpty).last;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            filterType: widget.filterType,
            filterId: id,
            filterName: _selectedItem!['name'],
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, selecione uma opção.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.appBarTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Selecione uma opção da lista para buscar os Pokémon.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _filterListFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Erro: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Nenhuma opção encontrada.'));
                }

                final items = snapshot.data!;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<Map<String, dynamic>>(
                      isExpanded: true,
                      hint: const Text('Selecione uma opção'),
                      value: _selectedItem,
                      onChanged: (newValue) {
                        setState(() {
                          _selectedItem = newValue;
                        });
                      },
                      items: items.map((item) {
                        return DropdownMenuItem<Map<String, dynamic>>(
                          value: item,
                          child: Text(                              
                              item['name'].toString().toUpperCase()),
                        );
                      }).toList(),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.search),
              label: const Text('Buscar'),
              onPressed: _search,
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}