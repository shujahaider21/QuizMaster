import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_master/screens/profile_screen.dart';
import 'package:quiz_master/screens/quizzes_screen.dart';
import '../controllers/auth_controller.dart';
import '../controllers/quiz_controller.dart';
import '../services/api_service.dart';
import '../widgets/animated_loading.dart';
import '../widgets/progress_bar.dart';
import '../routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthController auth = Get.find();
  final QuizController quizController = Get.put(QuizController());
  final ApiService api = ApiService();

  int _selectedIndex = 0;
  List<Map<String, dynamic>> categories = [];

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final cats = await api.fetchCategories();
    setState(() {
      categories = cats;
    });
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          FutureBuilder(
            future: auth.fetchProfile(),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: AnimatedLoading(size: 36));
              }
              final profile = snapshot.data;
              final total = profile != null ? (profile.totalScore) : 0;
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Score so far',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF533b7c),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$total',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF7e6df3),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Keep going! Play daily to increase your total score.',
                      ),
                      const SizedBox(height: 12),
                      const ProgressBar(value: 0.6),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const Text(
            'Categories',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          if (categories.isEmpty) const Center(child: AnimatedLoading()),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: categories.map((c) {
              return GestureDetector(
                onTap: () {
                  // set quiz category and navigate to quizzes
                  quizController.category.value = c['name'];
                  Get.toNamed(
                    Routes.quizzes,
                    arguments: {
                      'categoryId': c['id'],
                      'categoryName': c['name'],
                    },
                  );
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.42,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF9f8cca), Color(0xFF7c589a)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.category, color: const Color(0xFFab3cfc)),
                      const SizedBox(height: 8),
                      Text(
                        c['name'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 202, 202, 202),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizzesTab() => const QuizzesScreen();

  Widget _buildProfileTab() => const ProfileScreen();

  @override
  Widget build(BuildContext context) {
    final tabs = [_buildHomeTab(), _buildQuizzesTab(), _buildProfileTab()];
    return Scaffold(
      appBar: AppBar(title: const Text('QuizMaster')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: tabs[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF7e6df3),
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.safety_check),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Quizzes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
