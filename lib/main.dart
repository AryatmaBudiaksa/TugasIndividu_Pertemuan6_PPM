import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(const MaterialApp(
    title: 'Book App',
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key});

  final List<Map<String, String>> books = const [
    {
      'title': 'Algorithms to Live By: The Computer Science of Human Decisions',
      'author': 'Brian Christian',
      'description': 'In a dazzlingly interdisciplinary work, Brian Christian and Tom Griffiths show how algorithms developed for computers also untangle very human questions. They explain how to have better hunches and when to leave things to chance, how to deal with overwhelming choices and how best to connect with others. From finding a spouse to finding a parking spot, from organizing one’s inbox to peering into the future, Algorithms to Live By transforms the wisdom of computer science into strategies for human living.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Beginning Programming All-in-One Desk Reference for Dummies',
      'author': 'Wallace Wang',
      'description': 'Beginning Programming All In One Desk Reference For Dummies shows you how to decide what you want your program to do, turn your instructions into “machine language” that the computer understands, use programming best practices, explore the “how” and “why” of data structuring, and more. You’ll even get a look into various applications like database management, bioinformatics, computer security, and artificial intelligence. Soon you’ll realize that — wow! You’re a programmer!',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Streamlit for Data Science: Create interactive data apps in Python',
      'author': 'Tyler Richards',
      'description': 'If you work with data in Python and are looking to create data apps that showcase ML models and make beautiful interactive visualizations, then this is the ideal book for you. Streamlit for Data Science, Second Edition, shows you how to create and deploy data apps quickly, all within Python. This helps you create prototypes in hours instead of days!',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Clean Code',
      'author': 'Robert C. Martin',
      'description': 'Even bad code can function. But if code isn\'t clean, it can bring a development organization to its knees. Every year, countless hours and significant resources are lost because of poorly written code. But it doesn\'t have to be that way.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'The Pragmatic Programmer',
      'author': 'Andrew Hunt, David Thomas',
      'description': 'The Pragmatic Programmer is one of those rare tech books you’ll read, re-read, and read again over the years. Whether you’re new to the field or an experienced practitioner, you’ll come away with fresh insights each and every time.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Introduction to Algorithms',
      'author': 'Thomas H. Cormen',
      'description': 'The book covers a broad range of algorithms in depth, yet makes their design and analysis accessible to all levels of readers. Each chapter is relatively self-contained and can be used as a unit of study.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Design Patterns',
      'author': 'Erich Gamma, Richard Helm, Ralph Johnson, John Vlissides',
      'description': 'Capturing a wealth of experience about the design of object-oriented software, four top-notch designers present a catalog of simple and succinct solutions to commonly occurring design problems.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'The Lean Startup',
      'author': 'Eric Ries',
      'description': 'Most startups fail. But many of those failures are preventable. The Lean Startup is a new approach being adopted across the globe, changing the way companies are built and new products are launched.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'You Don\'t Know JS',
      'author': 'Kyle Simpson',
      'description': 'This is a series of books diving deep into the core mechanisms of the JavaScript language. It’s an essential guide for any JS developer who wants to truly understand the language they use every day.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
    {
      'title': 'Soft Skills: The software developer\'s life manual',
      'author': 'John Sonmez',
      'description': 'For most software developers, coding is the fun part. The hard part is dealing with clients, peers, and managers and staying productive, achieving financial security, and keeping yourself in shape.',
      'pdfUrl': 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.book),
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfUrl: books[index]['pdfUrl']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfUrl;

  const BookDetailScreen({
    super.key,
    required this.title,
    required this.author,
    required this.description,
    required this.pdfUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('by $author', style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.grey[700])),
            const Divider(height: 32),
            const Text('Description', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReadingBookFile(
                          title: title,
                          pdfUrl: pdfUrl,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.menu_book),
                  label: const Text('Read the book'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String title;
  final String pdfUrl;

  const ReadingBookFile({super.key, required this.title, required this.pdfUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SfPdfViewer.network(pdfUrl),
    );
  }
}
