import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

class RemindersScreen extends ConsumerStatefulWidget {
  const RemindersScreen({super.key});

  @override
  ConsumerState<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends ConsumerState<RemindersScreen> {
  final List<String> _presetTimes = ['06:00', '07:00', '08:00', '18:00', '19:00', '20:00'];
  final List<bool> _enabledPresets = [true, false, false, false, false, false];
  final List<String> _customTimes = [];
  final List<bool> _enabledCustom = [];

  @override
  void initState() {
    super.initState();
    _loadReminders();
    tz.initializeTimeZones();
  }

  Future<void> _loadReminders() async {
    final reminders = ref.read(remindersProvider).value ?? [];
    if (reminders.isNotEmpty) {
      setState(() {
        for (final reminder in reminders) {
          if (reminder.id.startsWith('preset_')) {
            final index = _presetTimes.indexOf(reminder.time);
            if (index >= 0) _enabledPresets[index] = reminder.enabled;
          } else {
            _customTimes.add(reminder.time);
            _enabledCustom.add(reminder.enabled);
          }
        }
      });
    }
  }

  Future<void> _togglePreset(int index) async {
    setState(() {
      _enabledPresets[index] = !_enabledPresets[index];
    });
    await _saveReminder('preset_${_presetTimes[index]}', _presetTimes[index], _enabledPresets[index]);
  }

  Future<void> _toggleCustom(int index) async {
    setState(() {
      _enabledCustom[index] = !_enabledCustom[index];
    });
    await _saveReminder('custom_$_customTimes[index]', _customTimes[index], _enabledCustom[index]);
  }

  Future<void> _saveReminder(String id, String time, bool enabled) async {
    final box = ref.read(hiveBoxProvider);
    final reminder = ReminderModel(
      id: id,
      time: time,
      enabled: enabled,
      days: [1, 2, 3, 4, 5, 6, 7],
    );
    await box.put(id, reminder);
    await _scheduleNotification(id, time, enabled);
  }

  Future<void> _scheduleNotification(String id, String time, bool enabled) async {
    if (!enabled) {
      await flutterLocalNotificationsPlugin.cancel(id.hashCode);
      return;
    }

    final parts = time.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    final tzLocation = tz.getLocation('Asia/Kolkata');
    final now = tz.TZDateTime.now(tzLocation);
    var scheduledDate = tz.TZDateTime(tzLocation, now.year, now.month, now.day, hour, minute);

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    const androidDetails = AndroidNotificationDetails(
      'daily_reminder',
      'Daily Reminders',
      channelDescription: 'Daily Jap reminders',
      importance: Importance.high,
      priority: Priority.high,
      color: AppTheme.saffron,
      icon: '@mipmap/ic_launcher',
    );
    const details = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id.hashCode,
      'Naam Jap Sathi',
      'Time for your daily Jap 🙏',
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _addCustomTime() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Reminder Time', style: GoogleFonts.poppins()),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            labelText: 'HH:MM (24-hour)',
            hintText: 'e.g., 14:30',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.saffron),
            child: Text('Add', style: TextStyle(color: AppTheme.cream)),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty) {
      final parts = result.split(':');
      if (parts.length == 2) {
        final hour = int.tryParse(parts[0]);
        final minute = int.tryParse(parts[1]);
        if (hour != null && minute != null && hour >= 0 && hour <= 23 && minute >= 0 && minute <= 59) {
          setState(() {
            _customTimes.add(result);
            _enabledCustom.add(true);
          });
          await _saveReminder('custom_$result', result, true);
        }
      }
    }
  }

  Future<void> _deleteCustom(int index) async {
    final id = 'custom_${_customTimes[index]}';
    await flutterLocalNotificationsPlugin.cancel(id.hashCode);
    final box = ref.read(hiveBoxProvider);
    await box.delete(id);
    setState(() {
      _customTimes.removeAt(index);
      _enabledCustom.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reminders),
        backgroundColor: AppTheme.saffron,
        foregroundColor: AppTheme.cream,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Preset times
          Text(
            l10n.presetTimes,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.deepMaroon,
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(_presetTimes.length, (index) => _ReminderTile(
                time: _presetTimes[index],
                enabled: _enabledPresets[index],
                onToggle: () => _togglePreset(index),
                isPreset: true,
              )),
          const SizedBox(height: 24),

          // Custom times
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.customTimes,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepMaroon,
                ),
              ),
              IconButton(
                onPressed: _addCustomTime,
                icon: Icon(Icons.add, color: AppTheme.saffron),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_customTimes.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  l10n.noCustomTimes,
                  style: GoogleFonts.poppins(color: AppTheme.grey),
                ),
              ),
            )
          else
            ...List.generate(_customTimes.length, (index) => _ReminderTile(
                  time: _customTimes[index],
                  enabled: _enabledCustom[index],
                  onToggle: () => _toggleCustom(index),
                  onDelete: () => _deleteCustom(index),
                  isPreset: false,
                )),

          const SizedBox(height: 32),

          // Test notification button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _testNotification,
              icon: Icon(Icons.notifications, color: AppTheme.saffron),
              label: Text(
                l10n.testNotification,
                style: GoogleFonts.poppins(color: AppTheme.saffron),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppTheme.saffron, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: l10n.home),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: l10n.group),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: l10n.history),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: l10n.settings),
        ],
        currentIndex: 3,
        selectedItemColor: AppTheme.saffron,
        unselectedItemColor: AppTheme.deepMaroon,
        onTap: (index) {
          switch (index) {
            case 0: Navigator.pushNamed(context, AppConstants.routeHome); break;
            case 1: Navigator.pushNamed(context, AppConstants.routeGroup); break;
            case 2: Navigator.pushNamed(context, AppConstants.routeHistory); break;
            case 3: Navigator.pushNamed(context, AppConstants.routeSettings); break;
          }
        },
      ),
    );
  }

  Future<void> _testNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'test_channel',
      'Test Notification',
      channelDescription: 'Test notification channel',
      importance: Importance.high,
      priority: Priority.high,
      color: AppTheme.saffron,
    );
    const details = NotificationDetails(android: androidDetails);
    await flutterLocalNotificationsPlugin.show(
      999,
      'Test Notification',
      'This is a test notification from Naam Jap Sathi',
      details,
    );
  }
}

class _ReminderTile extends StatelessWidget {
  final String time;
  final bool enabled;
  final VoidCallback onToggle;
  final bool isPreset;
  final VoidCallback? onDelete;

  const _ReminderTile({
    required this.time,
    required this.enabled,
    required this.onToggle,
    required this.isPreset,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: enabled ? AppTheme.saffron : AppTheme.grey.withOpacity(0.3),
          child: Icon(
            Icons.access_time,
            color: enabled ? AppTheme.cream : AppTheme.grey,
          ),
        ),
        title: Text(
          time,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.deepMaroon,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: enabled,
              onChanged: (_) => onToggle(),
              activeColor: AppTheme.saffron,
              inactiveThumbColor: AppTheme.grey,
              inactiveTrackColor: AppTheme.grey.withOpacity(0.3),
            ),
            if (!isPreset && onDelete != null)
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete, color: AppTheme.saffron),
              ),
          ],
        ),
      ),
    );
  }
}