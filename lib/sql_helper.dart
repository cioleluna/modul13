
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SQLHelper {
  // Membuat tabel
  static Future<void> createTable(Database database) async {
    await database.execute("""
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        description TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
    """);
  }

  // Membuka database
  static Future<Database> db() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'tp_mod11.db'),
      version: 1,
      onCreate: (Database database, int version) async {
        await createTable(database);
      },
    );
  }

  // CREATE: Menambahkan data
  static Future<int> addItem(String title, String? description) async {
    final database = await SQLHelper.db();

    final data = {
      'title': title,
      'description': description,
    };

    return database.insert(
      'items',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Mengambil seluruh data
  static Future<List<Map<String, dynamic>>> readItem() async {
    final database = await SQLHelper.db();

    return database.query(
      'items',
      orderBy: 'id DESC',
    );
  }
}
