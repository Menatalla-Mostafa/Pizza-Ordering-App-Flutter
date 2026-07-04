import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/PizzaItem.dart'; // FIXED: Case-sensitive import

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }
  // Add this inside your DBHelper class in DBHelper.dart
  static Future<List<Map<String, dynamic>>> getRawCartItems() async {
    final db = await database;
    return await db.query('cart');
  }

  static Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), 'pizza_shop.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cart(
            id INTEGER PRIMARY KEY,
            title TEXT,
            price REAL,
            image TEXT,
            description TEXT,
            quantity INTEGER
          )
        ''');
      },
    );
  }

  static Future<void> addToCart(PizzaItem item, int quantity) async {
    final db = await database;
    await db.insert(
      'cart',
      {
        ...item.toMap(),
        'quantity': quantity,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<void> removeFromCart(int id) async {
    final db = await database;
    await db.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  static Future<bool> isInCart(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
    return maps.isNotEmpty;

  }
  static Future<int> getQuantity(int id) async {
    final db = await database;; // Use your existing database getter
    final List<Map<String, dynamic>> maps = await db.query(
      'cart', // Ensure this matches your actual table name (usually 'cart')
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return maps.first['quantity'] as int;
    }
    return 1; // Default to 1 if not found
  }
}