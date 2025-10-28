import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tivaouane_vision/models/teaching.dart';

class TeachingService {
  static const String _teachingsKey = 'teachings';
  List<Teaching> _teachings = [];

  List<Teaching> get teachings => _teachings;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final teachingsJson = prefs.getString(_teachingsKey);
    
    if (teachingsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(teachingsJson);
        _teachings = decoded.map((e) => Teaching.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        _teachings = _getSampleTeachings();
        await _saveTeachings(prefs);
      }
    } else {
      _teachings = _getSampleTeachings();
      await _saveTeachings(prefs);
    }
  }

  Future<void> _saveTeachings(SharedPreferences prefs) async {
    final teachingsJson = jsonEncode(_teachings.map((e) => e.toJson()).toList());
    await prefs.setString(_teachingsKey, teachingsJson);
  }

  Teaching? getTeachingById(String id) =>
    _teachings.firstWhere((t) => t.id == id);

  List<Teaching> getTeachingsByCategory(String category) =>
    _teachings.where((t) => t.category == category).toList();

  List<String> getCategories() =>
    _teachings.map((t) => t.category).toSet().toList();

  List<Teaching> _getSampleTeachings() {
    final now = DateTime.now();
    return [
      Teaching(
        id: '1',
        titleFr: 'La Prière du Fajr',
        titleAr: 'صلاة الفجر',
        titleWo: 'Takusaan Subba',
        titleEn: 'The Fajr Prayer',
        contentFr: 'Le Cheikh Ahmed Tidiane enseignait l\'importance de la prière du Fajr, première prière de la journée. C\'est un moment béni où le croyant se connecte à Allah avant le lever du soleil. Il recommandait de se lever tôt et de prier avec concentration et humilité.',
        contentAr: 'علم الشيخ أحمد التيجاني أهمية صلاة الفجر، أول صلاة في اليوم. إنها لحظة مباركة حيث يتصل المؤمن بالله قبل شروق الشمس. أوصى بالاستيقاظ مبكرا والصلاة بتركيز وتواضع.',
        contentWo: 'Seex Axmed Tijaani dafay jàng solo takusaan subba, takusaan bu njëkk ci bés bi. Mooy benn waxtu bu am barké ci nit bu amoon koy jëme ak Yàlla ba naa degg ngoon. Dafay waajale ci toog ci suba te takusaan ak xel mu mat te tëdd.',
        contentEn: 'Sheikh Ahmed Tidiane taught the importance of the Fajr prayer, the first prayer of the day. It is a blessed moment when the believer connects with Allah before sunrise. He recommended waking up early and praying with focus and humility.',
        category: 'Prière',
        createdAt: now.subtract(const Duration(days: 100)),
        updatedAt: now.subtract(const Duration(days: 50)),
      ),
      Teaching(
        id: '2',
        titleFr: 'Le Dhikr et le Rappel d\'Allah',
        titleAr: 'الذكر وذكر الله',
        titleWo: 'Dikër ak Xas Yàlla',
        titleEn: 'Dhikr and Remembrance of Allah',
        contentFr: 'Le dhikr, ou rappel d\'Allah, est central dans l\'enseignement Tidiane. Le Cheikh recommandait de réciter les formules sacrées quotidiennement: La ilaha illa Allah (Il n\'y a de dieu qu\'Allah) et les prières sur le Prophète. Cette pratique purifie le cœur et rapproche de Dieu.',
        contentAr: 'الذكر، أو ذكر الله، أمر مركزي في التعليم التيجاني. أوصى الشيخ بتلاوة الصيغ المقدسة يوميا: لا إله إلا الله والصلاة على النبي. هذه الممارسة تطهر القلب وتقرب من الله.',
        contentWo: 'Dikër, walla xas Yàlla, dafa solo ci jàngu Tijaani. Seex bi dafay waajale ci jàng ay baat yu santa bés bu bees: La ilaha illa Allah te takusaan Profeet bi. Liggéey bii dafay seet xol te dóór ak Yàlla.',
        contentEn: 'Dhikr, or remembrance of Allah, is central to Tidiane teaching. The Sheikh recommended reciting the sacred formulas daily: La ilaha illa Allah (There is no god but Allah) and prayers upon the Prophet. This practice purifies the heart and brings closer to God.',
        category: 'Spiritualité',
        createdAt: now.subtract(const Duration(days: 90)),
        updatedAt: now.subtract(const Duration(days: 45)),
      ),
      Teaching(
        id: '3',
        titleFr: 'L\'Amour du Prophète Muhammad',
        titleAr: 'حب النبي محمد',
        titleWo: 'Bëgg Profeet Muhammad',
        titleEn: 'Love of Prophet Muhammad',
        contentFr: 'Le Cheikh Ahmed Tidiane enseignait que l\'amour du Prophète Muhammad (PSL) est essentiel à la foi. Il encourageait à étudier sa vie, suivre ses enseignements et envoyer des bénédictions sur lui régulièrement. L\'amour du Prophète nous guide vers Allah.',
        contentAr: 'علم الشيخ أحمد التيجاني أن حب النبي محمد (صلى الله عليه وسلم) ضروري للإيمان. شجع على دراسة حياته واتباع تعاليمه وإرسال البركات عليه بانتظام. حب النبي يرشدنا إلى الله.',
        contentWo: 'Seex Axmed Tijaani dafay jàng ne bëgg Profeet Muhammad (PSL) dafa solo ci yéeme. Dafay yég ci jàng yoon mu, ñu suqul ay jàng te yónnë ay barké ci moom bés bu bees. Bëgg Profeet bi dafa wone ñu ne nanu jëme ak Yàlla.',
        contentEn: 'Sheikh Ahmed Tidiane taught that love of Prophet Muhammad (PBUH) is essential to faith. He encouraged studying his life, following his teachings and sending blessings upon him regularly. Love of the Prophet guides us to Allah.',
        category: 'Foi',
        createdAt: now.subtract(const Duration(days: 85)),
        updatedAt: now.subtract(const Duration(days: 40)),
      ),
      Teaching(
        id: '4',
        titleFr: 'La Patience et la Persévérance',
        titleAr: 'الصبر والمثابرة',
        titleWo: 'Mbuñ ak Këf',
        titleEn: 'Patience and Perseverance',
        contentFr: 'Le Cheikh enseignait la vertu de la patience (sabr) face aux épreuves de la vie. Il disait que les difficultés sont des tests d\'Allah pour renforcer notre foi. La persévérance dans la prière et le dhikr apporte la paix intérieure et la réussite.',
        contentAr: 'علم الشيخ فضيلة الصبر في مواجهة تجارب الحياة. قال إن الصعوبات هي اختبارات من الله لتعزيز إيماننا. المثابرة في الصلاة والذكر تجلب السلام الداخلي والنجاح.',
        contentWo: 'Seex bi dafay jàng jom mbuñ (sabr) ci eumbeul yuy ndaw ci dunya bi. Dafay wax ne wonu yi moy test bu Yàlla ci yég ñu ñu yéeme. Këf ci takusaan ak dikër dafay jox jam ci biir te réew.',
        contentEn: 'The Sheikh taught the virtue of patience (sabr) in the face of life\'s trials. He said that difficulties are tests from Allah to strengthen our faith. Perseverance in prayer and dhikr brings inner peace and success.',
        category: 'Sagesse',
        createdAt: now.subtract(const Duration(days: 80)),
        updatedAt: now.subtract(const Duration(days: 35)),
      ),
      Teaching(
        id: '5',
        titleFr: 'La Charité et la Générosité',
        titleAr: 'الصدقة والكرم',
        titleWo: 'Wèccële ak Jom',
        titleEn: 'Charity and Generosity',
        contentFr: 'Le Cheikh Ahmed Tidiane encourageait fortement la charité (sadaqa) et la générosité envers les nécessiteux. Il enseignait que donner aux autres purifie notre richesse et augmente nos bénédictions. Même un petit don fait avec sincérité est précieux devant Allah.',
        contentAr: 'شجع الشيخ أحمد التيجاني بقوة على الصدقة والكرم تجاه المحتاجين. علم أن العطاء للآخرين يطهر ثروتنا ويزيد بركاتنا. حتى التبرع الصغير الذي يتم بإخلاص ثمين أمام الله.',
        contentWo: 'Seex Axmed Tijaani dafay yég lu bari ci wèccële (sadaqa) ak jom ci ñi nu mujj. Dafay jàng ne jox ci ñeneen dafa seet sa alal te yokk ay barké. Waaye jox bu ndaw bu am gëna-gëna dafa am njëkk ci kaw Yàlla.',
        contentEn: 'Sheikh Ahmed Tidiane strongly encouraged charity (sadaqa) and generosity towards the needy. He taught that giving to others purifies our wealth and increases our blessings. Even a small donation made with sincerity is precious before Allah.',
        category: 'Éthique',
        createdAt: now.subtract(const Duration(days: 75)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
    ];
  }
}
