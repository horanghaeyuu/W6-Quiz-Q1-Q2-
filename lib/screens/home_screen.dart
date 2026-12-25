import 'package:flutter/material.dart';
import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> books = [];

  Future<void> _addBook() async {
    final result = await Navigator.push<Book>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddScreen(),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      books.add(result);
    });
  }

  Future<void> _openDetail(Book book) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(book: book),
      ),
    );

    if (!mounted || result != true) return;

    setState(() {
      book.finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final finishedCount =
        books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'บันทึกการอ่าน · $studentId',
        ),
      ),
      body: Column(
        children: [
          Text(
            'อ่านจบ $finishedCount/${books.length} เล่ม',
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: books.isEmpty
                ? const Center(
                    child: Text(
                      'ยังไม่มีหนังสือ กด + เพื่อเพิ่ม',
                      style: TextStyle(fontSize: 14),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 90),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];

                      return InkWell(
                        onTap: () => _openDetail(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor:
                                    const Color(0xFF9EF2E5),
                                foregroundColor:
                                    const Color(0xFF005049),
                                child: Text(
                                  '${book.pages}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  book.title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                                color: const Color(0xFF212121),
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        backgroundColor: const Color(0xFF9EF2E5),
        foregroundColor: const Color(0xFF005049),
        child: const Icon(Icons.add),
      ),
    );
  }
}