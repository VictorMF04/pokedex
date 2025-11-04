import 'package:flutter/material.dart';
import 'package:pokedex_app/screens/search/category_search_screen.dart';
import 'package:pokedex_app/screens/search/name_search_screen.dart';
import 'package:pokedex_app/utils/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokedex App'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/pokeball_png.png',
                    height: 100,
                  ),
                  const SizedBox(height: 40),
                  _buildFilterButton(
                    context,
                    'Por Nome ou ID',
                    Icons.search,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => NameSearchScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildFilterButton(
                    context,
                    'Por Geração',
                    Icons.data_usage,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategorySearchScreen(
                            filterType: 'generation',
                            appBarTitle: 'Buscar por Geração',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildFilterButton(
                    context,
                    'Por Habitat',
                    Icons.terrain,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategorySearchScreen(
                            filterType: 'pokemon-habitat',
                            appBarTitle: 'Buscar por Habitat',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildFilterButton(
                    context,
                    'Por Tipo',
                    Icons.local_fire_department,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategorySearchScreen(
                            filterType: 'type',
                            appBarTitle: 'Buscar por Tipo',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: PokedexColors.pokedexRed,
            child: SafeArea(
              top: false,
              child: Container(
                height: 50,
                alignment: Alignment.center,
                
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(
      BuildContext context, String text, IconData icon, VoidCallback onPressed) {
    return FilledButton.icon(
      icon: Icon(icon),
      label: Text(text, style: const TextStyle(fontSize: 16)),
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: PokedexColors.pokedexButtonGrey,
      ),
    );
  }
}