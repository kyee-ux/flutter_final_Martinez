// ...existing code...
import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  final Book book;

  const DetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Colors.purple[300],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFFF7ECFF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (book.imagePath != null && book.imagePath!.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 220,
                    width: double.infinity,
                    child: book.imagePath!.startsWith('http')
                        ? Image.network(book.imagePath!, fit: BoxFit.cover)
                        : Image.asset(book.imagePath!, fit: BoxFit.cover),
                  ),
                ),
              if (book.imagePath != null && book.imagePath!.isNotEmpty)
                SizedBox(height: 12),

              Text(book.title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text("Author: ${book.author}", style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              Text(
                book.synopsis ?? "No synopsis available.",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ...existing code...