import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/user_model.dart';
import '../models/jap_entry_model.dart';
import '../models/reminder_model.dart';

Future<void> initHive() async {
  final appDocDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocDir.path);

  // Register adapters
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(UserModelAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(JapEntryModelAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(ReminderModelAdapter());
  }

  // Open boxes
  await Hive.openBox<UserModel>('users');
  await Hive.openBox<JapEntryModel>('jap_entries');
  await Hive.openBox<ReminderModel>('reminders');
}

Box<UserModel> get userBox => Hive.box<UserModel>('users');
Box<JapEntryModel> get japEntryBox => Hive.box<JapEntryModel>('jap_entries');
Box<ReminderModel> get reminderBox => Hive.box<ReminderModel>('reminders');

class HiveBoxes {
  static const String users = 'users';
  static const String japEntries = 'jap_entries';
  static const String reminders = 'reminders';
}