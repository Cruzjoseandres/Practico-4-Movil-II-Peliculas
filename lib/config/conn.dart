import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Future<Database> inicializaBaseDatos() async {
  return openDatabase(
    join(await getDatabasesPath(), 'peli_database.db'),
    onCreate: (db, version) {
      return db.execute('''
        CREATE TABLE IF NOT EXISTS pelicula (
          id INTEGER PRIMARY KEY,
          title TEXT,
          original_title TEXT,
          original_language TEXT,
          overview TEXT,
          popularity REAL,
          vote_average REAL,
          vote_count INTEGER,
          poster_path TEXT,
          backdrop_path TEXT,
          adult INTEGER,
          video INTEGER,
          release_date TEXT,
          es_historial INTEGER DEFAULT 0,
          fecha_historial TEXT
        )
    ''');
    },
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 1) {
        await db.execute('DROP TABLE IF EXISTS pelicula');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS pelicula (
          id INTEGER PRIMARY KEY,
          title TEXT,
          original_title TEXT,
          original_language TEXT,
          overview TEXT,
          popularity REAL,
          vote_average REAL,
          vote_count INTEGER, 
          poster_path TEXT,
          backdrop_path TEXT,
          adult BOOLEAN,
          video BOOLEAN,
          release_date TEXT,
          es_historial INTEGER DEFAULT 0,
          fecha_historial TEXT
        )''');
      }
    },
    version: 1,
  );
}

final database = inicializaBaseDatos();
