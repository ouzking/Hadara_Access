import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tivaouane_vision/models/event.dart';

class EventService {
  static const String _eventsKey = 'events';
  List<Event> _events = [];

  List<Event> get events => _events;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final eventsJson = prefs.getString(_eventsKey);
    
    if (eventsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(eventsJson);
        _events = decoded.map((e) => Event.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        _events = _getSampleEvents();
        await _saveEvents(prefs);
      }
    } else {
      _events = _getSampleEvents();
      await _saveEvents(prefs);
    }
  }

  Future<void> _saveEvents(SharedPreferences prefs) async {
    final eventsJson = jsonEncode(_events.map((e) => e.toJson()).toList());
    await prefs.setString(_eventsKey, eventsJson);
  }

  Future<void> addEvent(Event event) async {
    _events.add(event);
    final prefs = await SharedPreferences.getInstance();
    await _saveEvents(prefs);
  }

  Future<void> updateEvent(Event event) async {
    final index = _events.indexWhere((e) => e.id == event.id);
    if (index != -1) {
      _events[index] = event;
      final prefs = await SharedPreferences.getInstance();
      await _saveEvents(prefs);
    }
  }

  Event? getEventById(String id) => _events.firstWhere((e) => e.id == id);

  List<Event> getUpcomingEvents() {
    final now = DateTime.now();
    return _events.where((e) => e.eventDate.isAfter(now) && e.isActive).toList()
      ..sort((a, b) => a.eventDate.compareTo(b.eventDate));
  }

  List<Event> _getSampleEvents() {
    final now = DateTime.now();
    return [
      Event(
        id: '1',
        titleFr: 'Gamou Annuel 2024',
        titleAr: 'المولد السنوي 2024',
        titleWo: 'Gamou bu Bes gu Bees 2024',
        titleEn: 'Annual Gamou 2024',
        descriptionFr: 'Célébration annuelle du Gamou avec des conférences religieuses, des récitations coraniques et des prières collectives. Un moment de spiritualité et de communion.',
        descriptionAr: 'احتفال المولد السنوي مع محاضرات دينية وتلاوات قرآنية وصلوات جماعية. لحظة من الروحانية والشركة.',
        descriptionWo: 'Nawet bu bes bu bees bu Gamou ak konferaas yu yéeme, jàngale Koran ak takusaan yu gudd. Benn waxtu spiritualité ak ñoom.',
        descriptionEn: 'Annual Gamou celebration with religious conferences, Quranic recitations and collective prayers. A moment of spirituality and communion.',
        eventDate: now.add(const Duration(days: 45)),
        location: 'Grande Mosquée de Tivaouane',
        maxParticipants: 10000,
        currentParticipants: 3456,
        createdAt: now.subtract(const Duration(days: 90)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      Event(
        id: '2',
        titleFr: 'Journée Portes Ouvertes',
        titleAr: 'يوم الأبواب المفتوحة',
        titleWo: 'Bés bu Ubbi Bunt',
        titleEn: 'Open House Day',
        descriptionFr: 'Venez découvrir la mosquée, son histoire et son architecture. Visites guidées, expositions et rencontres avec les érudits.',
        descriptionAr: 'تعال لاكتشاف المسجد وتاريخه وعمارته. جولات مرشدة ومعارض ولقاءات مع العلماء.',
        descriptionWo: 'Ñëw ci seet masjid bi, tarixu mbind ak ni mu sos. Wone yu am guide, yaatug ak rëydikaayu ak boroom xam-xam.',
        descriptionEn: 'Come discover the mosque, its history and architecture. Guided tours, exhibitions and meetings with scholars.',
        eventDate: now.add(const Duration(days: 15)),
        location: 'Grande Mosquée de Tivaouane',
        maxParticipants: 500,
        currentParticipants: 178,
        createdAt: now.subtract(const Duration(days: 30)),
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
      Event(
        id: '3',
        titleFr: 'Conférence sur le Soufisme',
        titleAr: 'مؤتمر عن التصوف',
        titleWo: 'Konferaas ci Tasawuf',
        titleEn: 'Conference on Sufism',
        descriptionFr: 'Conférence sur les enseignements du Cheikh Ahmed Tidiane et la voie Tidjanite. Avec des érudits reconnus.',
        descriptionAr: 'مؤتمر حول تعاليم الشيخ أحمد التيجاني والطريقة التيجانية. مع علماء معروفين.',
        descriptionWo: 'Konferaas ci jàngu Seex Axmed Tijaani ak yoon Tijaaniyya. Ak boroom xam-xam yu gëm.',
        descriptionEn: 'Conference on the teachings of Sheikh Ahmed Tidiane and the Tidjaniyya path. With renowned scholars.',
        eventDate: now.add(const Duration(days: 30)),
        location: 'Salle de conférence',
        maxParticipants: 300,
        currentParticipants: 89,
        createdAt: now.subtract(const Duration(days: 20)),
        updatedAt: now.subtract(const Duration(days: 3)),
      ),
      Event(
        id: '4',
        titleFr: 'Cours de Coran pour Enfants',
        titleAr: 'دروس القرآن للأطفال',
        titleWo: 'Jàngum Koran ci Xale yi',
        titleEn: 'Quran Classes for Children',
        descriptionFr: 'Sessions d\'apprentissage du Coran pour les enfants de 6 à 14 ans. Inscription obligatoire.',
        descriptionAr: 'دروس تعليم القرآن للأطفال من 6 إلى 14 سنة. التسجيل إلزامي.',
        descriptionWo: 'Jàngu Koran ci xale yu 6 ba 14 at. War na bind tur.',
        descriptionEn: 'Quran learning sessions for children aged 6 to 14. Registration required.',
        eventDate: now.add(const Duration(days: 7)),
        location: 'Bibliothèque de la mosquée',
        maxParticipants: 50,
        currentParticipants: 32,
        createdAt: now.subtract(const Duration(days: 14)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }
}
