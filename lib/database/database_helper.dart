// Gabriel Mancebo 2023-0252
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/event_models.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('emergencias911.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE eventos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        descripcion TEXT NOT NULL,
        fecha TEXT NOT NULL,
        fotoPath TEXT
      )
    ''');
  }

  Future<int> insertEvento(EmergencyEvent evento) async {
    final db = await instance.database;
    return await db.insert('eventos', evento.toMap());
  }

  Future<List<EmergencyEvent>> getAllEventos() async {
    final db = await instance.database;
    final result = await db.query('eventos', orderBy: 'id DESC');
    return result.map((map) => EmergencyEvent.fromMap(map)).toList();
  }

  Future<EmergencyEvent?> getEventoById(int id) async {
    final db = await instance.database;
    final maps = await db.query('eventos', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) return EmergencyEvent.fromMap(maps.first);
    return null;
  }

  Future<int> deleteEvento(int id) async {
    final db = await instance.database;
    return await db.delete('eventos', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
