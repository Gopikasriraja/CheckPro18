import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TaskDatabase {
  static Database? _database;

  // Create database
  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await initDB();
    return _database!;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'tasks.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            done INTEGER
          )
        ''');
      },
    );
  }

  // Insert task
  static Future<int> insertTask(String title) async {
    final db = await database;

    return await db.insert('tasks', {
      'title': title,
      'done': 0,
    });
  }

  // Get all tasks
  static Future<List<Map<String, dynamic>>> getTasks() async {
    final db = await database;
    return await db.query('tasks');
  }

  // Update task
  static Future<int> updateTask(int id, int done) async {
    final db = await database;

    return await db.update(
      'tasks',
      {'done': done},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete task
  static Future<int> deleteTask(int id) async {
    final db = await database;

    return await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}