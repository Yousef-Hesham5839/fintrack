import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('fintrack.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        type TEXT NOT NULL, -- 'income' or 'expense'
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        note TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE budgets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL UNIQUE,
        monthlyLimit REAL NOT NULL
      )
    ''');

    await db.insert('budgets', {'category': 'Food', 'monthlyLimit': 3000.0});
    await db.insert('budgets', {'category': 'Transport', 'monthlyLimit': 1500.0});
    await db.insert('budgets', {'category': 'Shopping', 'monthlyLimit': 2000.0});
    await db.insert('budgets', {'category': 'Bills', 'monthlyLimit': 2500.0});
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}