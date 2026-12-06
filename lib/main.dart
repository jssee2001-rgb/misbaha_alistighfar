
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MisbahaApp());
}

class MisbahaApp extends StatelessWidget {
  const MisbahaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسبحة الاستغفار',
      theme: ThemeData(useMaterial3: true),
      home: const MisbahaHome(),
    );
  }
}

class MisbahaHome extends StatefulWidget {
  const MisbahaHome({super.key});

  @override
  State<MisbahaHome> createState() => _MisbahaHomeState();
}

class _MisbahaHomeState extends State<MisbahaHome> {
  int count = 0;
  int total = 0;

  final Color green = const Color(0xFF064E3B);
  final Color gold = const Color(0xFFD4AF37);

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      count = prefs.getInt('count') ?? 0;
      total = prefs.getInt('total') ?? 0;
    });
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('count', count);
    await prefs.setInt('total', total);
  }

  void tasbeeh() {
    setState(() {
      count++;
      total++;
    });
    saveData();
  }

  void resetCount() {
    setState(() {
      count = 0;
    });
    saveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: green,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mosque, color: gold, size: 75),
                const SizedBox(height: 15),
                Text(
                  'مسبحة الاستغفار',
                  style: TextStyle(
                    color: gold,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 35),
                const Text(
                  'أستغفر الله العظيم وأتوب إليه',
                  style: TextStyle(color: Colors.white, fontSize: 23),
                ),
                const SizedBox(height: 35),
                Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF0B6650),
                    border: Border.all(color: gold, width: 5),
                  ),
                  child: Center(
                    child: Text(
                      '$count',
                      style: TextStyle(
                        color: gold,
                        fontSize: 65,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                ElevatedButton(
                  onPressed: tasbeeh,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: green,
                    minimumSize: const Size(190, 65),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: const Text(
                    'استغفر الله',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'إجمالي الاستغفارات: $total',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 25),
                OutlinedButton.icon(
                  onPressed: resetCount,
                  icon: const Icon(Icons.refresh),
                  label: const Text('تصفير العداد'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    side: BorderSide(color: gold),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'اللهم اغفر لي وتب عليّ إنك أنت التواب الرحيم',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
