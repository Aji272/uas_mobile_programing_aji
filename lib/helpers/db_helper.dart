import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  initDb() async {
    String path = join(await getDatabasesPath(), 'wisata.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE wisata (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama TEXT,
          lokasi TEXT,
          deskripsi TEXT
        )
      ''');
    });
  }

  Future<int> insertWisata(Map<String, dynamic> data) async {
    var dbClient = await db;
    return await dbClient.insert('wisata', data);
  }

  Future<List<Map<String, dynamic>>> getWisata() async {
    var dbClient = await db;
    return await dbClient.query('wisata', orderBy: 'id DESC');
  }

  Future<int> updateWisata(int id, Map<String, dynamic> data) async {
    var dbClient = await db;
    return await dbClient
        .update('wisata', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteWisata(int id) async {
    var dbClient = await db;
    return await dbClient.delete('wisata', where: 'id = ?', whereArgs: [id]);
  }
}
