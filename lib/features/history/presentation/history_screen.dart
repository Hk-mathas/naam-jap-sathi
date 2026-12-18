import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/shared/models/jap_entry_model.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  int _selectedTab = 0; // 0: Calendar, 1: List, 2: Charts
  DateTime _selectedDate = DateTime.now();
  DateTime _currentMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentUserProvider);
    final userId = user?.uid;
    final userJapEntries = userId != null
        ? ref.watch(userJapEntriesProvider(userId))
        : const AsyncValue<List<JapEntryModel>>.data([]);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        backgroundColor: AppTheme.saffron,
        foregroundColor: AppTheme.cream,
      ),
      body: Column(
        children: [
          // Tab bar
          Container(
            color: AppTheme.cream,
            child: TabBar(
              tabs: [
                Tab(text: l10n.calendar),
                Tab(text: l10n.list),
                Tab(text: l10n.charts),
              ],
              labelColor: AppTheme.saffron,
              unselectedLabelColor: AppTheme.deepMaroon,
              indicatorColor: AppTheme.saffron,
              onTap: (index) => setState(() => _selectedTab = index),
            ),
          ),
          // Tab content
          Expanded(
            child: IndexedStack(
              index: _selectedTab,
              children: [
                _buildCalendarTab(l10n, userJapEntries),
                _buildListTab(l10n, userJapEntries),
                _buildChartsTab(l10n, userJapEntries),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildCalendarTab(AppLocalizations l10n, AsyncValue<List<JapEntryModel>> entries) {
    return entries.when(
      data: (entries) {
        // Group entries by date
        final entriesByDate = <String, int>{};
        for (final entry in entries) {
          entriesByDate[entry.dateKey] = (entriesByDate[entry.dateKey] ?? 0) + entry.count;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Month navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => setState(() => _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1)),
                    color: AppTheme.saffron,
                  ),
                  Text(
                    DateFormat('MMMM yyyy').format(_currentMonth),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepMaroon,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => setState(() => _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1)),
                    color: AppTheme.saffron,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Calendar grid
              _buildCalendarGrid(l10n, entriesByDate),
              const SizedBox(height: 16),
              // Selected date details
              if (entriesByDate[_selectedDate.toString().split(' ')[0]] != null) ...[
                Card(
                  color: AppTheme.cream,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${l10n.date}: ${DateFormat('dd MMMM yyyy').format(_selectedDate)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.deepMaroon,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${entriesByDate[_selectedDate.toString().split(' ')[0]] ?? 0} ${l10n.count}',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.saffron,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text(l10n.networkError)),
    );
  }

  Widget _buildCalendarGrid(AppLocalizations l10n, Map<String, int> entriesByDate) {
    final firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday % 7; // 0 = Sunday
    final daysInMonth = lastDayOfMonth.day;

    final dayLabels = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final localDayLabels = dayLabels.map((d) {
      switch (d) {
        case 'Sun': return l10n.isHindi ? 'रवि' : 'Sun';
        case 'Mon': return l10n.isHindi ? 'सोम' : 'Mon';
        case 'Tue': return l10n.isHindi ? 'मंगल' : 'Tue';
        case 'Wed': return l10n.isHindi ? 'बुध' : 'Wed';
        case 'Thu': return l10n.isHindi ? 'गुरु' : 'Thu';
        case 'Fri': return l10n.isHindi ? 'शुक्र' : 'Fri';
        case 'Sat': return l10n.isHindi ? 'शनि' : 'Sat';
        default: return d;
      }
    }).toList();

    return Column(
      children: [
        // Day headers
        Row(
          children: localDayLabels.map((label) => Expanded(
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.saffron,
                  fontFamily: 'Poppins',
                  fontSize: 12,
                ),
              ),
            ),
          )).toList(),
        ),
        const SizedBox(height: 8),
        // Calendar days
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1,
          ),
          itemCount: firstWeekday + daysInMonth,
          itemBuilder: (context, index) {
            if (index < firstWeekday) {
              return const SizedBox();
            }
            final day = index - firstWeekday + 1;
            final date = DateTime(_currentMonth.year, _currentMonth.month, day);
            final dateKey = '${date.year}-${date.month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
            final count = entriesByDate[dateKey] ?? 0;
            final isSelected = date.day == _selectedDate.day && date.month == _selectedDate.month && date.year == _selectedDate.year;
            final isToday = date.day == DateTime.now().day && date.month == DateTime.now().month && date.year == DateTime.now().year;
            final hasEntries = count > 0;

            return GestureDetector(
              onTap: () => setState(() => _selectedDate = date),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.saffron : (hasEntries ? AppTheme.cream : Colors.transparent),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isToday ? AppTheme.deepMaroon : (hasEntries ? AppTheme.saffron : Colors.transparent),
                    width: isToday ? 2 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$day',
                      style: TextStyle(
                        color: isSelected ? AppTheme.cream : (isToday ? AppTheme.deepMaroon : AppTheme.deepMaroon),
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    if (hasEntries) ...[
                      const SizedBox(height: 2),
                      Text(
                        '$count',
                        style: TextStyle(
                          color: isSelected ? AppTheme.cream : AppTheme.saffron,
                          fontSize: 10,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildListTab(AppLocalizations l10n, AsyncValue<List<JapEntryModel>> entries) {
    return entries.when(
      data: (entries) {
        // Group by date
        final entriesByDate = <String, List<JapEntryModel>>{};
        for (final entry in entries) {
          entriesByDate.putIfAbsent(entry.dateKey, () => []).add(entry);
        }

        final sortedDates = entriesByDate.keys.toList()
          ..sort((a, b) => b.compareTo(a)); // Descending

        if (sortedDates.isEmpty) {
          return Center(child: Text(l10n.noData));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: sortedDates.length,
          itemBuilder: (context, index) {
            final dateKey = sortedDates[index];
            final dayEntries = entriesByDate[dateKey]!;
            final totalCount = dayEntries.fold(0, (sum, e) => sum + e.count);
            final date = DateTime.parse(dateKey);
            final formattedDate = DateFormat('dd MMMM yyyy').format(date);

            return Card(
              margin: const EdgeInsets.only(bottom: 12.0),
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: totalCount > 0 ? AppTheme.saffron : AppTheme.cream,
                  child: Text(
                    totalCount.toString(),
                    style: TextStyle(
                      color: totalCount > 0 ? AppTheme.cream : AppTheme.saffron,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
                title: Text(
                  formattedDate,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppTheme.deepMaroon,
                  ),
                ),
                subtitle: Text(
                  '$totalCount ${l10n.count}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: AppTheme.saffron,
                  ),
                ),
                children: dayEntries.map((entry) {
                  return ListTile(
                    dense: true,
                    title: Text(
                      '${entry.count} ${l10n.count}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: AppTheme.deepMaroon,
                      ),
                    ),
                    subtitle: Text(
                      DateFormat('hh:mm a').format(entry.timestamp),
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: AppTheme.saffron,
                        fontSize: 12,
                      ),
                    ),
                    trailing: Text(
                      entry.count >= 108 ? l10n.completed : l10n.partial,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: entry.count >= 108 ? AppTheme.saffron : AppTheme.deepMaroon,
                        fontSize: 12,
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text(l10n.networkError)),
    );
  }

  Widget _buildChartsTab(AppLocalizations l10n, AsyncValue<List<JapEntryModel>> entries) {
    return entries.when(
      data: (entries) {
        // Get last 7 days and 30 days data
        final last7Days = _getLastNDaysData(entries, 7);
        final last30Days = _getLastNDaysData(entries, 30);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Weekly chart
              Text(
                l10n.weeklyChart,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepMaroon,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 250,
                child: _buildBarChart(l10n, last7Days, true),
              ),
              const SizedBox(height: 32),
              // Monthly chart
              Text(
                l10n.monthlyChart,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepMaroon,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 250,
                child: _buildBarChart(l10n, last30Days, false),
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text(l10n.networkError)),
    );
  }

  Map<String, int> _getLastNDaysData(List<JapEntryModel> entries, int days) {
    final data = <String, int>{};
    final now = DateTime.now();

    for (int i = days - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      final dateKey = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      data[dateKey] = 0;
    }

    for (final entry in entries) {
      if (data.containsKey(entry.dateKey)) {
        data[entry.dateKey] = (data[entry.dateKey] ?? 0) + entry.count;
      }
    }

    return data;
  }

  Widget _buildBarChart(AppLocalizations l10n, Map<String, int> data, bool isWeekly) {
    final sortedKeys = data.keys.toList()..sort();
    final maxCount = data.values.isEmpty ? 108 : data.values.reduce((a, b) => a > b ? a : b);
    final maxY = (maxCount / 108).ceil() * 108;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxY.toDouble(),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final dateKey = sortedKeys[groupIndex];
              final count = rod.toY.round();
              return BarTooltipItem(
                '$count ${l10n.count}',
                TextStyle(
                  color: AppTheme.cream,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= sortedKeys.length) return const SizedBox();
                final dateKey = sortedKeys[value.toInt()];
                final date = DateTime.parse(dateKey);
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    isWeekly
                        ? DateFormat('EEE').format(date)
                        : '${date.day}',
                    style: TextStyle(
                      color: AppTheme.deepMaroon,
                      fontSize: 10,
                      fontFamily: 'Poppins',
                    ),
                  ),
                );
              },
              reservedSize: 30,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: TextStyle(
                    color: AppTheme.deepMaroon,
                    fontSize: 10,
                    fontFamily: 'Poppins',
                  ),
                );
              },
              reservedSize: 40,
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: AppTheme.saffron, width: 1),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: AppTheme.cream,
            strokeWidth: 1,
          ),
        ),
        barGroups: sortedKeys.asMap().entries.map((entry) {
          final index = entry.key;
          final count = entry.value;
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: count.toDouble(),
                color: count >= 108 ? AppTheme.saffron : AppTheme.cream,
                width: 16,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Group'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
      currentIndex: 2,
      selectedItemColor: AppTheme.saffron,
      unselectedItemColor: AppTheme.deepMaroon,
      onTap: (index) {
        switch (index) {
          case 0: Navigator.pushNamed(context, AppConstants.routeHome); break;
          case 1: Navigator.pushNamed(context, AppConstants.routeGroup); break;
          case 3: Navigator.pushNamed(context, AppConstants.routeSettings); break;
        }
      },
    );
  }
}