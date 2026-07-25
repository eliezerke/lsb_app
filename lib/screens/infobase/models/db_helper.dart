// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';
//
// class DatabaseHelper {
//   DatabaseHelper._();
//
//   static final DatabaseHelper instance = DatabaseHelper._();
//
//   Database? _database;
//
//   Future<Database> get database async {
//     _database ??= await _initDatabase();
//     return _database!;
//   }
//
//   Future<Database> _initDatabase() async {
//     final dbPath = await getDatabasesPath();
//
//     final path = join(dbPath, "livesongbook.db");
//
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: _createDatabase,
//     );
//   }
//
//   Future<void> _createDatabase(
//       Database db,
//       int version,
//       ) async {
//     await db.execute('''
//       CREATE TABLE songs(
//         id INTEGER PRIMARY KEY,
//         library TEXT NOT NULL,
//         title TEXT NOT NULL,
//         lyrics TEXT NOT NULL,
//         song_key TEXT,
//         favorite INTEGER NOT NULL DEFAULT 0,
//         approved INTEGER NOT NULL DEFAULT 1
//       )
//     ''');
//
//     await db.execute('''
//       CREATE TABLE history(
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         song_id INTEGER NOT NULL,
//         library TEXT NOT NULL,
//         opened_at TEXT NOT NULL,
//         FOREIGN KEY(song_id) REFERENCES songs(id)
//       )
//     ''');
//
//   }
// }