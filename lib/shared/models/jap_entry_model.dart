import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

part 'jap_entry_model.g.dart';

@HiveType(typeId: 1)
class JapEntryModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final int count;

  @HiveField(3)
  final DateTime timestamp;

  @HiveField(4)
  final String dateKey; // YYYY-MM-DD format for easy querying

  JapEntryModel({
    required this.id,
    required this.userId,
    required this.count,
    required this.timestamp,
    required this.dateKey,
  });

  factory JapEntryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return JapEntryModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      count: data['count'] ?? 0,
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      dateKey: data['dateKey'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'count': count,
      'timestamp': Timestamp.fromDate(timestamp),
      'dateKey': dateKey,
    };
  }

  JapEntryModel copyWith({
    String? id,
    String? userId,
    int? count,
    DateTime? timestamp,
    String? dateKey,
  }) {
    return JapEntryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      count: count ?? this.count,
      timestamp: timestamp ?? this.timestamp,
      dateKey: dateKey ?? this.dateKey,
    );
  }

  static String getDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  @override
  String toString() {
    return 'JapEntryModel(id: $id, userId: $userId, count: $count, date: $dateKey)';
  }
}