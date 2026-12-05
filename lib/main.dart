import 'package:flutter/material.dart';

void main() { runApp(const MyApp()); }

List<Map<String,String>> importedData = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      body: Column(
        children: [
          // Upar Purple Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 20, left: 16, right: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF6A7BFF), Color(0xFF7B4DFF)]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
            ),
            child: const Row(children: [Text('📝 ', style: TextStyle(fontSize: 26)), Text('Generate Paper', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))]),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // TUMHARI WALI PHOTO
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/home.jpg',
                      height: 230,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (c,e,s) => Container(height: 230, color: Colors.grey.shade200, child: const Center(child: Text('Photo yahan aayegi\nassets/home.jpg'))),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4 Dabbe
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.05,
                    children: [
                      _box(context, icon: Icons.picture_as_pdf, iconColor: Colors.blue, bg: Colors.blue.shade50, title: 'Generate Paper', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClassScreen()))),
                      _box(context, icon: Icons.upload_file, iconColor: Colors.pink, bg: Colors.pink.shade50, title: 'Import Data', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ImportScreen()))),
                      _box(context, icon: Icons.support_agent, iconColor: Colors.purple, bg: Colors.purple.shade50, title: 'Contact Us', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactScreen()))),
                      _box(context, icon: Icons.flash_on, iconColor: Colors.deepPurple, bg: Colors.deepPurple.shade50, title: 'Quick Generate', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClassScreen()))),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _box(BuildContext context, {required IconData icon, required Color iconColor, required Color bg, required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4))]),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          CircleAvatar(radius: 32, backgroundColor: bg, child: Icon(icon, size: 32, color: iconColor)),
          const SizedBox(height: 14),
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}

class ClassScreen extends StatelessWidget {
  const ClassScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Generate Paper')), body: ListView(padding: const EdgeInsets.all(16), children: [
      Card(child: ListTile(title: const Text('11th Class - Computer Science'), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChaptersScreen(className: '11th Class', chapters: chapters11))))),
      Card(child: ListTile(title: const Text('12th Class - Computer Science'), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChaptersScreen(className: '12th Class', chapters: chapters12))))),
    ]));
  }
}

List<String> chapters11 = ['Unit 1 - Introduction to Software Development','Unit 2 - Python Programming','Unit 3 - Algorithms and Problem Solving','Unit 4 - Computational Structures','Unit 5 - Data Analytics','Unit 6 - Emerging Technologies','Unit 7 - Legal and Ethical Aspects','Unit 8 - Online Research and Digital Literacy','Unit 9 - Entrepreneurship in Digital Age'];
List<String> chapters12 = ['Chapter 1 - Computer Networks','Chapter 2 - Computational Thinking & Algorithms','Chapter 3 - OOP Using Python','Chapter 4 - Development of GUI','Chapter 5 - Code Testing and Debugging','Chapter 6 - Data and Analysis','Chapter 7 - Hypothesis Testing','Chapter 8 - Applications of Computer Science','Chapter 9 - Cybersecurity','Pairing Scheme','Model Paper'];

class ChaptersScreen extends StatelessWidget {
  final String className; final List<String> chapters;
  const ChaptersScreen({super.key, required this.className, required this.chapters});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(className)), body: ListView.builder(padding: const EdgeInsets.all(12), itemCount: chapters.length, itemBuilder: (context, i) => Card(child: ListTile(leading: CircleAvatar(child: Text('${i+1}')), title: Text(chapters[i]), trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(title: chapters[i])))))));
  }
}

class DetailScreen extends StatelessWidget {
  final String title; const DetailScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    var related = importedData.where((e) => e['title']!.toLowerCase().