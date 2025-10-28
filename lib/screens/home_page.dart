import 'package:flutter/material.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';
import 'package:tivaouane_vision/services/event_service.dart';
import 'package:tivaouane_vision/screens/virtual_tour_page.dart';
import 'package:tivaouane_vision/screens/location_page.dart';
import 'package:tivaouane_vision/screens/chatbot_page.dart';
import 'package:tivaouane_vision/screens/donations_page.dart';
import 'package:tivaouane_vision/screens/events_page.dart';
import 'package:tivaouane_vision/screens/settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LanguageService _languageService = LanguageService();
  final EventService _eventService = EventService();
  int _selectedIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    await _languageService.init();
    await _eventService.init();
    setState(() => _isLoading = false);
  }

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final pages = [
      _HomeContent(languageService: _languageService, eventService: _eventService),
      VirtualTourPage(languageService: _languageService),
      LocationPage(languageService: _languageService),
      ChatbotPage(languageService: _languageService),
      EventsPage(languageService: _languageService),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              label: _languageService.translate(_languageService.home),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.panorama_outlined),
              activeIcon: const Icon(Icons.panorama),
              label: _languageService.translate(_languageService.virtualTour),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.location_on_outlined),
              activeIcon: const Icon(Icons.location_on),
              label: _languageService.translate(_languageService.location),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.chat_outlined),
              activeIcon: const Icon(Icons.chat),
              label: _languageService.translate(_languageService.chatbot),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.event_outlined),
              activeIcon: const Icon(Icons.event),
              label: _languageService.translate(_languageService.events),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final LanguageService languageService;
  final EventService eventService;

  const _HomeContent({required this.languageService, required this.eventService});

  @override
  Widget build(BuildContext context) {
    final upcomingEvents = eventService.getUpcomingEvents().take(3).toList();
    final isRtl = languageService.currentLanguage == 'ar';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 280,
              pinned: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsPage(languageService: languageService)),
                  ).then((_) => (context as Element).markNeedsBuild()),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.primary,
                        AppColors.primaryDark,
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          languageService.translate(languageService.appTitle),
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          languageService.translate(languageService.welcome),
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _QuickAccessGrid(languageService: languageService),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        languageService.translate(languageService.upcomingEvents),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EventsPage(languageService: languageService),
                          ),
                        ),
                        child: Text(languageService.translate(languageService.viewAll)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...upcomingEvents.map((event) {
                    final title = isRtl ? event.titleAr :
                                  languageService.currentLanguage == 'wo' ? event.titleWo :
                                  languageService.currentLanguage == 'en' ? event.titleEn :
                                  event.titleFr;
                    return _EventPreviewCard(
                      title: title,
                      date: event.eventDate,
                      location: event.location,
                      participants: event.currentParticipants,
                      maxParticipants: event.maxParticipants,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EventsPage(languageService: languageService),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAccessGrid extends StatelessWidget {
  final LanguageService languageService;

  const _QuickAccessGrid({required this.languageService});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        _QuickAccessCard(
          icon: Icons.panorama,
          title: languageService.translate(languageService.virtualTour),
          color: AppColors.primary,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => VirtualTourPage(languageService: languageService)),
          ),
        ),
        _QuickAccessCard(
          icon: Icons.location_on,
          title: languageService.translate(languageService.location),
          color: AppColors.accent,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LocationPage(languageService: languageService)),
          ),
        ),
        _QuickAccessCard(
          icon: Icons.chat,
          title: languageService.translate(languageService.chatbot),
          color: AppColors.secondary,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ChatbotPage(languageService: languageService)),
          ),
        ),
        _QuickAccessCard(
          icon: Icons.volunteer_activism,
          title: languageService.translate(languageService.donations),
          color: AppColors.success,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DonationsPage(languageService: languageService)),
          ),
        ),
      ],
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(color: color),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventPreviewCard extends StatelessWidget {
  final String title;
  final DateTime date;
  final String location;
  final int participants;
  final int maxParticipants;
  final VoidCallback onTap;

  const _EventPreviewCard({
    required this.title,
    required this.date,
    required this.location,
    required this.participants,
    required this.maxParticipants,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final daysUntil = date.difference(DateTime.now()).inDays;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${date.day}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      _getMonthName(date.month),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: Theme.of(context).textTheme.bodySmall?.color),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            location,
                            style: Theme.of(context).textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Dans $daysUntil jours • $participants/$maxParticipants',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin', 'Juil', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc'];
    return months[month - 1];
  }
}
