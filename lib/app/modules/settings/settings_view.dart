import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            'Preferences',
            [
              Obx(() => SwitchListTile(
                    title: Text('Push Notifications'),
                    subtitle: Text('Receive push notifications'),
                    value: controller.notificationsEnabled.value,
                    onChanged: controller.toggleNotifications,
                  )),
              Obx(() => SwitchListTile(
                    title: Text('Dark Mode'),
                    subtitle: Text('Enable dark theme'),
                    value: controller.darkModeEnabled.value,
                    onChanged: controller.toggleDarkMode,
                  )),
              Obx(() => SwitchListTile(
                    title: Text('Biometric Authentication'),
                    subtitle: Text('Use fingerprint/face ID'),
                    value: controller.biometricEnabled.value,
                    onChanged: controller.toggleBiometric,
                  )),
            ],
          ),
          SizedBox(height: 24),
          _buildSection(
            context,
            'Account',
            [
              ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Edit Profile'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to edit profile
                },
              ),
              ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Change Password'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to change password
                },
              ),
              ListTile(
                leading: Icon(Icons.privacy_tip_outlined),
                title: Text('Privacy Settings'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to privacy settings
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          _buildSection(
            context,
            'Support',
            [
              ListTile(
                leading: Icon(Icons.help_outline),
                title: Text('Help & Support'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to help
                },
              ),
              ListTile(
                leading: Icon(Icons.feedback_outlined),
                title: Text('Send Feedback'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigate to feedback
                },
              ),
              ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('About'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Show about dialog
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          _buildSection(
            context,
            'Data',
            [
              ListTile(
                leading: Icon(Icons.cleaning_services_outlined),
                title: Text('Clear Cache'),
                subtitle: Text('Free up storage space'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: controller.clearCache,
              ),
              ListTile(
                leading: Icon(Icons.download_outlined),
                title: Text('Export Data'),
                subtitle: Text('Download your data'),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Export data functionality
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          _buildSection(
            context,
            'Danger Zone',
            [
              ListTile(
                leading: Icon(Icons.logout, color: Colors.orange),
                title: Text('Logout', style: TextStyle(color: Colors.orange)),
                onTap: controller.logout,
              ),
              ListTile(
                leading: Icon(Icons.delete_forever, color: Colors.red),
                title:
                    Text('Delete Account', style: TextStyle(color: Colors.red)),
                subtitle: Text('This action cannot be undone'),
                onTap: controller.deleteAccount,
              ),
            ],
          ),
          SizedBox(height: 32),
          Center(
            child: Text(
              'Version 1.0.0',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
      BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
          ),
        ),
        Card(
          child: Column(children: children),
        ),
      ],
    );
  }
}
