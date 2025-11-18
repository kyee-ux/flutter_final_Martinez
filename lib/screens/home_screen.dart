
// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Book> books;
  final Function(Book) onToggleFavorite;

  const HomeScreen({
    super.key,
    required this.books,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F3FF),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        itemCount: books.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (context, index) {
          final book = books[index];
          return BookCard(
            book: book,
            onFavorite: () {
              onToggleFavorite(book);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Added to favorites")),
              );
            },
            onViewDetails: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Viewing details")),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(book: book),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
