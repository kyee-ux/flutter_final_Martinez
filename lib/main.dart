// lib/main.dart
import 'package:flutter/material.dart';
import 'models/book.dart';
import 'screens/home_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/detail_screen.dart';

void main() {
  runApp(MyWattpadApp());
}

class MyWattpadApp extends StatefulWidget {
  @override
  State<MyWattpadApp> createState() => _MyWattpadAppState();
}

class _MyWattpadAppState extends State<MyWattpadApp> {
  int _currentIndex = 0;

  List<Book> books = [
    Book(title: "Mapapansin kaya?", 
        author: "Jonaxx",
        imagePath: "assets/images/mpk.jpg",
        synopsis: 'From the moment they met, they were complete opposites: she, the quiet but strong-willed girl; he, the charming and ambitious guy who has no time for anyone drama.' 
                  'But when they are forced to work together on a project, sparks fly in ways they did not expect—arguments turn into stolen glances, and tension simmers into something more.'
                  'Can they admit what was truly in their hearts, or will their constant clashes keep them apart?',),


    Book(title: "End This War", 
         author: "Jonaxx",
         imagePath: "assets/images/End.jpg",
         synopsis: 'They have been rivals for as long as anyone can remember—always competing, always arguing.' 
                   'But when fate forces them to spend time together, the lines between hate and attraction blur.' 
                   'Every clash ignites sparks, and every stolen moment leaves them questioning what they really feel.' 
                   'Can they end this war between them before they lose their chance at love?',),


    Book(title: "Baka Sakali", 
    author: "Jonaxx",
    imagePath: "assets/images/baka.jpg",
    synopsis: 'He is unpredictable, charming, and impossible to read; she is careful, cautious, and swears she won’t fall again.'
              'Yet fate keeps bringing them together in the most unexpected ways. '
              'With every laugh, every awkward moment, and every near confession, they begin to wonder—maybe this time, love is worth the risk.',),

    Book(title: "Heartless", 
         author: "Jonaxx",
         imagePath: "assets/images/heart.jpg",
         synopsis: 'He’s cold, distant, and has sworn off love; she’s warm, stubborn, and determined to break through his walls. '
                   'When their worlds collide, sparks fly—sometimes heated arguments, sometimes unexpected kindness.'
                   'As they get closer, she starts to see the man behind the heartless facade, and he begins to feel emotions he thought he’d buried forever.'
                   'Can love thaw a heart that’s been frozen for so long?',),          
  ];

  List<Book> get favorites =>
      books.where((book) => book.isFavorite).toList();

  void toggleFavorite(Book book) {
    setState(() {
      book.isFavorite = !book.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(books: books, onToggleFavorite: toggleFavorite),
      FavoritesScreen(favorites: favorites, onToggleFavorite: toggleFavorite),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(0xFFEEDCFF),
          selectedItemColor: Colors.purple,
          unselectedItemColor: Colors.black54,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: "Favorites",
            ),
          ],
        ),
      ),
    );
  }
}
