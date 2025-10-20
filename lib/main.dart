import 'package:db_flutter/screen/home.dart';
import 'package:db_flutter/viewmodels/list_screen_viewmodel.dart';
import 'package:db_flutter/viewmodels/historial_screen_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ListScreenViewModel()),
        ChangeNotifierProvider(create: (_) => HistorialScreenViewmodel()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
