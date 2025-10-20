import 'package:db_flutter/config/conn.dart';
import 'package:db_flutter/model/peliculas.dart';
import 'package:sqflite/sqflite.dart';

import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

class PeliculaRepository {
  String baseUrl = "https://api.themoviedb.org/3";
  String apiKey = "6adcf11fc3b422ffdb966649f053f025";

  Future<List<Peliculas>> getPeliculas() async {
    var response = await http.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey&language=es-ES'),
    );
    if (response.statusCode == 200) {
      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      var results = jsonResponse['results'] as List<dynamic>;
      var peliculas = results.map((item) => Peliculas.fromJson(item)).toList();
      return peliculas;
    } else {
      throw Exception('Error al cargar las películas: ${response.statusCode}');
    }
  }

  Future<void> insertarPelicula(Peliculas pelicula) async {
    final db = await inicializaBaseDatos();
    if (db.isOpen) {
      await db.insert(
        'peliculas',
        pelicula.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    return;
  }

  Future<Peliculas> detailPelicula(int id) async {
    var response = await http.get(
      Uri.parse('$baseUrl/movie/$id?api_key=$apiKey&language=es-ES'),
    );
    if (response.statusCode == 200) {
      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      var pelicula = Peliculas.fromJson(jsonResponse);
      return pelicula;
    } else {
      throw Exception(
        'Error al cargar el detalle de la película: ${response.statusCode}',
      );
    }
  }

  Future<void> guardarEnHistorial(Peliculas pelicula) async {
    final db = await inicializaBaseDatos();
    if (!db.isOpen) return;

    try {
      final result = await db.query(
        'pelicula',
        where: 'id = ?',
        whereArgs: [pelicula.id],
      );

      if (result.isNotEmpty) {
        await db.update(
          'pelicula',
          {
            'es_historial': 1,
            'fecha_historial': DateTime.now().toIso8601String(),
          },
          where: 'id = ?',
          whereArgs: [pelicula.id],
        );
      } else {
        final Map<String, dynamic> peliculaMap = {
          'id': pelicula.id,
          'title': pelicula.title,
          'original_title': pelicula.originalTitle,
          'original_language': pelicula.originalLanguage,
          'overview': pelicula.overview,
          'poster_path': pelicula.posterPath,
          'backdrop_path': pelicula.backdropPath,
          'popularity': pelicula.popularity,
          'vote_average': pelicula.voteAverage,
          'vote_count': pelicula.voteCount,
          'adult': pelicula.adult,
          'video': pelicula.video,
          'release_date': pelicula.releaseDate.toIso8601String(),
          'es_historial': 1,
          'fecha_historial': DateTime.now().toIso8601String(),
        };

        await db.insert('pelicula', peliculaMap);
      }
    } catch (e) {
      return;
    }
  }

  Future<List<Peliculas>> getHistorial() async {
    final db = await inicializaBaseDatos();
    if (!db.isOpen) return [];

    try {
      final List<Map<String, dynamic>> historialMap = await db.query(
        'pelicula',
        where: 'es_historial = ?',
        whereArgs: [1],
        orderBy: 'fecha_historial DESC',
      );
      List<Peliculas> resultado = [];

      for (var item in historialMap) {
        try {
          Map<String, dynamic> jsonItem = Map<String, dynamic>.from(item);

          jsonItem['adult'] = item['adult'] == 1;
          jsonItem['video'] = item['video'] == 1;
          jsonItem['genre_ids'] = [];
          if (item['release_date'] == null || item['release_date'] == '') {
            jsonItem['release_date'] = DateTime.now().toIso8601String();
          }

          resultado.add(Peliculas.fromJson(jsonItem));
        } catch (e) {
          return [];
        }
      }
      return resultado;
    } catch (e) {
      return [];
    }
  }
}
