import 'package:db_flutter/model/peliculas.dart';
import 'package:db_flutter/repository/pelicula_repository.dart';
import 'package:flutter/material.dart';

class HistorialScreenViewmodel with ChangeNotifier {
  List<Peliculas> _historial = [];
  List<Peliculas> get historial => _historial;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final PeliculaRepository _repository;

  HistorialScreenViewmodel() : _repository = PeliculaRepository() {
    fetchHistorial();
  }

  Future<void> fetchHistorial() async {
    _isLoading = true;
    notifyListeners();

    try {
      _historial = await _repository.getHistorial();
    } catch (e) {
      _historial = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarAlHistorial(Peliculas pelicula) async {
    await _repository.guardarEnHistorial(pelicula);
    await fetchHistorial(); 
  }
}
