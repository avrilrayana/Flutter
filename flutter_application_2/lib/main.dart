import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News Feed',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const NewsListPage(title: 'Latest News'),
    );
  }
}

class NewsListPage extends StatefulWidget {
  const NewsListPage({super.key, required this.title});

  final String title;

  @override
  State<NewsListPage> createState() => _NewsListPageState();
}

class _NewsListPageState extends State<NewsListPage> {
  final List<Map<String, String>> _newsArticles = [
    {
      'headline': 'Flutter 3.0 Released',
      'summary': 'Flutter 3.0 comes with many performance improvements and new widgets.',
      'image': 'assets/images/flutter.png',
    },
    {
      'headline': 'Dart 3 Announced',
      'summary': 'Dart 3 introduces powerful new language features for modern development.',
      'image': 'assets/images/dart.png',
    },
    {
      'headline': 'AI in Mobile Apps',
      'summary': 'Developers are now integrating AI into mobile apps more seamlessly than ever.',
      'image': 'assets/images/ai.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: _newsArticles.length,
        itemBuilder: (context, index) {
          final article = _newsArticles[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12.0),
              leading: article['image'] != null
                  ? Image.asset(
                      article['image']!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    )
                  : null,
              title: Text(
                article['headline']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(article['summary']!),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening: ${article['headline']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

