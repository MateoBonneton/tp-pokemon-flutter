import 'package:flutter/material.dart';
import 'main.dart';
import 'pokemon.dart';
import 'pokemon_info.dart';

// -- composant pour afficher les pokemons
// -- composant à état --> liste des pokemons
class PokemonsPage extends StatefulWidget {
  const PokemonsPage({super.key});
  @override
  State<PokemonsPage> createState() => _PokemonsPageState();
}

class _PokemonsPageState extends State<PokemonsPage> {
  List<Pokemon> _listePoks = [];
  bool _dernierePage = false; // derniere page chargée ?
  final int _nbParPage = 20; // nb d'elt renvoyés par l'API à chaque req
  int _numPage = 0; // numero de la page actuelle
  bool _loading = true;
  late ScrollController _scrollController;

  void _getPokemons() async {
    // -- il faut récupérer les données avant d'appeler
    // la fonction 'setState' qui ne peut pas être 'async'
    List<Pokemon> liste = await fetchPokemons(
      numP: _numPage,
      nbParPage: _nbParPage,
    );
    setState(() {
      _dernierePage = liste.length < _nbParPage; // true ou false
      _loading = false; // la req AJAX est terminée
      _numPage = _numPage + 1; // page suivante
      _listePoks.addAll(liste);
    });
  }

  initState() {
    super.initState();
    _getPokemons();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      var nextPageTrigger = 0.8 * _scrollController.position.maxScrollExtent;
      if (_scrollController.position.pixels > nextPageTrigger &&
          _loading == false) {
        // si on atteind les 80 % on relance une req http get pour avoir les "20" suivants
        setState(() {
          _loading =
              true; // pour eviter que plusieurs req http soient lancées en "meme" temps.
        });
        _getPokemons();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vous chercher un pokemon ?")),
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(8),
        itemCount: _listePoks.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(title: Text(_listePoks[index].name),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetailPage(pokemonUrl: _listePoks[index].url),
                ),
              );
            },)

          );
        },
      ),
    );
  }
}
