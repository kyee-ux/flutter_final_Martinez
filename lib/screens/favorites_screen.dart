// lib/screens/favorites_screen.dart
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Book> favorites;
  final Function(Book) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F3FF),
      body: favorites.isEmpty
          ? Center(
              child: Text(
                "No favorites yet",
                style: TextStyle(fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final book = favorites[index];
                return Dismissible(
                  key: ValueKey(book.hashCode),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.redAccent,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    onToggleFavorite(book); // remove from favorites
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Removed from favorites'),
                        action: SnackBarAction(
                          label: 'UNDO',
                          onPressed: () {
                            onToggleFavorite(book); // re-add on undo
                          },
                        ),
                      ),
                    );
                  },
                  child: BookCard(
                    book: book,
                    onFavorite: () => onToggleFavorite(book),
                    onViewDetails: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(book: book),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}