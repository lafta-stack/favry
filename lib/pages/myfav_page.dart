import 'package:flutter/material.dart';
import '../models/book.dart';
import '../data/my_books.dart';
import 'add_book_page.dart';

class MyFavPage extends StatefulWidget {
  const MyFavPage({super.key});

  @override
  State<MyFavPage> createState() => _MyFavPageState();
}

class _MyFavPageState extends State<MyFavPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBooks.isEmpty
          ? const Center(child: Text('ยังไม่มีหนังสือเลย 📚'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: myBooks.length,
              itemBuilder: (context, index) {
                final book = myBooks[index];
                return Card(
                  child: ListTile(
                    title: Text(book.title),
                    subtitle: Text(book.author),
                  ),
                );
              },
            ),

      // 👇 ปุ่มเพิ่มหนังสือ
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddBookPage()),
          );
          setState(() {}); // 👈 บังคับรีเฟรช
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
