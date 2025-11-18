// lib/models/book.dart

class Book {
  final String title;
  final String author;
  bool isFavorite;
  String? imagePath;

  String? synopsis;


  Book({
    required this.title,
    required this.author,
    this.isFavorite = false,
    this.imagePath,
    this.synopsis,
   
  });
}
