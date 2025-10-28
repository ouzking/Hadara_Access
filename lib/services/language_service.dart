import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const String _languageKey = 'app_language';
  String _currentLanguage = 'fr';

  String get currentLanguage => _currentLanguage;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString(_languageKey) ?? 'fr';
  }

  Future<void> setLanguage(String languageCode) async {
    _currentLanguage = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  String translate(Map<String, String> translations) {
    return translations[_currentLanguage] ?? translations['fr'] ?? '';
  }

  Map<String, String> get appTitle => {
    'fr': 'Noor Tivaouane',
    'ar': 'نور تيفوان',
    'wo': 'Noor Tivaouane',
    'en': 'Noor Tivaouane',
  };

  Map<String, String> get home => {
    'fr': 'Accueil',
    'ar': 'الرئيسية',
    'wo': 'Accueil',
    'en': 'Home',
  };

  Map<String, String> get virtualTour => {
    'fr': 'Visite Virtuelle',
    'ar': 'جولة افتراضية',
    'wo': 'Wone bu Mel',
    'en': 'Virtual Tour',
  };

  Map<String, String> get location => {
    'fr': 'Localisation',
    'ar': 'الموقع',
    'wo': 'Barab',
    'en': 'Location',
  };

  Map<String, String> get chatbot => {
    'fr': 'Assistant',
    'ar': 'المساعد',
    'wo': 'Ndimbël',
    'en': 'Assistant',
  };

  Map<String, String> get donations => {
    'fr': 'Dons',
    'ar': 'التبرعات',
    'wo': 'Dimbali',
    'en': 'Donations',
  };

  Map<String, String> get events => {
    'fr': 'Événements',
    'ar': 'الفعاليات',
    'wo': 'Liggéeyu Jaar',
    'en': 'Events',
  };

  Map<String, String> get settings => {
    'fr': 'Paramètres',
    'ar': 'الإعدادات',
    'wo': 'Tëral',
    'en': 'Settings',
  };

  Map<String, String> get welcome => {
    'fr': 'Bienvenue à la Grande Mosquée de Tivaouane',
    'ar': 'مرحبا بكم في المسجد الكبير بتيفوان',
    'wo': 'Dalal ak Jàmm ci Masjid bu Mag bu Tivaouane',
    'en': 'Welcome to the Grand Mosque of Tivaouane',
  };

  Map<String, String> get explore => {
    'fr': 'Explorer',
    'ar': 'استكشف',
    'wo': 'Seet',
    'en': 'Explore',
  };

  Map<String, String> get donate => {
    'fr': 'Faire un don',
    'ar': 'تبرع',
    'wo': 'Dimbal',
    'en': 'Donate',
  };

  Map<String, String> get upcomingEvents => {
    'fr': 'Événements à venir',
    'ar': 'الفعاليات القادمة',
    'wo': 'Liggéey ñu daw',
    'en': 'Upcoming Events',
  };

  Map<String, String> get viewAll => {
    'fr': 'Voir tout',
    'ar': 'عرض الكل',
    'wo': 'Gis lépp',
    'en': 'View All',
  };

  Map<String, String> get language => {
    'fr': 'Langue',
    'ar': 'اللغة',
    'wo': 'Làkk',
    'en': 'Language',
  };

  Map<String, String> get french => {
    'fr': 'Français',
    'ar': 'الفرنسية',
    'wo': 'Farañse',
    'en': 'French',
  };

  Map<String, String> get arabic => {
    'fr': 'Arabe',
    'ar': 'العربية',
    'wo': 'Arab',
    'en': 'Arabic',
  };

  Map<String, String> get wolof => {
    'fr': 'Wolof',
    'ar': 'الولوف',
    'wo': 'Wolof',
    'en': 'Wolof',
  };

  Map<String, String> get english => {
    'fr': 'Anglais',
    'ar': 'الإنجليزية',
    'wo': 'Angle',
    'en': 'English',
  };

  Map<String, String> get send => {
    'fr': 'Envoyer',
    'ar': 'إرسال',
    'wo': 'Yónnë',
    'en': 'Send',
  };

  Map<String, String> get typeMessage => {
    'fr': 'Tapez votre message...',
    'ar': 'اكتب رسالتك...',
    'wo': 'Bind sa bataaxal...',
    'en': 'Type your message...',
  };

  Map<String, String> get getDirections => {
    'fr': 'Obtenir l\'itinéraire',
    'ar': 'احصل على الاتجاهات',
    'wo': 'Am yoon bu mat',
    'en': 'Get Directions',
  };

  Map<String, String> get donationTypes => {
    'fr': 'Type de don',
    'ar': 'نوع التبرع',
    'wo': 'Kawu Dimbal',
    'en': 'Donation Type',
  };

  Map<String, String> get amount => {
    'fr': 'Montant',
    'ar': 'المبلغ',
    'wo': 'Njëkk',
    'en': 'Amount',
  };

  Map<String, String> get message => {
    'fr': 'Message (optionnel)',
    'ar': 'رسالة (اختياري)',
    'wo': 'Bataaxal (wërsëg)',
    'en': 'Message (optional)',
  };

  Map<String, String> get submit => {
    'fr': 'Soumettre',
    'ar': 'إرسال',
    'wo': 'Yónnë',
    'en': 'Submit',
  };

  Map<String, String> get participants => {
    'fr': 'Participants',
    'ar': 'المشاركون',
    'wo': 'Doom',
    'en': 'Participants',
  };

  Map<String, String> get eventDetails => {
    'fr': 'Détails de l\'événement',
    'ar': 'تفاصيل الحدث',
    'wo': 'Xibaar yu liggéey',
    'en': 'Event Details',
  };

  Map<String, String> get register => {
    'fr': 'S\'inscrire',
    'ar': 'سجل',
    'wo': 'Bind sa tur',
    'en': 'Register',
  };
}
