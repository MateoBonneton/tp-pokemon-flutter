import 'package:flutter/material.dart';
import 'pokemon.dart';

class DetailPage extends StatefulWidget {
  final String pokemonUrl;
  // --- le composant doit avoir en paramètre l'url du pokemon à afficher
  // pour cela, il faut ajouter un paramètre dans le constructeur de la classe DetailPage
  const DetailPage({super.key, required this.pokemonUrl});
  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Pokemon? pokemon;

  void _getPokemonDetails() async {
    // -- il faut récupérer les données avant d'appeler
    // la fonction 'setState' qui ne peut pas être 'async'
    final fetchedPokemon = await fetchPokemon(
      urlPokemon: widget.pokemonUrl,
    );

    setState(() {
      pokemon = fetchedPokemon;
    });
  }
  
  @override
  void initState() {
    super.initState();
    _getPokemonDetails();
  }

  @override
  Widget build(BuildContext context) {
    final _poke = pokemon;

    return Scaffold(
      appBar: AppBar(title: Text('Pokemon Detail')),
      body: _poke == null
          ? Center(child: Text('Chargement...'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Nom : ${_poke.name}', style: TextStyle(fontSize: 24)),
                  SizedBox(height: 12),
                  Text('Poids : ${_poke.poids}'),
                  SizedBox(height: 8),
                  Text('Taille : ${_poke.taille}'),
                  SizedBox(height: 16),
                  Image(image: NetworkImage((_poke.image ?? ""))),
                  SizedBox(height: 16),
                ],
              ),
            ),
        );
  }
}