import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/shared/models/jap_entry_model.dart';
import 'package:naam_jap_sathi/shared/models/user_model.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:naam_jap_sathi/shared/utils/hive_init.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final userModel = ref.watch(userModelProvider);
    final todayJapEntries = ref.watch(todaysJapEntriesProvider);
    final dailyTarget = ref.watch(dailyTargetProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.appName),
        backgroundColor: AppTheme.saffron,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: CircularProgressPainter(
                  progress: _calculateProgress(todayJapEntries, dailyTarget),
                  backgroundColor: AppTheme.cream,
                  progressColor: AppTheme.saffron,
                  borderColor: AppTheme.deepMaroon,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${userModel?.name ?? ''}',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.deepMaroon,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.today} ${todayJapEntries.length} ${l10n.jap}',
              style: GoogleFonts.poppins(
                color: AppTheme.grey,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    final today = DateTime.now();
                    final dateKey = JapEntryModel.getDateKey(today);
                    final box = Hive.box<JapEntryModel>(HiveBoxes.japEntries);
                    box.put('entry_${dateKey}_${DateTime.now().millisecondsSinceEpoch}', JapEntryModel(
                      id: 'entry_${dateKey}_${DateTime.now().millisecondsSinceEpoch}',
                      userId: userModel?.id ?? '',
                      count: 1,
                      timestamp: today,
                      dateKey: dateKey,
                    ));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.saffron,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: const Text('+1'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    final today = DateTime.now();
                    final dateKey = JapEntryModel.getDateKey(today);
                    final box = Hive.box<JapEntryModel>(HiveBoxes.japEntries);
                    box.put('entry_${dateKey}_${DateTime.now().millisecondsSinceEpoch}', JapEntryModel(
                      id: 'entry_${dateKey}_${DateTime.now().millisecondsSinceEpoch}',
                      userId: userModel?.id ?? '',
                      count: 11,
                      timestamp: today,
                      dateKey: dateKey,
                    ));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.saffron,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: const Text('+11'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.streak,
                      style: GoogleFonts.poppins(color: AppTheme.grey),
                    ),
                    Text(
                      '3',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.deepMaroon,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.totalJap,
                      style: GoogleFonts.poppins(color: AppTheme.grey),
                    ),
                    Text(
                      '1250',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.deepMaroon,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: l10n.home),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: l10n.group),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: l10n.history),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: l10n.settings),
        ],
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          switch (index) {
            case 0: break;
            case 1: Navigator.pushNamed(context, AppConstants.routeGroup); break;
            case 2: Navigator.pushNamed(context, AppConstants.routeHistory); break;
            case 3: Navigator.pushNamed(context, AppConstants.routeSettings); break;
          }
        },
      ),
    );
  }

  double _calculateProgress(List<JapEntryModel> entries, int dailyTarget) {
    final total = entries.fold(0, (sum, e) => sum + e.count);
    return (total / dailyTarget).clamp(0, 1);
  }
}

class CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final Color borderColor;

  CircularProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.borderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 15.0;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width / 2 - strokeWidth / 2, backgroundPaint);

    // Progress circle
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.width / 2 - strokeWidth / 2,
      ),
      -3.14159 / 2,
      3.14159 * 2 * progress.clamp(0, 1),
      false,
      progressPaint,
    );

    // Border
    final borderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width / 2 - strokeWidth / 2, borderPaint);
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) => oldDelegate.progress != progress;
}