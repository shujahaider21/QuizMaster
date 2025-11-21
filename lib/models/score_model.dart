import 'package:cloud_firestore/cloud_firestore.dart';

class ScoreModel {
  final int score;
  final String category;
  final String difficulty;
  final DateTime timestamp;

  ScoreModel({
    required this.score,
    required this.category,
    required this.difficulty,
    required this.timestamp,
  });

  factory ScoreModel.fromMap(Map<String, dynamic> m) {
    final ts = m['timestamp'] as Timestamp?;
    return ScoreModel(
      score: (m['score'] ?? 0) as int,
      category: m['category'] ?? '',
      difficulty: m['difficulty'] ?? '',
      timestamp: ts != null ? ts.toDate() : DateTime.now(),
    );
  }
}
