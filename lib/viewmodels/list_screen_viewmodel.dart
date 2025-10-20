import 'package:db_flutter/model/peliculas.dart';
import 'package:db_flutter/repository/pelicula_repository.dart';
import 'package:flutter/foundation.dart';

class ListScreenViewModel with ChangeNotifier {
  List<Peliculas> _peliculas = [];
  List<Peliculas> get peliculas => _peliculas;

  List<Peliculas> _filteredPeliculas = [];
  List<Peliculas> get filteredPeliculas => _filteredPeliculas;

  bool _isSearchActive = false;
  bool get isSearchActive => _isSearchActive;

  final PeliculaRepository _repository;

  ListScreenViewModel() : _repository = PeliculaRepository() {
    getPeliculas();
  }

  Future<void> getPeliculas() async {
    try {
      final list = await _repository.getPeliculas();
      _peliculas = List.from(list);
      _filteredPeliculas = List.from(_peliculas);
      notifyListeners();
    } catch (e) {
      _peliculas = [];
      _filteredPeliculas = [];
      notifyListeners();
    }
  }

  void filterPeliculas(String query) {
    final q = query.trim().toLowerCase();
    _isSearchActive = q.isNotEmpty;

    if (q.isEmpty) {
      _filteredPeliculas = List.from(_peliculas);
    } else {
      _filteredPeliculas =
          _peliculas.where((pelicula) {
            final title = pelicula.title.toLowerCase();
            final dateStr = pelicula.releaseDate.toString().toLowerCase();
            return title.contains(q) || dateStr.contains(q);
          }).toList();
    }
    notifyListeners();
  }

  Future<void> guardarEnHistorial(Peliculas pelicula) async {
    if (!_isSearchActive) return; 
    await _repository.guardarEnHistorial(pelicula);
  }
}
