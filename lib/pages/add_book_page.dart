import 'package:flutter/material.dart';
import '../models/book.dart';
import '../data/my_books.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final titleController = TextEditingController();
  final authorController = TextEditingController();

  String status = 'wishlist';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Book')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),

            TextField(
              controller: authorController,
              decoration: const InputDecoration(labelText: 'Author'),
            ),

            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: status,
              items: const [
                DropdownMenuItem(value: 'wishlist', child: Text('Wishlist')),
                DropdownMenuItem(value: 'reading', child: Text('Reading')),
                DropdownMenuItem(value: 'read', child: Text('Read')),
              ],
              onChanged: (v) => setState(() => status = v!),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final newBook = Book(
                  title: titleController.text,
                  author: authorController.text,
                  status: status, // 👈 เพิ่มบรรทัดนี้
                );

                myBooks.add(newBook);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
