import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Computer Science',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), useMaterial3: true),
      home: const ClassScreen(),
    );
  }
}

class ClassScreen extends StatelessWidget {
  const ClassScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Computer Science'), centerTitle: true, backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(child: ListTile(leading: const CircleAvatar(child: Text('11')), title: const Text('11th Class'), subtitle: const Text('9 Units'), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChaptersScreen(className: '11th Class', chapters: chapters11))))),
          Card(child: ListTile(leading: const CircleAvatar(child: Text('12')), title: const Text('12th Class'), subtitle: const Text('9 Chapters + Pairing Scheme + Model Paper'), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChaptersScreen(className: '12th Class', chapters: chapters12))))),
        ],
      ),
    );
  }
}

List<String> chapters11 = [
  'Unit 1 - Introduction to Software Development',
  'Unit 2 - Python Programming',
  'Unit 3 - Algorithms and Problem Solving',
  'Unit 4 - Computational Structures',
  'Unit 5 - Data Analytics',
  'Unit 6 - Emerging Technologies',
  'Unit 7 - Legal and Ethical Aspects',
  'Unit 8 - Online Research and Digital Literacy',
  'Unit 9 - Entrepreneurship in Digital Age',
];

List<String> chapters12 = [
  'Chapter 1 - Computer Networks',
  'Chapter 2 - Computational Thinking & Algorithms',
  'Chapter 3 - Object Oriented Programming Using Python',
  'Chapter 4 - Development of Graphical User Interface (GUI)',
  'Chapter 5 - Code Testing and Debugging',
  'Chapter 6 - Data and Analysis',
  'Chapter 7 - Hypothesis Testing',
  'Chapter 8 - Applications of Computer Science',
  'Chapter 9 - Cybersecurity and Safe Digital Collaboration',
  'Pairing Scheme',
  'Model Paper',
];

class ChaptersScreen extends StatelessWidget {
  final String className;
  final List<String> chapters;
  const ChaptersScreen({super.key, required this.className, required this.chapters});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(className)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: chapters.length,
        itemBuilder: (context, i) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${i + 1}')),
            title: Text(chapters[i]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(title: chapters[i]))),
          ),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String title;
  const DetailScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text('Notes, MCQs aur Short Questions yahan aayenge.'),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: const Text('Notes Dekhen')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: () {}, child: const Text('MCQ Quiz')),
          ],
        ),
      ),
    );
  }
}