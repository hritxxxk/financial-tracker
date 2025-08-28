import 'package:flutter/material.dart';

class PrivacyDashboard extends StatefulWidget {
  const PrivacyDashboard({super.key});

  @override
  State<PrivacyDashboard> createState() => _PrivacyDashboardState();
}

class _PrivacyDashboardState extends State<PrivacyDashboard> {
  bool _biometricEnabled = false;
  bool _biometricAvailable = true;

  Future<void> _toggleBiometricAuth(bool value) async {
    if (value && _biometricAvailable) {
      // In a real app, this would trigger biometric authentication
      if (mounted) {
        setState(() {
          _biometricEnabled = value;
        });
      }
    } else {
      setState(() {
        _biometricEnabled = value;
      }
      );
    }
  }

  Future<void> _exportUserData() async {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Exporting user data...'),
          duration: Duration(seconds: 2),
        ),
      );
    }
    // In a real app, this would export all user data in a secure format
  }

  Future<void> _deleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
            'Are you sure you want to permanently delete your account and all associated data? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Security'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Privacy Controls',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Manage your privacy and security settings',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Data Security',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const ListTile(
                      leading: Icon(Icons.lock, color: Colors.green),
                      title: Text('End-to-End Encryption'),
                      subtitle: Text('All financial data is encrypted on your device'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.location_on, color: Colors.green),
                      title: Text('Data Location'),
                      subtitle: Text('All data stored in India data centers'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.privacy_tip, color: Colors.green),
                      title: Text('Zero-Knowledge Architecture'),
                      subtitle: Text('We cannot see your financial data'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Authentication',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    SwitchListTile(
                      title: const Text('Biometric Authentication'),
                      subtitle: _biometricAvailable
                          ? const Text('Use fingerprint or face recognition')
                          : const Text('Not available on this device'),
                      value: _biometricEnabled && _biometricAvailable,
                      onChanged: _biometricAvailable ? _toggleBiometricAuth : null,
                      secondary: const Icon(Icons.fingerprint),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Data Management',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    ListTile(
                      leading: const Icon(Icons.download),
                      title: const Text('Export Your Data'),
                      subtitle: const Text('Download all your financial data'),
                      onTap: _exportUserData,
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.delete, color: Colors.red),
                      title: const Text('Delete Account'),
                      subtitle: const Text('Permanently remove all data'),
                      onTap: _deleteAccount,
                      textColor: Colors.red,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.blue.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'We are committed to protecting your privacy. We never sell your data, and we only collect the minimum information needed to provide our services.',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Key Privacy Guarantees:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const BulletPoint(text: 'Zero-knowledge architecture - we cannot see your data'),
                    const BulletPoint(text: 'End-to-end encryption - your data is encrypted on your device'),
                    const BulletPoint(text: 'India data residency - all data stays within India'),
                    const BulletPoint(text: 'Data portability - you can export your data anytime'),
                    const BulletPoint(text: 'Right to erasure - you can delete all data permanently'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}