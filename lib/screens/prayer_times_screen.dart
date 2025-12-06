import 'package:flutter/material.dart';
import 'package:masjid_notice_board2/services/mock_data_service.dart';
import 'package:masjid_notice_board2/theme/app_theme.dart';

/// Screen displaying daily prayer times
class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prayerTimes = MockDataService.getPrayerTimes();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prayer Times'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Mock refresh
          await Future.delayed(const Duration(seconds: 1));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                Card(
                  color: AppTheme.primaryBlue,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 48,
                          color: AppTheme.white,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Today\'s Prayer Times',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: AppTheme.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          DateTime.now().toString().split(' ')[0],
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: AppTheme.white),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Prayer times list
                ...prayerTimes.map((prayer) => _buildPrayerTimeCard(
                      context,
                      prayer.name,
                      prayer.arabicName,
                      prayer.time,
                    )),
                const SizedBox(height: 16),
                // Note
                Card(
                  color: AppTheme.lightGray,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: AppTheme.primaryBlue,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Prayer times are updated monthly. Please check with the masjid for any changes.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerTimeCard(
    BuildContext context,
    String name,
    String arabicName,
    String time,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Prayer name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    arabicName,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontFamily: 'Arial',
                          color: AppTheme.primaryGreen,
                        ),
                  ),
                ],
              ),
            ),
            // Time
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                time,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

