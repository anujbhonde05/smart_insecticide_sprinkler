import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  void _selectLanguage(BuildContext context, Locale locale) {
    context.setLocale(locale);
    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  Widget _buildLanguageCard(
    BuildContext context,
    String flag,
    String language,
    String nativeLanguage,
    Locale locale,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 8,
        child: InkWell(
          onTap: () => _selectLanguage(context, locale),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Text(
                  flag,
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        language,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        nativeLanguage,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 24,
                  color: Colors.grey,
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
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Header
              Icon(
                Icons.language,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              
              const SizedBox(height: 32),
              
              Text(
                'choose_your_language'.tr(),
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                'language_subtitle'.tr(),
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 48),
              
              // Language Options
              _buildLanguageCard(
                context,
                '🇬🇧',
                'English',
                'English',
                const Locale('en'),
              ),
              
              _buildLanguageCard(
                context,
                '🇮🇳',
                'Hindi',
                'हिंदी',
                const Locale('hi'),
              ),
              
              _buildLanguageCard(
                context,
                '🇮🇳',
                'Marathi',
                'मराठी',
                const Locale('mr'),
              ),
              
              const SizedBox(height: 32),
              
              // Continue Button (uses current language)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/dashboard');
                  },
                  child: Text('continue'.tr()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}