import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import '../models/book.dart';

class BookRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Book book) async {
    final db = await _dbHelper.database;
    return await db.insert('books', book.toMap());
  }

  Future<List<Book>> getAll({bool? isRead}) async {
    final db = await _dbHelper.database;

    final maps = await db.query(
      'books',
      where: isRead == null ? null : 'isRead = ?',
      whereArgs: isRead == null ? null : [isRead ? 1 : 0],
      orderBy: 'addedDate DESC',
    );

    return maps.map((e) => Book.fromMap(e)).toList();
  }

  Future<List<Book>> searchByAuthor(String author) async {
    final db = await _dbHelper.database;

    final maps = await db.query(
      'books',
      where: 'author LIKE ?',
      whereArgs: ['%$author%'],
      orderBy: 'addedDate DESC',
    );

    return maps.map((e) => Book.fromMap(e)).toList();
  }

  Future<int> updateReadStatus(int id, bool isRead) async {
    final db = await _dbHelper.database;

    return await db.update(
      'books',
      {'isRead': isRead ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('books', where: 'id = ?', whereArgs: [id]);
  }

  Future<Map<String, int>> getStatistics() async {
    final db = await _dbHelper.database;

    final total = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM books'),
    ) ??
        0;

    final read = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM books WHERE isRead = 1'),
    ) ??
        0;

    return {'total': total, 'read': read};
  }
}