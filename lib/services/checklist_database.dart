import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/checklist_model.dart';

class ChecklistDatabase {
  static Database? _database;

  // =========================
  // DATABASE GETTER
  // =========================

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDB();
    return _database!;
  }

  // =========================
  // INITIALIZE DATABASE
  // =========================

  static Future<Database> initDB() async {
    String path = join(
      await getDatabasesPath(),
      'checklists.db',
    );

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE checklists(
            id TEXT PRIMARY KEY,
            userId TEXT,
            title TEXT,
            description TEXT,
            category TEXT,
            priority TEXT,
            completed INTEGER,
            createdAt TEXT
          )
        ''');
      },
    );
  }

  // =========================
  // INSERT CHECKLIST
  // =========================

  static Future<int> insertChecklist(
    ChecklistModel checklist,
  ) async {
    final db = await database;

    return await db.insert(
      'checklists',
      checklist.toMap(),
      conflictAlgorithm:
          ConflictAlgorithm.replace,
    );
  }

  // =========================
  // GET ALL CHECKLISTS
  // =========================

  static Future<List<ChecklistModel>>
      getChecklists() async {
    final db = await database;

    final List<Map<String, dynamic>> maps =
        await db.query('checklists');

    return maps
        .map(
          (item) =>
              ChecklistModel.fromMap(item),
        )
        .toList();
  }

  // =========================
  // DELETE CHECKLIST
  // =========================

  static Future<int> deleteChecklist(
    String id,
  ) async {
    final db = await database;

    return await db.delete(
      'checklists',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}