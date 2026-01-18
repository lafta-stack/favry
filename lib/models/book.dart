class Book {
  final String title;
  final String author;
  final String status; // read / reading / wishlist
  final String? note;
  final int rating; // 0-5

  Book({
    required this.title,
    required this.author,
    required this.status,
    this.note,
    this.rating = 0,
  });
}
