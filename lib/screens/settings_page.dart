import 'package:flutter/material.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';

class SettingsPage extends StatefulWidget {
  final LanguageService languageService;

  const SettingsPage({super.key, required this.languageService});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedLanguage = 'fr';

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.languageService.currentLanguage;
  }

  Future<void> _changeLanguage(String languageCode) async {
    await widget.languageService.setLanguage(languageCode);
    setState(() => _selectedLanguage = languageCode);
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = _selectedLanguage == 'ar';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.languageService.translate(widget.languageService.settings)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.settings, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.languageService.translate(widget.languageService.appTitle),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Version 1.0.0',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.languageService.translate(widget.languageService.language),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _LanguageOption(
                    title: widget.languageService.translate(widget.languageService.french),
                    subtitle: 'Français',
                    languageCode: 'fr',
                    isSelected: _selectedLanguage == 'fr',
                    onTap: () => _changeLanguage('fr'),
                  ),
                  const SizedBox(height: 12),
                  _LanguageOption(
                    title: widget.languageService.translate(widget.languageService.arabic),
                    subtitle: 'العربية',
                    languageCode: 'ar',
                    isSelected: _selectedLanguage == 'ar',
                    onTap: () => _changeLanguage('ar'),
                  ),
                  const SizedBox(height: 12),
                  _LanguageOption(
                    title: widget.languageService.translate(widget.languageService.wolof),
                    subtitle: 'Wolof',
                    languageCode: 'wo',
                    isSelected: _selectedLanguage == 'wo',
                    onTap: () => _changeLanguage('wo'),
                  ),
                  const SizedBox(height: 12),
                  _LanguageOption(
                    title: widget.languageService.translate(widget.languageService.english),
                    subtitle: 'English',
                    languageCode: 'en',
                    isSelected: _selectedLanguage == 'en',
                    onTap: () => _changeLanguage('en'),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    isRtl ? 'حول' : _selectedLanguage == 'wo' ? 'Ci' : _selectedLanguage == 'en' ? 'About' : 'À propos',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.mosque,
                    title: widget.languageService.translate(widget.languageService.appTitle),
                    content: isRtl
                        ? 'تطبيق مخصص لاكتشاف المسجد الكبير بتيفوان وتعاليم الشيخ أحمد التيجاني.'
                        : _selectedLanguage == 'wo'
                        ? 'App bu nekk ci gis Masjid bu Mag bu Tivaouane ak jàngu Seex Axmed Tijaani.'
                        : _selectedLanguage == 'en'
                        ? 'An application dedicated to discovering the Grand Mosque of Tivaouane and the teachings of Sheikh Ahmed Tidiane.'
                        : 'Une application dédiée à la découverte de la Grande Mosquée de Tivaouane et aux enseignements du Cheikh Ahmed Tidiane.',
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.info_outline,
                    title: isRtl ? 'الميزات' : _selectedLanguage == 'wo' ? 'Ay jëf' : _selectedLanguage == 'en' ? 'Features' : 'Fonctionnalités',
                    content: isRtl
                        ? '• جولة افتراضية\n• الموقع والاتجاهات\n• مساعد ذكي\n• التبرعات\n• الفعاليات'
                        : _selectedLanguage == 'wo'
                        ? '• Wone bu mel\n• Barab ak yoon\n• Ndimbël bu xam\n• Dimbal\n• Liggéey yi'
                        : _selectedLanguage == 'en'
                        ? '• Virtual tour\n• Location & directions\n• Smart assistant\n• Donations\n• Events'
                        : '• Visite virtuelle\n• Localisation et directions\n• Assistant intelligent\n• Dons\n• Événements',
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String languageCode;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.title,
    required this.subtitle,
    required this.languageCode,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Theme.of(context).dividerColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  _getLanguageEmoji(languageCode),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isSelected ? AppColors.primary : null,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.primary, size: 24)
            else
              Icon(Icons.circle_outlined, color: Theme.of(context).dividerColor, size: 24),
          ],
        ),
      ),
    );
  }

  String _getLanguageEmoji(String code) {
    switch (code) {
      case 'fr':
        return '🇫🇷';
      case 'ar':
        return '🇸🇦';
      case 'wo':
        return '🇸🇳';
      case 'en':
        return '🇬🇧';
      default:
        return '🌐';
    }
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
