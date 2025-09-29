import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _autoSprayEnabled = false;
  double _sprayThreshold = 60.0;
  final String _selectedTheme = 'light';

  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'select_language'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            _buildLanguageOption('🇬🇧', 'English', const Locale('en')),
            _buildLanguageOption('🇮🇳', 'हिंदी', const Locale('hi')),
            _buildLanguageOption('🇮🇳', 'मराठी', const Locale('mr')),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String flag, String language, Locale locale) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Text(flag, style: const TextStyle(fontSize: 32)),
        title: Text(
          language,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        onTap: () {
          context.setLocale(locale);
          Navigator.pop(context);
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: Theme.of(context).colorScheme.surface,
      ),
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing,
      onTap: onTap,
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('about_app'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${'app_version'.tr()}: 1.0.0'),
            const SizedBox(height: 8),
            Text('${'developed_by'.tr()}: Smart Farm Solutions'),
            const SizedBox(height: 8),
            Text('${'contact'.tr()}: support@smartfarm.com'),
            const SizedBox(height: 16),
            Text('app_description'.tr()),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('close'.tr()),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('logout'.tr()),
        content: Text('logout_confirmation'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr()),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<AuthService>(context, listen: false).logout();
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text('logout'.tr()),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr()),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // User Profile Section
              _buildSettingsSection(
                title: 'profile'.tr(),
                children: [
                  _buildSettingItem(
                    icon: Icons.person,
                    title: authService.currentUser ?? 'Guest User',
                    subtitle: 'farmer_profile'.tr(),
                  ),
                ],
              ),

              // App Preferences
              _buildSettingsSection(
                title: 'preferences'.tr(),
                children: [
                  _buildSettingItem(
                    icon: Icons.language,
                    title: 'language'.tr(),
                    subtitle: 'change_app_language'.tr(),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: _showLanguageSelector,
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.notifications,
                    title: 'notifications'.tr(),
                    subtitle: 'receive_infection_alerts'.tr(),
                    trailing: Switch(
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              // Spray Settings
              _buildSettingsSection(
                title: 'spray_settings'.tr(),
                children: [
                  _buildSettingItem(
                    icon: Icons.smart_toy,
                    title: 'auto_spray'.tr(),
                    subtitle: 'enable_automatic_spraying'.tr(),
                    trailing: Switch(
                      value: _autoSprayEnabled,
                      onChanged: (value) {
                        setState(() {
                          _autoSprayEnabled = value;
                        });
                      },
                    ),
                  ),
                  
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.tune,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    title: Text('spray_threshold'.tr()),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('infection_level_trigger'.tr()),
                        const SizedBox(height: 8),
                        Slider(
                          value: _sprayThreshold,
                          min: 0,
                          max: 100,
                          divisions: 10,
                          label: '${_sprayThreshold.round()}%',
                          onChanged: (value) {
                            setState(() {
                              _sprayThreshold = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Support & Info
              _buildSettingsSection(
                title: 'support_info'.tr(),
                children: [
                  _buildSettingItem(
                    icon: Icons.help,
                    title: 'help_tutorial'.tr(),
                    subtitle: 'learn_how_to_use'.tr(),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('tutorial_coming_soon'.tr())),
                      );
                    },
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.info,
                    title: 'about'.tr(),
                    subtitle: 'app_information'.tr(),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: _showAboutDialog,
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.privacy_tip,
                    title: 'privacy_policy'.tr(),
                    subtitle: 'data_usage_policy'.tr(),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('opening_privacy_policy'.tr())),
                      );
                    },
                  ),
                ],
              ),

              // Account Actions
              _buildSettingsSection(
                title: 'account'.tr(),
                children: [
                  _buildSettingItem(
                    icon: Icons.logout,
                    title: 'logout'.tr(),
                    subtitle: 'sign_out_account'.tr(),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: _logout,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // App Version
              Text(
                '${'app_version'.tr()} 1.0.0',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}