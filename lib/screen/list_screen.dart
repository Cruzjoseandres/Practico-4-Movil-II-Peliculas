import 'package:db_flutter/screen/detail_pelicula.dart';
import 'package:db_flutter/viewmodels/list_screen_viewmodel.dart';
import 'package:db_flutter/viewmodels/historial_screen_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  @override
  Widget build(BuildContext context) {
    var listScreenViewModel = Provider.of<ListScreenViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Películas'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(70.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar películas...',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (value) {
                  listScreenViewModel.filterPeliculas(value);
                },
              ),
            ),
          ),
        ),
      ),
      body:
          listScreenViewModel.filteredPeliculas.isEmpty
              ? Center(child: Text('No hay películas disponibles'))
              : ListView.builder(
                itemCount: listScreenViewModel.filteredPeliculas.length,
                itemBuilder: (context, index) {
                  var pelicula = listScreenViewModel.filteredPeliculas[index];
                  return ListTile(
                    title: Text(pelicula.title),
                    subtitle: Text('Año: ${pelicula.releaseDate}'),
                    onTap: () async {
                      if (listScreenViewModel.isSearchActive) {
                        await listScreenViewModel.guardarEnHistorial(pelicula);
                        Provider.of<HistorialScreenViewmodel>(
                          context,
                          listen: false,
                        ).fetchHistorial();
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPelicula(pelicula: pelicula),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
