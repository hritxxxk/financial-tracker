import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/auth_provider.dart';
import 'package:wealthstats/screens/onboarding_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog(context, authProvider);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Temporarily commented out userProfile access due to missing implementation
            if (authProvider.userProfile != null) ...[
              _ProfileInfoItem(
                label: 'Name',
                value: authProvider.userProfile!.name,
              ),
              _ProfileInfoItem(
                label: 'Email',
                value: authProvider.userProfile!.email,
              ),
              _ProfileInfoItem(
                label: 'Age',
                value: authProvider.userProfile!.age.toString(),
              ),
              _ProfileInfoItem(
                label: 'Risk Profile',
                value: authProvider.userProfile!.riskProfile,
              ),
              _ProfileInfoItem(
                value: authProvider.userProfile!.incomeRange,
              ),
              _ProfileInfoItem(
                label: 'Location',
                value: authProvider.userProfile!.location,
              ),
              _ProfileInfoItem(
                label: 'NRI Status',
                value: authProvider.userProfile!.isNRI ? 'Yes' : 'No',
              ),
            ],
            const SizedBox(height: 30),
            Center(
              child: OutlinedButton.icon(
                onPressed: () {
                  // Navigate to edit profile screen
                },
                icon: const Icon(Icons.edit),
                label: const Text('Edit Profile'),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const _SettingsItem(
              icon: Icons.brightness_6,
              title: 'Theme',
              subtitle: 'Light or Dark mode',
            ),
            const _SettingsItem(
              icon: Icons.notifications,
              title: 'Notifications',
              subtitle: 'Manage alerts and reminders',
            ),
            const _SettingsItem(
              icon: Icons.lock,
              title: 'Privacy',
              subtitle: 'Security and data settings',
            ),
            const _SettingsItem(
              icon: Icons.info,
              title: 'About',
              subtitle: 'Version and terms',
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await authProvider.signOut();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreen(),
                    ),
                    (route) => false,
                  );
                }
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}

class _ProfileInfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileInfoItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Handle settings item tap
        },
      ),
    );
  }
}
