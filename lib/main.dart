import 'package:flutter/material.dart';

void main() {
  runApp(const ComputerPaperApp());
}

class ComputerPaperApp extends StatelessWidget {
  const ComputerPaperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Computer Paper',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> papers = const [
    {'title': 'Chapter 1 - Introduction', 'subtitle': 'Computer Basics'},
    {'title': 'Chapter 2 - Hardware', 'subtitle': 'CPU, Memory, Devices'},
    {'title': 'Chapter 3 - Software', 'subtitle': 'System & Application'},
    {'title': 'Chapter 4 - Internet', 'subtitle': 'Network & Security'},
    {'title': 'Past Paper 2024', 'subtitle': 'Board Paper'},
    {'title': 'Past Paper 2025', 'subtitle': 'Board Paper'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Computer Paper'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: papers.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.computer),
              ),
              title: Text(papers[index]['title']!),
              subtitle: Text(papers[index]['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${papers[index]['title']} khola gaya')),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.book),
      ),
    );
  }
}