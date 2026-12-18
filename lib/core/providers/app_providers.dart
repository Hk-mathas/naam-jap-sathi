import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import '../services/firebase_service.dart';
import '../../shared/models/user_model.dart';
import '../../shared/models/jap_entry_model.dart';
import '../../shared/models/allowed_member_model.dart';
import '../../shared/utils/hive_init.dart';
import '../../shared/constants/app_constants.dart';

// Firebase Service Provider
final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});

// Auth State Provider
final authStateProvider = StreamProvider<User?>((ref) {
  final firebase = ref.watch(firebaseServiceProvider);
  return firebase.authStateChanges;
});

// Current User Provider
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).value;
});

// User Model Provider (from Firestore)
final userModelProvider = StreamProvider<UserModel?>((ref) async* {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    yield null;
    return;
  }

  final firebase = ref.watch(firebaseServiceProvider);
  final doc = await firebase.usersCollection.doc(user.uid).get();
  if (doc.exists) {
    yield UserModel.fromFirestore(doc);
  } else {
    yield null;
  }
});

// Allowed Members Provider
final allowedMembersProvider = StreamProvider<List<AllowedMemberModel>>((ref) async* {
  final firebase = ref.watch(firebaseServiceProvider);
  final snapshot = await firebase.allowedMembersCollection
      .where('isActive', isEqualTo: true)
      .get();

  final members = snapshot.docs
      .map((doc) => AllowedMemberModel.fromFirestore(doc))
      .toList();
  yield members;
});

// All Users Provider (for group screen)
final allUsersProvider = StreamProvider<List<UserModel>>((ref) async* {
  final firebase = ref.watch(firebaseServiceProvider);
  final snapshot = await firebase.usersCollection.get();
  final users = snapshot.docs
      .map((doc) => UserModel.fromFirestore(doc))
      .toList();
  yield users;
});

// Today's Jap Entries Provider
final todaysJapEntriesProvider = StreamProvider<List<JapEntryModel>>((ref) async* {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    yield [];
    return;
  }

  final dateKey = JapEntryModel.getDateKey(DateTime.now());
  final firebase = ref.watch(firebaseServiceProvider);
  final snapshot = await firebase.japEntriesCollection
      .where('userId', isEqualTo: user.uid)
      .where('dateKey', isEqualTo: dateKey)
      .get();

  final entries = snapshot.docs
      .map((doc) => JapEntryModel.fromFirestore(doc))
      .toList();
  yield entries;
});

// All Jap Entries for User Provider
final userJapEntriesProvider = StreamProvider.family<List<JapEntryModel>, String>((ref, userId) async* {
  final firebase = ref.watch(firebaseServiceProvider);
  final snapshot = await firebase.japEntriesCollection
      .where('userId', isEqualTo: userId)
      .orderBy('timestamp', descending: true)
      .get();

  final entries = snapshot.docs
      .map((doc) => JapEntryModel.fromFirestore(doc))
      .toList();
  yield entries;
});

// Group Jap Entries for Date Provider
final groupJapEntriesForDateProvider = StreamProvider.family<List<JapEntryModel>, String>((ref, dateKey) async* {
  final firebase = ref.watch(firebaseServiceProvider);
  final snapshot = await firebase.japEntriesCollection
      .where('dateKey', isEqualTo: dateKey)
      .get();

  final entries = snapshot.docs
      .map((doc) => JapEntryModel.fromFirestore(doc))
      .toList();
  yield entries;
});

// Reminders Provider (from Hive)
final remindersProvider = StreamProvider<List<ReminderModel>>((ref) async* {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    yield [];
    return;
  }

  final box = await Hive.openBox<ReminderModel>('reminders');
  final reminders = box.values
      .where((r) => r.userId == user.uid)
      .toList()
    ..sort((a, b) => (a.time.hour * 60 + a.time.minute).compareTo(b.time.hour * 60 + b.time.minute));

  yield reminders;
});

// Language Provider
final languageProvider = StateNotifierProvider<LanguageNotifier, String>((ref) {
  return LanguageNotifier();
});

class LanguageNotifier extends StateNotifier<String> {
  LanguageNotifier() : super('hi') {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(AppConstants.prefLanguage) ?? 'hi';
  }

  Future<void> setLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefLanguage, lang);
    state = lang;
  }
}

// Daily Target Provider
final dailyTargetProvider = StateNotifierProvider<DailyTargetNotifier, int>((ref) {
  return DailyTargetNotifier();
});

class DailyTargetNotifier extends StateNotifier<int> {
  DailyTargetNotifier() : super(108) {
    _loadTarget();
  }

  Future<void> _loadTarget() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getInt(AppConstants.prefDailyTarget) ?? 108;
  }

  Future<void> setTarget(int target) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.prefDailyTarget, target);
    state = target;
  }
}

// App Initialization Provider
final appInitializedProvider = FutureProvider<bool>((ref) async {
  await initHive();
  final firebase = ref.watch(firebaseServiceProvider);
  await firebase.initialize();
  return true;
});