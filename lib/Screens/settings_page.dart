
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Screens/contact_page.dart';
import 'package:qxlstudent/Screens/privacy_policy.dart';
import 'package:qxlstudent/Screens/profile_page.dart';
import 'package:qxlstudent/Widgets/account_actions.dart';


class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

   void _showComingSoon(
    BuildContext context,
    String feature,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is coming soon'),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Account'),

          _buildSettingsTile(
            context,
            icon: Icons.person_outline,
            title: 'Profile',
            subtitle: 'View and update your personal information',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>  ProfilePage(),
                ),
              );
            },
          ),

          _buildSettingsTile(
            context,
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Change your account password',
            onTap: () {
              _showComingSoon(context, 'Change Password');
            },
          ),

          const SizedBox(height: 24),

          _buildSectionTitle('App Settings'),

          _buildSettingsTile(
            context,
            icon: Icons.notifications_none,
            title: 'Notifications',
            subtitle: 'Manage your notification preferences',
            onTap: () {
              _showComingSoon(context, 'Notifications');
            },
          ),

          _buildSettingsTile(
            context,
            icon: Icons.language,
            title: 'Language',
            subtitle: 'Choose your preferred language',
            onTap: () {
              _showComingSoon(context, 'Language');
            },
          ),

          const SizedBox(height: 24),

          _buildSectionTitle('Support & Information'),

          _buildSettingsTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'Read our privacy policy',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PrivacyPolicyScreen(),
                ),
              );
            },
          ),

          // _buildSettingsTile(
          //   context,
          //   icon: Icons.description_outlined,
          //   title: 'Terms & Conditions',
          //   subtitle: 'View terms and conditions',
          //   onTap: () {
          //     // Navigate to Terms & Conditions
          //   },
          // ),

          _buildSettingsTile(
            context,
            icon: Icons.support_agent_outlined,
            title: 'Contact Support',
            subtitle: 'Get help from QXL Academy',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ContactUsPage
                  (),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          _buildSectionTitle('Account Actions'),

          _buildSettingsTile(
            context,
            icon: Icons.delete_outline,
            title: 'Delete Account',
            subtitle: 'Permanently delete your account',
            iconColor: Colors.red,
            titleColor: Colors.red,
            onTap: () {
              AccountActions.showDeactivateDialog(context, ref);
            },
          ),

          _buildSettingsTile(
            context,
            icon: Icons.logout,
            title: 'Logout',
            subtitle: 'Sign out of this account',
            iconColor: Colors.red,
            titleColor: Colors.red,
            onTap: () {
              AccountActions.confirmLogout(context: context, ref: ref);
            },
          ),

          const SizedBox(height: 32),

          Center(
            child: Column(
              children: [
                Text(
                  'QXL Madrasa',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Powered by QXL Academy LLP',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 4,
        bottom: 8,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
    Color? titleColor,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        leading: Icon(
          icon,
          color: iconColor ??
              Theme.of(context).colorScheme.primary,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: titleColor,
          ),
        ),
        subtitle: Text(subtitle,style: TextStyle(fontSize: 14),),
        trailing: const Icon(
          Icons.chevron_right,
          size: 20,
        ),
        onTap: onTap,
      ),
    );
  }

 

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                // TODO:
                // Call your logout function here.
              },
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}



