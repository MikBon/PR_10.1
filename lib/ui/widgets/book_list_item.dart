import 'package:flutter/material.dart';
import '../../models/book.dart';

class BookListItem extends StatelessWidget {
  final Book book;
  final Function(Book) onToggle;
  final Function(Book) onDelete;

  const BookListItem({
    super.key,
    required this.book,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(book.title),
      subtitle: Text('${book.author} • ${book.genre}'),
      leading: Icon(
        book.isRead ? Icons.check_circle : Icons.menu_book,
        color: book.isRead ? Colors.green : Colors.grey,
      ),
      onTap: () => onToggle(book),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () => onDelete(book),
      ),
    );
  }
}