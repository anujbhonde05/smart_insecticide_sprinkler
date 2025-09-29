import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _showLanguageSelector(BuildContext context) {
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
            _buildLanguageOption(context, '🇬🇧', 'English', const Locale('en')),
            _buildLanguageOption(context, '🇮🇳', 'हिंदी', const Locale('hi')),
            _buildLanguageOption(context, '🇮🇳', 'मराठी', const Locale('mr')),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, String flag, String language, Locale locale) {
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

  Widget _buildDashboardCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
    required Color iconColor,
    String? emoji,
    Color? gradientStart,
    Color? gradientEnd,
  }) {
    return Card(
      elevation: 12,
      shadowColor: iconColor.withOpacity(0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                gradientStart ?? iconColor.withOpacity(0.1),
                gradientEnd ?? iconColor.withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Enhanced icon with emoji support
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: iconColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: emoji != null
                      ? Text(
                          emoji,
                          style: const TextStyle(fontSize: 32),
                        )
                      : Icon(
                          icon,
                          size: 32,
                          color: iconColor,
                        ),
                ),
                
                const SizedBox(height: 16),
                
                // Title with better typography
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                const SizedBox(height: 8),
                
                // Subtle indicator
                Container(
                  width: 30,
                  height: 3,
                  decoration: BoxDecoration(
                    color: iconColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.agriculture, size: 28),
            const SizedBox(width: 8),
            Text('farmer_app'.tr()),
          ],
        ),
        actions: [
          // Language toggle
          IconButton(
            onPressed: () => _showLanguageSelector(context),
            icon: const Icon(Icons.language),
            tooltip: 'change_language'.tr(),
          ),
          
          // Settings
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/settings'),
            icon: const Icon(Icons.settings),
            tooltip: 'settings'.tr(),
          ),
        ],
      ),
      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Message with enhanced design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      const Color(0xFF4CAF50),
                      const Color(0xFF8BC34A),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Farmer avatar section
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Text(
                        '🧑‍🌾',
                        style: TextStyle(fontSize: 32),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'hello'.tr()}, ${authService.currentUser ?? 'Farmer'}! 🌾',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${'welcome_back'.tr()} • ${'today'.tr()}: ${DateTime.now().day}/${DateTime.now().month}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Features Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.camera_alt,
                      title: 'disease_detection'.tr(),
                      route: '/disease-detection',
                      iconColor: const Color(0xFF4CAF50),
                      emoji: '🔬',
                      gradientStart: const Color(0xFF4CAF50).withOpacity(0.15),
                      gradientEnd: const Color(0xFF8BC34A).withOpacity(0.05),
                    ),
                    
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.water_drop,
                      title: 'spray_control'.tr(),
                      route: '/spray-control',
                      iconColor: const Color(0xFF2196F3),
                      emoji: '💧',
                      gradientStart: const Color(0xFF2196F3).withOpacity(0.15),
                      gradientEnd: const Color(0xFF03DAC6).withOpacity(0.05),
                    ),
                    
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.map,
                      title: 'infection_heatmap'.tr(),
                      route: '/heatmap',
                      iconColor: const Color(0xFFFF9800),
                      emoji: '🗺️',
                      gradientStart: const Color(0xFFFF9800).withOpacity(0.15),
                      gradientEnd: const Color(0xFFFFB300).withOpacity(0.05),
                    ),
                    
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.history,
                      title: 'infection_history'.tr(),
                      route: '/history',
                      iconColor: const Color(0xFF9C27B0),
                      emoji: '📋',
                      gradientStart: const Color(0xFF9C27B0).withOpacity(0.15),
                      gradientEnd: const Color(0xFFBA68C8).withOpacity(0.05),
                    ),
                    
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.analytics,
                      title: 'cost_reports'.tr(),
                      route: '/reports',
                      iconColor: const Color(0xFF4CAF50),
                      emoji: '📊',
                      gradientStart: const Color(0xFF4CAF50).withOpacity(0.15),
                      gradientEnd: const Color(0xFF66BB6A).withOpacity(0.05),
                    ),
                    
                    _buildDashboardCard(
                      context: context,
                      icon: Icons.settings,
                      title: 'settings'.tr(),
                      route: '/settings',
                      iconColor: const Color(0xFF607D8B),
                      emoji: '⚙️',
                      gradientStart: const Color(0xFF607D8B).withOpacity(0.15),
                      gradientEnd: const Color(0xFF78909C).withOpacity(0.05),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}