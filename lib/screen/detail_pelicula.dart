import 'package:flutter/material.dart';
import 'package:db_flutter/model/peliculas.dart';

class DetailPelicula extends StatefulWidget {
  final Peliculas pelicula;
  const DetailPelicula({super.key, required this.pelicula});

  @override
  State<DetailPelicula> createState() => _DetailPeliculaState();
}

class _DetailPeliculaState extends State<DetailPelicula> {
  String _formatDate(DateTime? d) {
    if (d == null) return 'N/A';
    return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pelicula;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Título'),
          const SizedBox(height: 4),
          Text(p.title),
          const SizedBox(height: 12),

          const Text('Título original'),
          const SizedBox(height: 4),
          Text(p.originalTitle),
          const SizedBox(height: 12),

          const Text('Idioma original'),
          const SizedBox(height: 4),
          Text(p.originalLanguage),
          const SizedBox(height: 12),

          const Text('ID'),
          const SizedBox(height: 4),
          Text(p.id.toString()),
          const SizedBox(height: 12),

          const Text('Fecha de lanzamiento'),
          const SizedBox(height: 4),
          Text(_formatDate(p.releaseDate)),
          const SizedBox(height: 12),

          const Text('Adulto'),
          const SizedBox(height: 4),
          Text(p.adult ? 'Sí' : 'No'),
          const SizedBox(height: 12),

          const Text('Video'),
          const SizedBox(height: 4),
          Text(p.video ? 'Sí' : 'No'),
          const SizedBox(height: 12),

          const Text('Géneros (ids)'),
          const SizedBox(height: 4),
          Text(p.genreIds.isEmpty ? '-' : p.genreIds.join(', ')),
          const SizedBox(height: 12),

          const Text('Popularidad'),
          const SizedBox(height: 4),
          Text(p.popularity.toString()),
          const SizedBox(height: 12),

          const Text('Puntuación'),
          const SizedBox(height: 4),
          Text('${p.voteAverage} (${p.voteCount} votos)'),
          const SizedBox(height: 12),

          const Text('Backdrop path'),
          const SizedBox(height: 4),
          Text(p.backdropPath.isEmpty ? '-' : p.backdropPath),
          const SizedBox(height: 12),

          const Text('Poster path'),
          const SizedBox(height: 4),
          Text(p.posterPath.isEmpty ? '-' : p.posterPath),
          const SizedBox(height: 12),

          const Text('Resumen'),
          const SizedBox(height: 4),
          Text(p.overview.isEmpty ? 'No hay descripción disponible.' : p.overview),
        ]),
      ),
    );
  }
}
