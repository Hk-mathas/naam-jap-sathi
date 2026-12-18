import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:naam_jap_sathi/shared/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final userModel = ref.watch(userModelProvider);
    final currentLanguage = ref.watch(languageProvider);
    final dailyTarget = ref.watch(dailyTargetProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        backgroundColor: AppTheme.saffron,
        foregroundColor: AppTheme.cream,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Profile Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profile,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.saffron,
                      child: Text(
                        userModel?.name.isNotEmpty == true ? userModel!.name[0] : '?',
                        style: GoogleFonts.poppins(
                          color: AppTheme.cream,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      userModel?.name ?? l10n.noName,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.deepMaroon,
                      ),
                    ),
                    subtitle: Text(
                      userModel?.phoneNumber ?? '',
                      style: GoogleFonts.poppins(
                        color: AppTheme.saffron,
                        fontSize: 14,
                      ),
                    ),
                    trailing: Text(
                      '${userModel?.dailyTarget ?? dailyTarget} ${l10n.count}',
                      style: GoogleFonts.poppins(
                        color: AppTheme.saffron,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Daily Target
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dailyTarget,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Slider(
                          value: dailyTarget.toDouble(),
                          min: 108,
                          max: 1080,
                          divisions: 9,
                          label: dailyTarget.toString(),
                          activeColor: AppTheme.saffron,
                          inactiveColor: AppTheme.cream,
                          onChanged: (value) {
                            ref.read(dailyTargetProvider.notifier).setTarget(value.round());
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.saffron,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$dailyTarget',
                          style: GoogleFonts.poppins(
                            color: AppTheme.cream,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    l10n.dailyTargetDescription,
                    style: GoogleFonts.poppins(
                      color: AppTheme.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Language
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.language,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _LanguageOption(
                          code: 'hi',
                          label: l10n.hindi,
                          isSelected: currentLanguage == 'hi',
                          onTap: () => ref.read(languageProvider.notifier).setLanguage('hi'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _LanguageOption(
                          code: 'en',
                          label: l10n.english,
                          isSelected: currentLanguage == 'en',
                          onTap: () => ref.read(languageProvider.notifier).setLanguage('en'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Reminders
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.reminders,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: Icon(Icons.notifications, color: AppTheme.saffron),
                    title: Text(
                      l10n.manageReminders,
                      style: GoogleFonts.poppins(
                        color: AppTheme.deepMaroon,
                      ),
                    ),
                    trailing: Icon(Icons.chevron_right, color: AppTheme.saffron),
                    onTap: () => Navigator.pushNamed(context, AppConstants.routeReminders),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // About
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.about,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${AppConstants.appName} v${AppConstants.appVersion}',
                    style: GoogleFonts.poppins(
                      color: AppTheme.deepMaroon,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.appDescription,
                    style: GoogleFonts.poppins(
                      color: AppTheme.grey,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(color: AppTheme.saffron.withOpacity(0.3)),
                  const SizedBox(height: 8),
                  Text(
                    l10n.developedBy,
                    style: GoogleFonts.poppins(
                      color: AppTheme.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Logout button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppConstants.routePhoneLogin,
                    (route) => false,
                  );
                }
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppTheme.saffron, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                l10n.logout,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.saffron,
                ),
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
            case 3: break;
          }
        },
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String code;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.code,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.saffron : AppTheme.cream,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.deepMaroon : AppTheme.saffron,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: isSelected ? AppTheme.cream : AppTheme.deepMaroon,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}