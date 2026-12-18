import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/shared/models/jap_entry_model.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:naam_jap_sathi/shared/models/user_model.dart';

class GroupScreen extends ConsumerWidget {
  const GroupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final dateKey = JapEntryModel.getDateKey(DateTime.now());
    final groupEntries = ref.watch(groupJapEntriesForDateProvider(dateKey));
    final allUsers = ref.watch(allUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminTitle),
        backgroundColor: AppTheme.saffron,
        foregroundColor: AppTheme.cream,
      ),
      body: allUsers.when(
        data: (users) {
          if (users.isEmpty) {
            return Center(child: Text(l10n.noMembers));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.currentMembers,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.deepMaroon,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 8),
                _buildLeaderboard(groupEntries, l10n),
                const SizedBox(height: 24),
                Text(
                  l10n.manageMembers,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.deepMaroon,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 8),
                ...users.map((user) => _MemberCard(user: user, l10n: l10n)),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(),
          ),
        ),
        error: (error, stack) => Center(
          child: Text(
            l10n.networkError,
            style: TextStyle(color: AppTheme.saffron),
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboard(
      AsyncValue<List<JapEntryModel>> groupEntries, AppLocalizations l10n) {
    return groupEntries.when(
      data: (entries) {
        final sorted = List<JapEntryModel>.from(entries)
          ..sort((a, b) => b.count.compareTo(a.count));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.leaderboard,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.saffron,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 8),
            ...List.generate(sorted.length, (index) {
              final entry = sorted[index];
              return _LeaderboardEntry(
                rank: index + 1,
                name: '', // resolved separately
                count: entry.count,
                isToday: index == 0,
              );
            }),
          ],
        );
      },
      loading: () => const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(),
      ),
      error: (error, stack) => Center(
        child: Text(l10n.networkError),
      ),
    );
  }
}

class _LeaderboardEntry extends StatelessWidget {
  final int rank;
  final String name;
  final int count;
  final bool isToday;

  const _LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.count,
    required this.isToday,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isToday ? AppTheme.saffron : AppTheme.cream,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '$rank',
                style: TextStyle(
                  color: isToday ? AppTheme.deepMaroon : AppTheme.saffron,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$name: $count ${l10n.count}',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                color: AppTheme.deepMaroon,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberCard extends StatelessWidget {
  final UserModel user;
  final AppLocalizations l10n;

  const _MemberCard({required this.user, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12.0),
        leading: CircleAvatar(
          backgroundColor: AppTheme.saffron,
          child: Text(
            user.name.isNotEmpty ? user.name[0] : '?',
            style: TextStyle(color: AppTheme.cream, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          user.name,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            color: AppTheme.deepMaroon,
          ),
        ),
        subtitle: Text(
          user.phoneNumber,
          style: TextStyle(
            fontFamily: 'Poppins',
            color: AppTheme.saffron,
            fontSize: 12,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          decoration: BoxDecoration(
            color: AppTheme.cream,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.saffron, width: 1),
          ),
          child: Text(
            '${user.dailyTarget ?? 0} ${l10n.count}',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: AppTheme.saffron,
            ),
          ),
        ),
        onTap: () {
          Navigator.pushNamed(context, AppConstants.routeMemberDetail,
              arguments: user);
        },
      ),
    );
  }
}