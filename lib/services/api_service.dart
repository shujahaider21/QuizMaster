import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question_model.dart';

class ApiService {
  static const String _base = 'https://opentdb.com';

  // fetch categories (OpenTDB provides a categories endpoint)
  Future<List<Map<String, dynamic>>> fetchCategories() async {
    final url = Uri.parse('$_base/api_category.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final cats = (data['trivia_categories'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      return cats;
    } else {
      return _defaultCategories(); // fallback
    }
  }

  // fetch questions by category id and difficulty
  Future<List<QuestionModel>> fetchQuestions({
    required int categoryId,
    String difficulty = 'easy',
    int amount = 10,
  }) async {
    final url = Uri.parse(
      '$_base/api.php?amount=$amount&category=$categoryId&difficulty=$difficulty&type=multiple',
    );
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final map = jsonDecode(res.body);
      if ((map['response_code'] ?? 1) != 0) {
        return [];
      }
      final List<dynamic> results = map['results'];
      return results.map((r) => QuestionModel.fromApi(r)).toList();
    } else {
      return [];
    }
  }

  // Local fallback categories to use if network fails
  List<Map<String, dynamic>> _defaultCategories() {
    return [
      {'id': 9, 'name': 'General Knowledge'},
      {'id': 17, 'name': 'Science & Nature'},
      {'id': 18, 'name': 'Computers'},
      {'id': 23, 'name': 'History'},
      {'id': 21, 'name': 'Sports'},
    ];
  }
}
