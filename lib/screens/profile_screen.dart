import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';
import '../widgets/animated_loading.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController auth = Get.find();
    final ProfileController pc = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Obx(() {
        if (pc.isLoading.value) return const Center(child: AnimatedLoading());

        return FutureBuilder(
          future: auth.fetchProfile(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: AnimatedLoading());
            }
            final profile = snapshot.data;
            final username = profile != null ? profile.username : '—';
            final email = profile != null ? profile.email : '—';
            final total = profile != null ? profile.totalScore : 0;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    username,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(email),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7e6df3), Color(0xFF9f8cca)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total Score',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '$total',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Recent Scores',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: pc.scores.isEmpty
                        ? const Center(child: Text('No scores yet'))
                        : ListView.builder(
                            itemCount: pc.scores.length,
                            itemBuilder: (context, i) {
                              final s = pc.scores[i];
                              return ListTile(
                                title: Text('${s.category} — ${s.difficulty}'),
                                subtitle: Text('${s.timestamp.toLocal()}'),
                                trailing: Text('${s.score}'),
                              );
                            },
                          ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      auth.signOut();
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Sign Out'),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
