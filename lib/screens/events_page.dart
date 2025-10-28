import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tivaouane_vision/theme.dart';
import 'package:tivaouane_vision/services/language_service.dart';
import 'package:tivaouane_vision/services/event_service.dart';
import 'package:tivaouane_vision/models/event.dart';

class EventsPage extends StatefulWidget {
  final LanguageService languageService;

  const EventsPage({super.key, required this.languageService});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  final EventService _eventService = EventService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initService();
  }

  Future<void> _initService() async {
    await _eventService.init();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final upcomingEvents = _eventService.getUpcomingEvents();
    final isRtl = widget.languageService.currentLanguage == 'ar';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 120,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  widget.languageService.translate(widget.languageService.events),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.accent, AppColors.primary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
            if (upcomingEvents.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy, size: 64, color: AppColors.lightTextSecondary),
                      const SizedBox(height: 16),
                      Text(
                        isRtl
                            ? 'لا توجد أحداث قادمة'
                            : widget.languageService.currentLanguage == 'wo'
                            ? 'Amoul liggéey ñu daw'
                            : widget.languageService.currentLanguage == 'en'
                            ? 'No upcoming events'
                            : 'Aucun événement à venir',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final event = upcomingEvents[index];
                      return _EventCard(
                        event: event,
                        languageService: widget.languageService,
                        onTap: () => _showEventDetails(event),
                      );
                    },
                    childCount: upcomingEvents.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showEventDetails(Event event) {
    final isRtl = widget.languageService.currentLanguage == 'ar';
    final title = isRtl ? event.titleAr :
                  widget.languageService.currentLanguage == 'wo' ? event.titleWo :
                  widget.languageService.currentLanguage == 'en' ? event.titleEn :
                  event.titleFr;
    final description = isRtl ? event.descriptionAr :
                        widget.languageService.currentLanguage == 'wo' ? event.descriptionWo :
                        widget.languageService.currentLanguage == 'en' ? event.descriptionEn :
                        event.descriptionFr;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(event.imageUrl ?? 'https://picsum.photos/800/400?random=${event.id}'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    _DetailRow(
                      icon: Icons.calendar_today,
                      text: DateFormat('EEEE d MMMM y', 'fr_FR').format(event.eventDate),
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.location_on,
                      text: event.location,
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      icon: Icons.people,
                      text: '${event.currentParticipants}/${event.maxParticipants} ${widget.languageService.translate(widget.languageService.participants)}',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isRtl
                                    ? 'تم التسجيل بنجاح!'
                                    : widget.languageService.currentLanguage == 'wo'
                                    ? 'Bind na ci'
                                    : widget.languageService.currentLanguage == 'en'
                                    ? 'Successfully registered!'
                                    : 'Inscription réussie!',
                              ),
                              backgroundColor: AppColors.success,
                            ),
                          );
                        },
                        child: Text(widget.languageService.translate(widget.languageService.register)),
                      ),
                    ),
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

class _EventCard extends StatelessWidget {
  final Event event;
  final LanguageService languageService;
  final VoidCallback onTap;

  const _EventCard({
    required this.event,
    required this.languageService,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = languageService.currentLanguage == 'ar';
    final title = isRtl ? event.titleAr :
                  languageService.currentLanguage == 'wo' ? event.titleWo :
                  languageService.currentLanguage == 'en' ? event.titleEn :
                  event.titleFr;
    final daysUntil = event.eventDate.difference(DateTime.now()).inDays;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    image: DecorationImage(
                      image: NetworkImage(event.imageUrl ?? 'https://picsum.photos/800/400?random=${event.id}'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isRtl
                          ? 'في $daysUntil أيام'
                          : languageService.currentLanguage == 'wo'
                          ? 'Ci $daysUntil fan'
                          : languageService.currentLanguage == 'en'
                          ? 'In $daysUntil days'
                          : 'Dans $daysUntil jours',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.location,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: event.currentParticipants / event.maxParticipants,
                    backgroundColor: AppColors.lightDivider,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${event.currentParticipants}/${event.maxParticipants} ${languageService.translate(languageService.participants)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
