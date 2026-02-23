import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../data/book_repository.dart';
import 'add_book_page.dart';
import '../widgets/book_list_item.dart';

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  final repo = BookRepository();
  List<Book> books = [];
  String search = '';
  bool? filterRead;
  Map<String, int> stats = {'total': 0, 'read': 0};

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    List<Book> data;

    if (search.isNotEmpty) {
      data = await repo.searchByAuthor(search);
    } else {
      data = await repo.getAll(isRead: filterRead);
    }

    final st = await repo.getStatistics();

    setState(() {
      books = data;
      stats = st;
    });
  }

  void _toggleRead(Book b) async {
    await repo.updateReadStatus(b.id!, !b.isRead);
    _load();
  }

  void _delete(Book b) async {
    await repo.delete(b.id!);
    _load();
  }

  void _add() async {
    final res = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddBookPage()),
    );

    if (res == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя бібліотека'),
        actions: [IconButton(onPressed: _add, icon: const Icon(Icons.add))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(labelText: 'Пошук за автором'),
              onChanged: (v) {
                search = v;
                _load();
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                  onPressed: () {
                    filterRead = null;
                    _load();
                  },
                  child: const Text('Всі')),
              TextButton(
                  onPressed: () {
                    filterRead = true;
                    _load();
                  },
                  child: const Text('Прочитані')),
              TextButton(
                  onPressed: () {
                    filterRead = false;
                    _load();
                  },
                  child: const Text('Непрочитані')),
            ],
          ),
          Text('Всього: ${stats['total']}  Прочитано: ${stats['read']}'),
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (_, i) => BookListItem(
                book: books[i],
                onToggle: _toggleRead,
                onDelete: _delete,
              ),
            ),
          ),
        ],
      ),
    );
  }
}