import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('captures.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path, 
      version: 2, 
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE captures (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT,
      image_path TEXT,
      latitude REAL,
      longitude REAL,
      address TEXT,
      date_time TEXT
    )
    ''');
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE captures ADD COLUMN username TEXT');
    }
  }

  Future<int> insertCapture(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert('captures', row);
  }

  Future<List<Map<String, dynamic>>> queryAllCaptures() async {
    Database db = await instance.database;
    return await db.query('captures');
  }
}
