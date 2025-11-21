import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/score_model.dart';

class ProfileController extends GetxController {
  final user = FirebaseAuth.instance.currentUser;
  final scores = <ScoreModel>[].obs;
  final isLoading = false.obs;
  final totalScore = 0.obs;

  @override
  void onInit() {
    super.onInit();
    if (user != null) {
      fetchScores();
      fetchProfileTotal();
    }
  }

  Future<void> fetchScores() async {
    if (user == null) return;
    isLoading.value = true;
    final snap = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .collection('scores')
        .orderBy('timestamp', descending: true)
        .limit(50)
        .get();
    scores.value = snap.docs.map((d) {
      final data = d.data();
      return ScoreModel.fromMap(data);
    }).toList();
    isLoading.value = false;
  }

  Future<void> fetchProfileTotal() async {
    if (user == null) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();
    totalScore.value = (doc.data()?['totalScore'] ?? 0) as int;
  }
}
