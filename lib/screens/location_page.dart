import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';

class LocationPage extends StatelessWidget {
  final LanguageService languageService;

  static const double _mosqueLatitude = 14.9553;
  static const double _mosqueLongitude = -16.8285;

  const LocationPage({super.key, required this.languageService});

  Future<void> _openMaps() async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$_mosqueLatitude,$_mosqueLongitude');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _getDirections() async {
    final url = Uri.parse('https://www.google.com/maps/dir/?api=1&destination=$_mosqueLatitude,$_mosqueLongitude');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = languageService.currentLanguage == 'ar';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        languageService.translate(languageService.location),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 300,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primary.withValues(alpha: 0.1),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        'https://picsum.photos/800/400?random=10',
                        width: double.infinity,
                        height: 300,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.location_on,
                          size: 48,
                          color: AppColors.primary,
                        ),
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
                      languageService.translate(languageService.appTitle),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tivaouane, Sénégal',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).textTheme.bodySmall?.color,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _InfoCard(
                      icon: Icons.place,
                      title: isRtl ? 'العنوان' : languageService.currentLanguage == 'wo' ? 'Barab' : languageService.currentLanguage == 'en' ? 'Address' : 'Adresse',
                      content: 'Avenue Cheikh Ahmed Tidiane Chérif\nTivaouane, Thiès\nSénégal',
                    ),
                    const SizedBox(height: 16),
                    _InfoCard(
                      icon: Icons.phone,
                      title: isRtl ? 'هاتف' : languageService.currentLanguage == 'wo' ? 'Telefon' : languageService.currentLanguage == 'en' ? 'Phone' : 'Téléphone',
                      content: '+221 33 955 10 00',
                    ),
                    const SizedBox(height: 16),
                    _InfoCard(
                      icon: Icons.access_time,
                      title: isRtl ? 'ساعات العمل' : languageService.currentLanguage == 'wo' ? 'Waxtu ubbi' : languageService.currentLanguage == 'en' ? 'Opening Hours' : 'Horaires d\'ouverture',
                      content: isRtl ? 'مفتوح كل يوم من الفجر إلى العشاء' : languageService.currentLanguage == 'wo' ? 'Ubbi bés bu bees ci subba ba ngoon' : languageService.currentLanguage == 'en' ? 'Open daily from Fajr to Isha' : 'Ouvert tous les jours du Fajr au Isha',
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _getDirections,
                        icon: const Icon(Icons.directions),
                        label: Text(languageService.translate(languageService.getDirections)),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openMaps,
                        icon: const Icon(Icons.map),
                        label: Text(isRtl ? 'فتح الخرائط' : languageService.currentLanguage == 'wo' ? 'Ubbi kart' : languageService.currentLanguage == 'en' ? 'Open Map' : 'Ouvrir la carte'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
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
          color: Theme.of(context).brightness == Brightness.light
              ? AppColors.lightDivider
              : AppColors.darkDivider,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
