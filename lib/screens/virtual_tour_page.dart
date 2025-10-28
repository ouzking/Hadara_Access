import 'package:flutter/material.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';
import 'package:tivaouane_vision/services/virtual_tour_service.dart';

class VirtualTourPage extends StatefulWidget {
  final LanguageService languageService;

  const VirtualTourPage({super.key, required this.languageService});

  @override
  State<VirtualTourPage> createState() => _VirtualTourPageState();
}

class _VirtualTourPageState extends State<VirtualTourPage> {
  final VirtualTourService _tourService = VirtualTourService();
  bool _isLoading = true;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _initService();
  }

  Future<void> _initService() async {
    await _tourService.init();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final spots = _tourService.getAccessibleSpots();
    if (spots.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.languageService.translate(widget.languageService.virtualTour)),
        ),
        body: const Center(child: Text('Aucun lieu disponible')),
      );
    }

    final currentSpot = spots[_currentIndex];
    final isRtl = widget.languageService.currentLanguage == 'ar';
    final name = isRtl ? currentSpot.nameAr :
                  widget.languageService.currentLanguage == 'wo' ? currentSpot.nameWo :
                  widget.languageService.currentLanguage == 'en' ? currentSpot.nameEn :
                  currentSpot.nameFr;
    final description = isRtl ? currentSpot.descriptionAr :
                        widget.languageService.currentLanguage == 'wo' ? currentSpot.descriptionWo :
                        widget.languageService.currentLanguage == 'en' ? currentSpot.descriptionEn :
                        currentSpot.descriptionFr;

    return Scaffold(
      body: SafeArea(
        child: Column(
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
                      widget.languageService.translate(widget.languageService.virtualTour),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                itemCount: spots.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  final spot = spots[index];
                  final spotName = isRtl ? spot.nameAr :
                                   widget.languageService.currentLanguage == 'wo' ? spot.nameWo :
                                   widget.languageService.currentLanguage == 'en' ? spot.nameEn :
                                   spot.nameFr;
                  final spotDescription = isRtl ? spot.descriptionAr :
                                          widget.languageService.currentLanguage == 'wo' ? spot.descriptionWo :
                                          widget.languageService.currentLanguage == 'en' ? spot.descriptionEn :
                                          spot.descriptionFr;

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Hero(
                          tag: 'tour_${spot.id}',
                          child: Container(
                            height: 400,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                              image: DecorationImage(
                                image: NetworkImage(spot.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.7),
                                  ],
                                ),
                              ),
                              alignment: Alignment.bottomLeft,
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondary,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '${index + 1}/${spots.length}',
                                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    spotName,
                                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                spotDescription,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  if (index > 0)
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () {
                                          final controller = PageController(initialPage: index - 1);
                                          setState(() => _currentIndex = index - 1);
                                        },
                                        icon: const Icon(Icons.arrow_back),
                                        label: const Text('Précédent'),
                                      ),
                                    ),
                                  if (index > 0 && index < spots.length - 1) const SizedBox(width: 12),
                                  if (index < spots.length - 1)
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          final controller = PageController(initialPage: index + 1);
                                          setState(() => _currentIndex = index + 1);
                                        },
                                        icon: const Icon(Icons.arrow_forward),
                                        label: const Text('Suivant'),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  spots.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index ? AppColors.primary : AppColors.primary.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
