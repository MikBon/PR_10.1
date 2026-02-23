import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../data/book_repository.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _pages = TextEditingController();
  final _genre = TextEditingController();

  final repo = BookRepository();

  void _save() async {
    final book = Book(
      title: _title.text,
      author: _author.text,
      pages: int.parse(_pages.text),
      genre: _genre.text,
      isRead: false,
      addedDate: DateTime.now(),
    );

    await repo.insert(book);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Додати книгу')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: 'Назва')),
            TextField(controller: _author, decoration: const InputDecoration(labelText: 'Автор')),
            TextField(controller: _pages, decoration: const InputDecoration(labelText: 'Сторінки'), keyboardType: TextInputType.number),
            TextField(controller: _genre, decoration: const InputDecoration(labelText: 'Жанр')),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: const Text('Зберегти')),
          ],
        ),
      ),
    );
  }
}