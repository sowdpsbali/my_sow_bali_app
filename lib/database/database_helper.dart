import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('mysowbali.db');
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

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE sow(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor TEXT,
        cabang TEXT,
        kendala TEXT,
        deskripsi TEXT,
        teknisi TEXT,
        tanggal TEXT,
        jam TEXT,
        status TEXT,
        foto_sebelum TEXT,
        foto_sesudah TEXT
      )
    ''');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute("ALTER TABLE sow ADD COLUMN foto_sebelum TEXT");

      await db.execute("ALTER TABLE sow ADD COLUMN foto_sesudah TEXT");
    }
  }

  Future<int> insertSOW(Map<String, dynamic> data) async {
    final db = await instance.database;

    return await db.insert(
      'sow',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllSOW() async {
    final db = await instance.database;

    return await db.query('sow', orderBy: 'id DESC');
  }

  Future<int> updateSOW(int id, Map<String, dynamic> data) async {
    final db = await instance.database;

    return await db.update('sow', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteSOW(int id) async {
    final db = await instance.database;

    return await db.delete('sow', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}
