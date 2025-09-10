import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../widgets/workout_card.dart';

class ActivityLogScreen extends StatelessWidget {
  const ActivityLogScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Workout> recentWorkouts = [
      Workout(
        id: '1',
        name: 'Morning Run',
        type: 'Cardio',
        duration: '30 min',
        calories: 280,
        time: '8:00 AM',
        iconName: 'directions_run',
        color: 'blue',
      ),
      Workout(
        id: '2',
        name: 'Strength Training',
        type: 'Strength',
        duration: '45 min',
        calories: 320,
        time: '6:30 PM',
        iconName: 'fitness_center',
        color: 'green',
      ),
      Workout(
        id: '3',
        name: 'Swimming',
        type: 'Cardio',
        duration: '25 min',
        calories: 180,
        time: 'Yesterday',
        iconName: 'pool',
        color: 'teal',
      ),
      Workout(
        id: '4',
        name: 'Cycling',
        type: 'Cardio',
        duration: '40 min',
        calories: 250,
        time: 'Yesterday',
        iconName: 'directions_bike',
        color: 'orange',
      ),
      Workout(
        id: '5',
        name: 'Yoga',
        type: 'Flexibility',
        duration: '20 min',
        calories: 80,
        time: '2 days ago',
        iconName: 'self_improvement',
        color: 'purple',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity Log'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Show filter options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem(
                  context,
                  'Total Workouts',
                  '${recentWorkouts.length}',
                  Icons.fitness_center,
                ),
                _buildSummaryItem(
                  context,
                  'This Week',
                  '12',
                  Icons.calendar_today,
                ),
                _buildSummaryItem(
                  context,
                  'Best Streak',
                  '7 days',
                  Icons.emoji_events,
                ),
              ],
            ),
          ),

          // Filter Chips
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('All', true),
                _buildFilterChip('Cardio', false),
                _buildFilterChip('Strength', false),
                _buildFilterChip('Flexibility', false),
                _buildFilterChip('This Week', false),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Workouts List
          Expanded(
            child: ListView.builder(
              itemCount: recentWorkouts.length,
              itemBuilder: (context, index) {
                return WorkoutCard(
                  workout: recentWorkouts[index],
                  onTap: () {
                    // Navigate to workout details
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new workout
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.onSecondaryContainer,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSecondaryContainer,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSecondaryContainer.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (bool value) {
          // Handle filter selection
        },
      ),
    );
  }
}
