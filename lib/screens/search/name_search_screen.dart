import 'package:flutter/material.dart';
import 'package:pokedex_app/screens/detail/detail_screen.dart';
import 'package:pokedex_app/utils/colors.dart';

class NameSearchScreen extends StatefulWidget {
  const NameSearchScreen({super.key});

  @override
  State<NameSearchScreen> createState() => _NameSearchScreenState();
}

class _NameSearchScreenState extends State<NameSearchScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _search() {
    if (_formKey.currentState!.validate()) {
      final nameOrId = _controller.text.trim();
      // Ao buscar por nome, vamos direto para a tela de detalhes
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(pokemonIdentifier: nameOrId),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar por Nome ou ID'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Digite o nome (ex: "bulbasaur") ou o ID (ex: "1") do Pokémon.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Nome ou ID',
                  hintText: 'ex: pikachu ou 25',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: PokedexColors.pokedexRed, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, digite um nome ou ID.';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _search(),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Buscar'),
                onPressed: _search,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}