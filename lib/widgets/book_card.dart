// lib/widgets/book_card.dart
import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onFavorite;
  final VoidCallback onViewDetails;

  const BookCard({
    super.key,
    required this.book,
    required this.onFavorite,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF7FF), Color(0xFFEFE6FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox.expand(
                  child: (book.imagePath != null && book.imagePath!.isNotEmpty)
                      ? (book.imagePath!.startsWith('http')
                          ? Image.network(book.imagePath!, fit: BoxFit.cover)
                          : Image.asset(book.imagePath!, fit: BoxFit.cover))
                      : Container(
                          color: Color(0xFFD4C9FF),
                          child: Center(
                            child: Icon(
                              Icons.menu_book,
                              size: 20,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                ),
              ),
            ),

            SizedBox(height: 6),
            Text(book.title, style: TextStyle(fontWeight: FontWeight.bold)),
            Text("by ${book.author}", style: TextStyle(fontSize: 12)),
            SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onViewDetails,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF3E3FF),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("View"),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  onPressed: onFavorite,
                  icon: Icon(
                    book.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.pinkAccent,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

}
