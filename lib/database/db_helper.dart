import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/employee.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), 'employee.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE employees(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            designation TEXT,
            salary TEXT
          )
        ''');
      },
    );
  }

  // INSERT
  Future<int> insertEmployee(Employee emp) async {
    final db = await database;
    return db.insert('employees', emp.toMap());
  }

  // READ
  Future<List<Employee>> getEmployees() async {
    final db = await database;
    final data = await db.query('employees');
    return data.map((e) => Employee.fromMap(e)).toList();
  }

  // UPDATE
  Future<int> updateEmployee(Employee emp) async {
    final db = await database;
    return db.update(
      'employees',
      emp.toMap(),
      where: 'id=?',
      whereArgs: [emp.id],
    );
  }

  // DELETE
  Future<int> deleteEmployee(int id) async {
    final db = await database;
    return db.delete('employees', where: 'id=?', whereArgs: [id]);
  }
}