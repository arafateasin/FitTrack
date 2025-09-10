import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'week', child: Text('This Week')),
              const PopupMenuItem(value: 'month', child: Text('This Month')),
              const PopupMenuItem(value: 'year', child: Text('This Year')),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Summary Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.3,
              children: [
                _buildProgressCard(
                  context,
                  'Weekly Goal',
                  '5/7',
                  'workouts completed',
                  0.71,
                  Colors.blue,
                ),
                _buildProgressCard(
                  context,
                  'Calories Goal',
                  '1,847/2,000',
                  'calories burned',
                  0.92,
                  Colors.orange,
                ),
                _buildProgressCard(
                  context,
                  'Active Minutes',
                  '180/150',
                  'minutes this week',
                  1.0,
                  Colors.green,
                ),
                _buildProgressCard(
                  context,
                  'Consistency',
                  '87%',
                  'workout consistency',
                  0.87,
                  Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Charts Section
            Text(
              'Weekly Activity',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Simple Bar Chart Representation
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Weekly Workout Minutes',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBarColumn(context, 'Mon', 45, 100),
                        _buildBarColumn(context, 'Tue', 80, 100),
                        _buildBarColumn(context, 'Wed', 35, 100),
                        _buildBarColumn(context, 'Thu', 65, 100),
                        _buildBarColumn(context, 'Fri', 90, 100),
                        _buildBarColumn(context, 'Sat', 55, 100),
                        _buildBarColumn(context, 'Sun', 70, 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Achievements Section
            Text(
              'Recent Achievements',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildAchievementsList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBarColumn(
    BuildContext context,
    String day,
    double value,
    double maxValue,
  ) {
    double height = (value / maxValue) * 120; // Max height of 120
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 20,
          height: height,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context,
    String title,
    String value,
    String subtitle,
    double progress,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              subtitle,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: color.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementsList(BuildContext context) {
    final achievements = [
      {
        'title': '7-Day Streak',
        'description': 'Worked out for 7 consecutive days',
        'icon': Icons.emoji_events,
        'color': Colors.amber,
        'date': 'Today',
      },
      {
        'title': 'Calorie Crusher',
        'description': 'Burned 500+ calories in a single workout',
        'icon': Icons.local_fire_department,
        'color': Colors.orange,
        'date': 'Yesterday',
      },
      {
        'title': 'Early Bird',
        'description': 'Completed 5 morning workouts',
        'icon': Icons.wb_sunny,
        'color': Colors.amber,
        'date': '3 days ago',
      },
    ];

    return Column(
      children: achievements.map((achievement) {
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: (achievement['color'] as Color).withOpacity(0.1),
              child: Icon(
                achievement['icon'] as IconData,
                color: achievement['color'] as Color,
              ),
            ),
            title: Text(
              achievement['title'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(achievement['description'] as String),
            trailing: Text(
              achievement['date'] as String,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        );
      }).toList(),
    );
  }
}
