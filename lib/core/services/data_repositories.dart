import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';
import '../../shared/models/user_model.dart';
import '../../shared/models/jap_entry_model.dart';
import '../../shared/models/allowed_member_model.dart';
import '../../shared/constants/app_constants.dart';
import '../services/firebase_service.dart';

class JapEntriesRepository {
  final FirebaseService _firebase = FirebaseService();
  final _uuid = Uuid();

  // Save entry locally first (offline queue)
  Future<JapEntryModel> saveEntryLocally(String userId, int count, String dateKey) async {
    final entry = JapEntryModel(
      id: _uuid.v4(),
      userId: userId,
      count: count,
      timestamp: DateTime.now(),
      dateKey: dateKey,
    );
    await entry.putBox();
    return entry;
  }

  Future<void> syncWithFirestore(JapEntryModel entry) async {
    final ref = _firebase.japEntriesCollection.doc(entry.id);
    await ref.set(entry.toFirestore());
  }

  // Create or update user
  Future<void> createOrUpdateUser(UserModel user) async {
    final doc = _firebase.usersCollection.doc(user.id);
    await doc.set(user.toFirestore(), SetOptions(merge: true));
  }

  // Get user by id
  Future<UserModel?> getUser(String userId) async {
    final doc = await _firebase.usersCollection.doc(userId).get();
    if (doc.exists) {
      return UserModel.fromFirestore(doc);
    }
    return null;
  }

  // Allowed members list
  Future<List<AllowedMemberModel>> getAllowedMembers() async {
    final snapshot = await _firebase.allowedMembersCollection.get();
    final members = snapshot.docs.map((doc) => AllowedMemberModel.fromFirestore(doc)).toList();
    // Filter active
    return members.where((m) => m.isActive).toList();
  }

  // Check if phone is allowed
  Future<bool> isPhoneAllowed(String phoneNumber) async {
    final snapshot = await _firebase.allowedMembersCollection
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get();
    return snapshot.docs.any((doc) => (doc.data() as Map)['isActive'] ?? true);
  }

  Future<void> addAllowedMember({
    required String phoneNumber,
    required String addedBy,
    String? name,
  }) async {
    final member = AllowedMemberModel(
      id: _uuid.v4(),
      phoneNumber: phoneNumber,
      name: name,
      addedAt: DateTime.now(),
      addedBy: addedBy,
    );
    await _firebase.allowedMembersCollection.add(member.toFirestore());
  }

  Future<void> removeAllowedMember(String phoneNumber) async {
    final snapshot = await _firebase.allowedMembersCollection
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get();
    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  Future<void> setMemberTarget(String phoneNumber, int target) async {
    final snapshot = await _firebase.allowedMembersCollection
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get();
    for (var doc in snapshot.docs) {
      await doc.reference.set({
        'phoneNumber': phoneNumber,
        'target': target,
        'isActive': true,
      }, SetOptions(merge: true));
    }
  }
}

// Extensions for offline storage
extension JapEntryModelBox on JapEntryModel {
  Future<void> putBox() async {
    // This is a placeholder; actual Hive storage is handled by the repository
  }
}

// Helper for date key
class DateUtils {
  static String getDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static List<String> getLastNDays(int n) {
    final today = DateTime.now();
    return List.generate(n, (i) {
      final d = today.subtract(Duration(days: n - 1 - i));
      return DateUtils.getDateKey(d);
    });
  }

  static String weekdayLabel(int weekday) {
    // 1=Mon ... 7=Sun
    final names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[weekday - 1];
  }
}
