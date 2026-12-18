import 'package:hive/hive.dart';

part 'reminder_model.g.dart';

@HiveType(typeId: 2)
class ReminderModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final TimeOfDay time;

  @HiveField(3)
  final String message;

  @HiveField(4)
  final bool isEnabled;

  @HiveField(5)
  final bool eveningOnlyIfIncomplete;

  @HiveField(6)
  final List<int> repeatDays; // 1=Mon, 7=Sun, empty = daily

  @HiveField(7)
  final DateTime createdAt;

  ReminderModel({
    required this.id,
    required this.userId,
    required this.time,
    this.message = 'जप का समय हो गया',
    this.isEnabled = true,
    this.eveningOnlyIfIncomplete = false,
    this.repeatDays = const [],
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'hour': time.hour,
      'minute': time.minute,
      'message': message,
      'isEnabled': isEnabled,
      'eveningOnlyIfIncomplete': eveningOnlyIfIncomplete,
      'repeatDays': repeatDays,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      time: TimeOfDay(hour: json['hour'] ?? 0, minute: json['minute'] ?? 0),
      message: json['message'] ?? 'जप का समय हो गया',
      isEnabled: json['isEnabled'] ?? true,
      eveningOnlyIfIncomplete: json['eveningOnlyIfIncomplete'] ?? false,
      repeatDays: List<int>.from(json['repeatDays'] ?? []),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  ReminderModel copyWith({
    String? id,
    String? userId,
    TimeOfDay? time,
    String? message,
    bool? isEnabled,
    bool? eveningOnlyIfIncomplete,
    List<int>? repeatDays,
    DateTime? createdAt,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      time: time ?? this.time,
      message: message ?? this.message,
      isEnabled: isEnabled ?? this.isEnabled,
      eveningOnlyIfIncomplete: eveningOnlyIfIncomplete ?? this.eveningOnlyIfIncomplete,
      repeatDays: repeatDays ?? this.repeatDays,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool shouldTriggerToday(DateTime today, int todaysCount, int dailyTarget) {
    if (!isEnabled) return false;

    // Check repeat days
    if (repeatDays.isNotEmpty) {
      final weekday = today.weekday; // 1=Mon, 7=Sun
      if (!repeatDays.contains(weekday)) return false;
    }

    // Check evening only if incomplete
    if (eveningOnlyIfIncomplete) {
      final isEvening = time.hour >= 12;
      if (!isEvening) return false;
      if (todaysCount >= dailyTarget) return false;
    }

    return true;
  }

  @override
  String toString() {
    return 'ReminderModel(id: $id, time: ${time.format(null)}, enabled: $isEnabled)';
  }
}