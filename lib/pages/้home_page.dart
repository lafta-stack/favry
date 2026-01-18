import 'package:flutter/material.dart';
import 'ourfav_page.dart';
import 'add_book_page.dart';

class FavryHomePage extends StatefulWidget {
  const FavryHomePage({super.key});

  @override
  State<FavryHomePage> createState() => _FavryHomePageState();
}

class _FavryHomePageState extends State<FavryHomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favry'), centerTitle: true),
      body: IndexedStack(
        index: currentIndex,
        children: const [MyFavPlaceholder(), OurFavPage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.black38,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'My Fav'),
          BottomNavigationBarItem(icon: Icon(Icons.public), label: 'Our Fav'),
        ],
      ),
    );
  }
}

class MyFavPlaceholder extends StatelessWidget {
  const MyFavPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'My Fav 💜',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            'Your personal shelf of books,\nthoughts, and quiet moments.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddBookPage()),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Add your first favorite'),
          ),
        ],
      ),
    );
  }
}
