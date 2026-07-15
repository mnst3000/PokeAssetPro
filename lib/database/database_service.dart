import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'poke_asset.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cards(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            cardName TEXT NOT NULL,
            series TEXT,
            rarity TEXT,
            quantity INTEGER NOT NULL,
            purchasePrice INTEGER NOT NULL,
            memo TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insertCard(Map<String, dynamic> card) async {
    final db = await database;
    return await db.insert('cards', card);
  }

  static Future<List<Map<String, dynamic>>> getCards() async {
    final db = await database;
    return await db.query(
      'cards',
      orderBy: 'id DESC',
    );
  }

  static Future<void> deleteCard(int id) async {
    final db = await database;
    await db.delete(
      'cards',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}