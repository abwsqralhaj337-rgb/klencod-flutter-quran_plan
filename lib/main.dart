
import 'package:flutter/material.dart';

void main() {
  runApp(const QuranPlanApp());
}

class QuranPlanApp extends StatelessWidget {
  const QuranPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خطة القرآن الكريم',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF087A59),
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        fontFamily: 'Arial',
      ),
      home: const QuranHomePage(),
    );
  }
}

class QuranHomePage extends StatefulWidget {
  const QuranHomePage({super.key});

  @override
  State<QuranHomePage> createState() => _QuranHomePageState();
}

class _QuranHomePageState extends State<QuranHomePage> {
  int completedPages = 0;
  final int totalPages = 604;

  void addPage() {
    if (completedPages < totalPages) {
      setState(() {
        completedPages++;
      });
    }
  }

  double get progress => completedPages / totalPages;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF087A59),
          foregroundColor: Colors.white,
          title: const Text(
            'خطة القرآن الكريم',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF087A59),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      color: Colors.white,
                      size: 55,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'رحلتك مع القرآن الكريم',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'ابدأ اليوم واجعل القرآن رفيق دربك',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'ملخص إنجازك',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: statCard(
                      'الصفحات المحفوظة',
                      '$completedPages',
                      Icons.bookmark,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: statCard(
                      'الصفحات المتبقية',
                      '${totalPages - completedPages}',
                      Icons.menu_book,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Card(
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'نسبة إتمام القرآن الكريم',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(10),
                        backgroundColor: Colors.grey.shade200,
                        color: const Color(0xFF087A59),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${(progress * 100).toStringAsFixed(1)}% مكتمل',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF087A59),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'خطة الحفظ اليومية',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Card(
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.auto_stories,
                        size: 42,
                        color: Color(0xFF087A59),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'هدفك اليوم: حفظ صفحة واحدة',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: addPage,
                          icon: const Icon(Icons.check_circle),
                          label: const Text('إتمام حفظ صفحة'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF087A59),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'سجّل إنجازك بعد إتمام الحفظ',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.lightbulb,
                    color: Color(0xFF087A59),
                  ),
                  title: Text('تذكير قرآني'),
                  subtitle: Text(
                    'خيركم من تعلم القرآن وعلمه',
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'خطة القرآن الكريم | الإصدار الأول',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statCard(String title, String number, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF087A59),
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              number,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
