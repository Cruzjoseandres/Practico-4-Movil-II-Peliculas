import 'package:db_flutter/screen/detail_pelicula.dart';
import 'package:db_flutter/viewmodels/historial_screen_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<HistorialScreenViewmodel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Búsquedas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              viewModel.fetchHistorial();
            },
          ),
        ],
      ),
      body:
          viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : viewModel.historial.isEmpty
              ? const Center(child: Text('No hay películas en el historial'))
              : ListView.builder(
                itemCount: viewModel.historial.length,
                itemBuilder: (context, index) {
                  final pelicula = viewModel.historial[index];
                  final dateStr =
                      pelicula.releaseDate.toString().split(' ').first;

                  return ListTile(
                    leading: const Icon(Icons.history),
                    title: Text(pelicula.title),
                    subtitle: Text('Año: $dateStr'),
                    onTap: () {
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
