import 'dart:convert';
import 'package:get/get.dart';
import '../models/question_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class QuizController extends GetxController {
  final ApiService _api = ApiService();
  final cacheKey = 'cached_questions';
  final HtmlUnescape _unescape = HtmlUnescape();

  RxList<QuestionModel> questions = <QuestionModel>[].obs;
  var currentIndex = 0.obs;
  var score = 0.obs;
  var isLoading = false.obs;
  var selectedAnswerIndex = Rxn<int>();
  var timerSeconds = 20.obs;
  var isAnswered = false.obs;
  var category = ''.obs;
  var difficulty = 'easy'.obs;

  Future<void> fetchQuestions({
    required int categoryId,
    String diff = 'easy',
  }) async {
    try {
      isLoading.value = true;
      final res = await _api.fetchQuestions(
        categoryId: categoryId,
        difficulty: diff,
      );
      if (res.isEmpty) {
        // Try to load from cache
        final cached = await StorageService.getString(cacheKey);
        if (cached != null) {
          final list = jsonDecode(cached) as List<dynamic>;
          questions.value = list.map((e) => QuestionModel.fromMap(e)).toList();
        } else {
          Get.snackbar('Error', 'No questions available and no cache found');
        }
      } else {
        // decode html entities
        final decoded = res.map((q) {
          q.question = _unescape.convert(q.question);
          q.allAnswers = q.allAnswers.map((a) => _unescape.convert(a)).toList();
          return q;
        }).toList();
        questions.value = decoded;
        // cache as JSON
        await StorageService.saveString(
          cacheKey,
          jsonEncode(questions.map((e) => e.toMap()).toList()),
        );
      }
      // reset states
      currentIndex.value = 0;
      score.value = 0;
      selectedAnswerIndex.value = null;
      isAnswered.value = false;
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch questions');
    } finally {
      isLoading.value = false;
    }
  }

  // call this when user selects answer
  void selectAnswer(int idx) {
    if (isAnswered.value) return; // prevent reselect
    selectedAnswerIndex.value = idx;
    isAnswered.value = true;
    final q = questions[currentIndex.value];
    if (q.allAnswers[idx] == q.correctAnswer) {
      score.value += 10; // each correct gives 10 points
    }
    // micro delay then next
    Future.delayed(const Duration(milliseconds: 800), nextQuestion);
  }

  void nextQuestion() {
    if (currentIndex.value < questions.length - 1) {
      currentIndex.value++;
      selectedAnswerIndex.value = null;
      isAnswered.value = false;
    } else {
      // Quiz finished -> save score
      saveScore(score.value);
      Get.toNamed(
        '/result',
        arguments: {'score': score.value, 'total': questions.length * 10},
      );
    }
  }

  Future<void> saveScore(int pts) async {
    final u = FirebaseAuth.instance.currentUser;
    if (u == null) return;
    final ref = FirebaseFirestore.instance.collection('users').doc(u.uid);
    final scoreDoc = {
      'score': pts,
      'category': category.value,
      'difficulty': difficulty.value,
      'timestamp': FieldValue.serverTimestamp(),
    };
    // add to subcollection
    await ref.collection('scores').add(scoreDoc);
    // update totalScore atomic
    await ref.update({'totalScore': FieldValue.increment(pts)});
  }
}
