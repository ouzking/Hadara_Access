import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tivaouane_vision/models/chat_message.dart';
import 'package:tivaouane_vision/services/teaching_service.dart';

class ChatService {
  static const String _messagesKey = 'chat_messages';
  List<ChatMessage> _messages = [];
  final TeachingService _teachingService;

  ChatService(this._teachingService);

  List<ChatMessage> get messages => _messages;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final messagesJson = prefs.getString(_messagesKey);
    
    if (messagesJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(messagesJson);
        _messages = decoded.map((e) => ChatMessage.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        _messages = _getWelcomeMessage();
        await _saveMessages(prefs);
      }
    } else {
      _messages = _getWelcomeMessage();
      await _saveMessages(prefs);
    }
  }

  Future<void> _saveMessages(SharedPreferences prefs) async {
    final messagesJson = jsonEncode(_messages.map((e) => e.toJson()).toList());
    await prefs.setString(_messagesKey, messagesJson);
  }

  Future<void> sendMessage(String content, String language) async {
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUserMessage: true,
      timestamp: DateTime.now(),
    );
    
    _messages.add(userMessage);
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    final botResponse = _generateResponse(content.toLowerCase(), language);
    final botMessage = ChatMessage(
      id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
      content: botResponse,
      isUserMessage: false,
      timestamp: DateTime.now(),
    );
    
    _messages.add(botMessage);
    
    final prefs = await SharedPreferences.getInstance();
    await _saveMessages(prefs);
  }

  String _generateResponse(String userMessage, String language) {
    final responses = {
      'fr': {
        'default': 'Je suis là pour vous aider à découvrir la Grande Mosquée de Tivaouane et les enseignements du Cheikh Ahmed Tidiane. N\'hésitez pas à me poser des questions sur l\'histoire, les événements ou les enseignements.',
        'histoire': 'La Grande Mosquée de Tivaouane a été construite au début du 20ème siècle. Elle est le centre spirituel de la confrérie Tidjaniyya au Sénégal, fondée par Cheikh Ahmed Tidiane Cherif.',
        'horaires': 'La mosquée est ouverte tous les jours pour les cinq prières quotidiennes. Les horaires varient selon les saisons. Pour les visites touristiques, préférez les heures entre le Dhuhr et le Asr.',
        'visite': 'Pour visiter la mosquée, utilisez notre fonction de visite virtuelle dans l\'application. Vous pouvez explorer tous les espaces sans vous déplacer.',
        'don': 'Vous pouvez faire un don via l\'onglet "Dons" de l\'application. Plusieurs types de contributions sont disponibles : mosquée, éducation, événements, entretien.',
        'event': 'Consultez l\'onglet "Événements" pour voir tous les événements à venir. Le prochain grand événement est le Gamou annuel.',
      },
      'ar': {
        'default': 'أنا هنا لمساعدتك في اكتشاف المسجد الكبير بتيفوان وتعاليم الشيخ أحمد التيجاني. لا تتردد في طرح الأسئلة حول التاريخ والأحداث أو التعاليم.',
        'histoire': 'تم بناء المسجد الكبير بتيفوان في أوائل القرن العشرين. وهو المركز الروحي للطريقة التيجانية في السنغال، التي أسسها الشيخ أحمد التيجاني الشريف.',
        'horaires': 'المسجد مفتوح كل يوم للصلوات الخمس اليومية. تختلف الأوقات حسب المواسم. للزيارات السياحية، يفضل الساعات بين الظهر والعصر.',
        'visite': 'لزيارة المسجد، استخدم وظيفة الجولة الافتراضية في التطبيق. يمكنك استكشاف جميع المساحات دون التنقل.',
        'don': 'يمكنك التبرع عبر علامة التبويب "التبرعات" في التطبيق. تتوفر عدة أنواع من المساهمات: المسجد والتعليم والفعاليات والصيانة.',
        'event': 'راجع علامة التبويب "الفعاليات" لرؤية جميع الأحداث القادمة. الحدث الكبير القادم هو المولد السنوي.',
      },
      'wo': {
        'default': 'Maa ngi fi ci wëral la ci gis Masjid bu Mag bu Tivaouane ak jàngu Seex Axmed Tijaani. Laaj bul noppalu ci laaj ay lakk ci tarix, liggéey yi walla jàngu yi.',
        'histoire': 'Masjid bu Mag bu Tivaouane dafay sos ci ayuub ñaari téeméer ci 20ème siècle. Mooy njëkk barké Tidjaniyya ci Senegaal, bu Seex Axmed Tijaani Sherif soppee.',
        'horaires': 'Masjid bi dafay ubbi bés bu bees ci takusaan juróom ñaar ci bés. Waxtu yi dañuy soppi lu ne li saison. Ci wone yi turist, mat na waxtu bu nekk ci digal Dhuhr ak Asr.',
        'visite': 'Ci wone masjid bi, jëfandikoo wone bu mel ci app bi. Mën nga seet barké yi lépp bul dem.',
        'don': 'Mën nga dimbal ci onglet "Dimbali" ci app bi. Bari kawu dimbal la: masjid, jàngaleeku, liggéey, soppi.',
        'event': 'Xoolee onglet "Liggéey yi" ci gis liggéey yi daw. Liggéey bu mag bu ñëw mooy Gamou bu bes gu bees.',
      },
      'en': {
        'default': 'I am here to help you discover the Grand Mosque of Tivaouane and the teachings of Sheikh Ahmed Tidiane. Feel free to ask questions about history, events or teachings.',
        'histoire': 'The Grand Mosque of Tivaouane was built in the early 20th century. It is the spiritual center of the Tidjaniyya brotherhood in Senegal, founded by Sheikh Ahmed Tidiane Cherif.',
        'horaires': 'The mosque is open every day for the five daily prayers. Hours vary by season. For tourist visits, prefer the hours between Dhuhr and Asr.',
        'visite': 'To visit the mosque, use our virtual tour feature in the app. You can explore all spaces without moving.',
        'don': 'You can donate via the "Donations" tab in the app. Several types of contributions are available: mosque, education, events, maintenance.',
        'event': 'Check the "Events" tab to see all upcoming events. The next big event is the annual Gamou.',
      },
    };

    final langResponses = responses[language] ?? responses['fr']!;

    if (userMessage.contains('histoire') || userMessage.contains('history') || userMessage.contains('tarix')) {
      return langResponses['histoire']!;
    } else if (userMessage.contains('horaire') || userMessage.contains('time') || userMessage.contains('waxtu')) {
      return langResponses['horaires']!;
    } else if (userMessage.contains('visite') || userMessage.contains('visit') || userMessage.contains('tour') || userMessage.contains('wone')) {
      return langResponses['visite']!;
    } else if (userMessage.contains('don') || userMessage.contains('donation') || userMessage.contains('dimbal')) {
      return langResponses['don']!;
    } else if (userMessage.contains('event') || userMessage.contains('événement') || userMessage.contains('liggéey')) {
      return langResponses['event']!;
    } else if (userMessage.contains('teaching') || userMessage.contains('enseignement') || userMessage.contains('jàngu')) {
      final teachings = _teachingService.teachings;
      if (teachings.isNotEmpty) {
        final teaching = teachings.first;
        return language == 'fr' ? teaching.contentFr :
               language == 'ar' ? teaching.contentAr :
               language == 'wo' ? teaching.contentWo :
               teaching.contentEn;
      }
      return langResponses['default']!;
    }

    return langResponses['default']!;
  }

  List<ChatMessage> _getWelcomeMessage() => [
    ChatMessage(
      id: '0',
      content: 'Assalamu alaikum! Bienvenue dans votre assistant spirituel. Je suis là pour répondre à vos questions sur la Grande Mosquée de Tivaouane et les enseignements du Cheikh Ahmed Tidiane.',
      isUserMessage: false,
      timestamp: DateTime.now(),
    ),
  ];

  Future<void> clearHistory() async {
    _messages = _getWelcomeMessage();
    final prefs = await SharedPreferences.getInstance();
    await _saveMessages(prefs);
  }
}
