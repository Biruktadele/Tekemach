import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static DatabaseHelper? _databaseHelper;
  static Database? database;

  DatabaseHelper._createInstance();

  factory DatabaseHelper() {
    _databaseHelper ??= DatabaseHelper._createInstance();
    return _databaseHelper!;
  }
  Future<Database?> get db async {
    database ??= await initializeDatabase();
    return database;
  }

  // Removed erroneous code block here.
  Future<Database> initializeDatabase() async {
    String path = join(await getDatabasesPath(), 'tekemach.db');
    database = await openDatabase(path, version: 1, onCreate: _createDatabase);
    return database!;
  }

  void _createDatabase(Database db, int newVersion) async {
    await db.execute('''
          CREATE TABLE IF NOT EXISTS user(
            id INTEGER PRIMARY KEY autoincrement,
            name TEXT,
            totalbalance REAL,
            phonenumber TEXT,
          );
          
          CREATE TABLE IF NOT EXISTS history (
            id INTEGER PRIMARY KEY autoincrement,
            date TEXT,
            amount REAL,
            isupdated INTEGER
          );
        ''');
  }

  Future<List<Map<String, dynamic>>> getall(String table) async {
    Database? db = await this.db;
    var result = await db!.query(table);
    return result.isNotEmpty ? result : [];
  }

  Future<int> insert(Map<String, dynamic> row , String table) async {
    Database? db = await this.db;
    int result = await db!.insert(
      table,
      row,
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
    print('Item inserted: $result');
    print('Item inserted: $row');
    return result;
  }

  Future<bool> idExists(String table, String id) async {
    final db = await this.db;
    final result = await db!.query(table, where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty;
  }

  Future<int> update(Map<String, dynamic> row , String table) async {
    Database? db = await this.db;
    String id = row['id'];
    return await db!.update(
      table,
      row,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> delete(String id , String table) async {
    Database? db = await this.db;
    return await db!.delete(table, where: 'id = ?', whereArgs: [id]);
  }

}
