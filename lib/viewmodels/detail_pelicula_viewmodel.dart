import 'package:db_flutter/model/peliculas.dart';
import 'package:db_flutter/repository/pelicula_repository.dart';
import 'package:flutter/material.dart';

class DetailPeliculaViewModel with ChangeNotifier {
  Peliculas? _detallePelicula;
  Peliculas? get detallePelicula => _detallePelicula;

  final PeliculaRepository _repository;

  DetailPeliculaViewModel() : _repository = PeliculaRepository();

  Future<void> fetchDetallePelicula(int id) async {
    try {
      final pelicula = await _repository.detailPelicula(id);
      _detallePelicula = pelicula;
    } catch (e) {
      _detallePelicula = null;
    } finally {
      notifyListeners();
    }
  }
}
