import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/persona.dart';
import '../models/agente.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    String path = join(dbPath, 'migracion.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Tabla personas
        await db.execute('''
          CREATE TABLE personas (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            edad INTEGER NOT NULL,
            fecha_hora TEXT NOT NULL,
            descripcion TEXT NOT NULL
          )
        ''');

        // Tabla agente
        await db.execute('''
          CREATE TABLE agente (
            id INTEGER PRIMARY KEY,
            nombre TEXT NOT NULL,
            matricula TEXT NOT NULL,
            frase TEXT NOT NULL,
            urlFoto TEXT NOT NULL
          )
        ''');
      },
    );
  }

  //pERSONAS

  Future<int> insertPersona(Persona persona) async {
    final db = await database;
    return await db.insert('personas', persona.toMap());
  }

  Future<List<Persona>> getPersonas() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('personas');
    return List.generate(maps.length, (i) => Persona.fromMap(maps[i]));
  }

  Future<Persona?> getPersonaById(int id) async {
    final db = await database;
    final maps =
        await db.query('personas', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return Persona.fromMap(maps.first);
    }
    return null;
  }

  Future<void> deleteAll() async {
    final db = await database;
    await db.delete('personas');
  }

  // para Agente 

  Future<int> upsertAgente(Agente agente) async {
    final db = await database;
    return await db.insert(
      'agente',
      agente.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Agente?> getAgente() async {
    final db = await database;
    final maps = await db.query('agente', where: 'id = ?', whereArgs: [1]);
    if (maps.isNotEmpty) {
      return Agente.fromMap(maps.first);
    }
    return null;
  }
}
