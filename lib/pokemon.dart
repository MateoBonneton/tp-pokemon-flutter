import 'package:http/http.dart' as http;

import 'dart:convert';



// --- url de base de l'api des pokemons https://pokeapi.co

const urlPokemons = "https://pokeapi.co/api/v2/pokemon/";

final url = Uri.parse(urlPokemons);



// ================== classe Pokemon ===========================

// avec queques caractéristiques : nom, url, poids, taille et image

class Pokemon {

 final String _name;

 final String _url;

 final int _poids;

 final int _taille;

 final String _image;



 // --- constructeur de base

 Pokemon({

 required String name,

 required String url,

 required int poids,

 required int taille,

 required String image,

 }) : 

 _name = name,

 _url = url,

 _poids = poids,

 _taille = taille,

 _image = image;



 // -- Constructeur à partir de données au format JSON

 factory Pokemon.fromJson(Map<String, dynamic> json) {

 return Pokemon(

 name: json['name'] as String,

 url: json['url'] ?? '',

 poids: json['weight'] ?? 0,

 taille: json['height'] ?? 0,

 image: json['sprites']?['front_default'] ?? '',

 );

 }



 // --- getters pour accéder aux propriétés privées

 String get name => _name;

 String get url => _url;

 int get poids => _poids;

 int get taille => _taille;

 String get image => _image;



// --- méthode toString pour afficher les informations d'un pokemon

 @override

 String toString() {

 return 'Pokemon( name: $name, url: $url)';

 }

}



// ============== Fonctions asynchrones pour récupérer les pokemons ==============




// -- tous les pokemons (en pratique uniquement les 20 premiers)

Future<List<Pokemon>> fetchPokemons({ required int numP, required int nbParPage }) async {

 final urlPokemons = "https://pokeapi.co/api/v2/pokemon/?offset=${(numP) * nbParPage}&limit=$nbParPage";

 final url = Uri.parse(urlPokemons);



 // -- faire une req AJAX pour récupérer les données des pokemons (au format JSON)

 var data = json.decode((await http.get(url)).body);

 List<Pokemon> l = [];

 // -- le JSON contient une liste de pokemons dans le champ 'results'

 // -- pour chaque pokemon de cette liste, on crée un objet Pokemon à partir du JSON et on l'ajoute à la liste l

 for (final pok in data['results']) {

 l.add(Pokemon.fromJson(pok));

 }

 return l;

}

// -- un pokemon à partir de son url

Future<Pokemon?> fetchPokemon({required String urlPokemon}) async {

 final url = Uri.parse(urlPokemon);



 var data = json.decode((await http.get(url)).body);

 // -- ici il n'y a pas le champ 'results' car on récupère directement les données d'un pokemon, 

 // donc on crée un objet Pokemon à partir du JSON et on le retourne

 return Pokemon.fromJson(data);

}