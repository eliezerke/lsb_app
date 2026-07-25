// import 'package:sqflite/sqflite.dart';
//
// import '../models/db_helper.dart';
// import '../models/song_struct.dart';
//
// class SongRepository {
//   SongRepository._();
//
//   static final SongRepository instance = SongRepository._();
//
//   final DatabaseHelper _dbHelper = DatabaseHelper.instance;
//
//   /// Insert a new song
//   Future<int> insertSong(Song song) async {
//     final Database db = await _dbHelper.database;
//
//     return await db.insert(
//       'songs',
//       song.toMap(),
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//   }
//
//   /// Insert many songs at once (much faster than one by one)
//   Future<void> insertSongs(List<Song> songs) async {
//     final Database db = await _dbHelper.database;
//
//     final batch = db.batch();
//
//     for (final song in songs) {
//       batch.insert(
//         'songs',
//         song.toMap(),
//         conflictAlgorithm: ConflictAlgorithm.replace,
//       );
//     }
//
//     await batch.commit(noResult: true);
//   }
//
//   /// Get every song
//   Future<List<Song>> getAllSongs() async {
//     final Database db = await _dbHelper.database;
//
//     final List<Map<String, dynamic>> maps = await db.query(
//       'songs',
//       orderBy: 'number ASC',
//     );
//
//     return maps.map((e) => Song.fromMap(e)).toList();
//   }
//
//   /// Get one song by ID
//   Future<Song?> getSongById(int id) async {
//     final Database db = await _dbHelper.database;
//
//     final maps = await db.query(
//       'songs',
//       where: 'id = ?',
//       whereArgs: [id],
//       limit: 1,
//     );
//
//     if (maps.isEmpty) return null;
//
//     return Song.fromMap(maps.first);
//   }
//
//   /// Get song by song number
//   Future<Song?> getSongByNumber(int number) async {
//     final Database db = await _dbHelper.database;
//
//     final maps = await db.query(
//       'songs',
//       where: 'number = ?',
//       whereArgs: [number],
//       limit: 1,
//     );
//
//     if (maps.isEmpty) return null;
//
//     return Song.fromMap(maps.first);
//   }
//
//   /// Search by title or song number
//   Future<List<Song>> searchSongs(String query) async {
//     final Database db = await _dbHelper.database;
//
//     final maps = await db.query(
//       'songs',
//       where: '''
//         title LIKE ?
//         OR CAST(number AS TEXT) LIKE ?
//       ''',
//       whereArgs: [
//         '%$query%',
//         '%$query%',
//       ],
//       orderBy: 'number ASC',
//     );
//
//     return maps.map((e) => Song.fromMap(e)).toList();
//   }
//
//   /// Songs belonging to one library
//   Future<List<Song>> getSongsByLibrary(String library) async {
//     final Database db = await _dbHelper.database;
//
//     final maps = await db.query(
//       'songs',
//       where: 'book = ?',
//       whereArgs: [library],
//       orderBy: 'number ASC',
//     );
//
//     return maps.map((e) => Song.fromMap(e)).toList();
//   }
//
//   /// Total songs
//   Future<int> getSongCount() async {
//     final Database db = await _dbHelper.database;
//
//     final result =
//     await db.rawQuery('SELECT COUNT(*) as count FROM songs');
//
//     return Sqflite.firstIntValue(result) ?? 0;
//   }
//
//   /// Update song
//   Future<int> updateSong(Song song) async {
//     final Database db = await _dbHelper.database;
//
//     return await db.update(
//       'songs',
//       song.toMap(),
//       where: 'id = ?',
//       whereArgs: [song.id],
//     );
//   }
//
//   /// Delete by ID
//   Future<int> deleteSong(int id) async {
//     final Database db = await _dbHelper.database;
//
//     return await db.delete(
//       'songs',
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   /// Delete every song
//   Future<int> deleteAllSongs() async {
//     final Database db = await _dbHelper.database;
//
//     return await db.delete('songs');
//   }
// }