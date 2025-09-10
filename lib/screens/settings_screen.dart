import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;
  bool autoSyncEnabled = true;
  double dailyGoal = 60.0; // minutes

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      body: ListView(
        children: [
          // Profile Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'john.doe@email.com',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    // Edit profile
                  },
                  icon: const Icon(Icons.edit),
                ),
              ],
            ),
          ),
          const Divider(),

          // Workout Settings
          _buildSectionHeader('Workout Settings'),
          _buildSliderSetting('Daily Goal (minutes)', dailyGoal, 15.0, 120.0, (
            value,
          ) {
            setState(() {
              dailyGoal = value;
            });
          }),
          _buildListTile(
            'Workout Types',
            'Manage your preferred exercises',
            Icons.fitness_center,
            () {
              // Navigate to workout types
            },
          ),
          _buildListTile('Units', 'Metric (kg, km)', Icons.straighten, () {
            // Show units dialog
          }),

          const Divider(),

          // Notifications
          _buildSectionHeader('Notifications'),
          _buildSwitchTile(
            'Push Notifications',
            'Get reminders and updates',
            Icons.notifications,
            notificationsEnabled,
            (value) {
              setState(() {
                notificationsEnabled = value;
              });
            },
          ),
          _buildListTile(
            'Notification Schedule',
            'Set reminder times',
            Icons.schedule,
            () {
              // Navigate to notification schedule
            },
          ),

          const Divider(),

          // App Settings
          _buildSectionHeader('App Settings'),
          _buildSwitchTile(
            'Dark Mode',
            'Switch to dark theme',
            Icons.dark_mode,
            darkModeEnabled,
            (value) {
              setState(() {
                darkModeEnabled = value;
              });
            },
          ),
          _buildSwitchTile(
            'Auto Sync',
            'Automatically sync data',
            Icons.sync,
            autoSyncEnabled,
            (value) {
              setState(() {
                autoSyncEnabled = value;
              });
            },
          ),
          _buildListTile(
            'Privacy',
            'Manage your data and privacy',
            Icons.privacy_tip,
            () {
              // Navigate to privacy settings
            },
          ),

          const Divider(),

          // Data & Backup
          _buildSectionHeader('Data & Backup'),
          _buildListTile(
            'Export Data',
            'Download your workout data',
            Icons.download,
            () {
              // Export data functionality
            },
          ),
          _buildListTile(
            'Backup & Restore',
            'Manage your data backup',
            Icons.backup,
            () {
              // Backup functionality
            },
          ),

          const Divider(),

          // Support & About
          _buildSectionHeader('Support & About'),
          _buildListTile(
            'Help & FAQ',
            'Get help and find answers',
            Icons.help,
            () {
              // Navigate to help
            },
          ),
          _buildListTile(
            'Contact Support',
            'Get in touch with our team',
            Icons.support_agent,
            () {
              // Contact support
            },
          ),
          _buildListTile('About FitTrack', 'Version 1.0.0', Icons.info, () {
            // Show about dialog
          }),

          const SizedBox(height: 20),

          // Sign Out Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton.icon(
              onPressed: () {
                // Show sign out dialog
                _showSignOutDialog();
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildListTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  Widget _buildSliderSetting(
    String title,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(title), Text('${value.round()} min')],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) / 5).round(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  void _showSignOutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content: const Text('Are you sure you want to sign out?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform sign out
              },
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );
  }
}
