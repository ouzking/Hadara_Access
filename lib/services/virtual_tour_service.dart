import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tivaouane_vision/models/virtual_tour_spot.dart';

class VirtualTourService {
  static const String _spotsKey = 'virtual_tour_spots';
  List<VirtualTourSpot> _spots = [];

  List<VirtualTourSpot> get spots => _spots;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final spotsJson = prefs.getString(_spotsKey);
    
    if (spotsJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(spotsJson);
        _spots = decoded.map((e) => VirtualTourSpot.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        _spots = _getSampleSpots();
        await _saveSpots(prefs);
      }
    } else {
      _spots = _getSampleSpots();
      await _saveSpots(prefs);
    }
  }

  Future<void> _saveSpots(SharedPreferences prefs) async {
    final spotsJson = jsonEncode(_spots.map((e) => e.toJson()).toList());
    await prefs.setString(_spotsKey, spotsJson);
  }

  VirtualTourSpot? getSpotById(String id) =>
    _spots.firstWhere((s) => s.id == id);

  List<VirtualTourSpot> getAccessibleSpots() =>
    _spots.where((s) => s.isAccessible).toList()
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

  List<VirtualTourSpot> _getSampleSpots() {
    final now = DateTime.now();
    return [
      VirtualTourSpot(
        id: '1',
        nameFr: 'Salle de Prière Principale',
        nameAr: 'قاعة الصلاة الرئيسية',
        nameWo: 'Barab Takusaan bu Mag',
        nameEn: 'Main Prayer Hall',
        descriptionFr: 'La majestueuse salle de prière peut accueillir plus de 5000 fidèles. Elle est ornée de magnifiques calligraphies arabes et de lustres imposants. L\'architecture mêle tradition islamique et influences locales sénégalaises.',
        descriptionAr: 'يمكن لقاعة الصلاة المهيبة استيعاب أكثر من 5000 مصلي. وهي مزينة بخطوط عربية رائعة وثريات مهيبة. يجمع التصميم بين التقاليد الإسلامية والتأثيرات المحلية السنغالية.',
        descriptionWo: 'Barab takusaan bu rééy mën na teg 5000 ci nit ñi takusaan. Am na ay bind yu rafet yu arabi ak ay lumière yu mag. Ni mu sos dëkkalëm ay jëf yu yéeme ak ay jëf yu Senegaal.',
        descriptionEn: 'The majestic prayer hall can accommodate more than 5000 worshippers. It is adorned with magnificent Arabic calligraphy and imposing chandeliers. The architecture blends Islamic tradition with local Senegalese influences.',
        imageUrl: 'https://picsum.photos/800/600?random=1',
        orderIndex: 1,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
      VirtualTourSpot(
        id: '2',
        nameFr: 'Le Minaret',
        nameAr: 'المئذنة',
        nameWo: 'Njaay',
        nameEn: 'The Minaret',
        descriptionFr: 'Le minaret de 65 mètres de hauteur domine le paysage de Tivaouane. Construit dans un style mauresque élégant, il symbolise l\'appel à la prière et la présence spirituelle de la mosquée.',
        descriptionAr: 'تهيمن مئذنة يبلغ ارتفاعها 65 مترا على مشهد تيفوان. بنيت على طراز موريسكي أنيق، ترمز إلى الدعوة إلى الصلاة والحضور الروحي للمسجد.',
        descriptionWo: 'Njaay bi gën 65 meetër ci kanam dafa gën di gaaw Tivaouane. Mu sos ci yoon bu moor bu rafet, dafa melni woy ci takusaan ak barké masjid bi.',
        descriptionEn: 'The 65-meter-high minaret dominates the Tivaouane landscape. Built in an elegant Moorish style, it symbolizes the call to prayer and the spiritual presence of the mosque.',
        imageUrl: 'https://picsum.photos/800/600?random=2',
        orderIndex: 2,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
      VirtualTourSpot(
        id: '3',
        nameFr: 'La Cour Intérieure',
        nameAr: 'الفناء الداخلي',
        nameWo: 'Gàllé bi',
        nameEn: 'The Inner Courtyard',
        descriptionFr: 'La spacieuse cour intérieure offre un havre de paix avec ses jardins verdoyants et sa fontaine centrale. C\'est un lieu de méditation et de repos pour les fidèles.',
        descriptionAr: 'يوفر الفناء الداخلي الواسع ملاذا للسلام مع حدائقه الخضراء ونافورته المركزية. إنه مكان للتأمل والراحة للمؤمنين.',
        descriptionWo: 'Gàllé bu mag bi am na jam ak ay wër yu ñuul ak sa fontaine bu njëkk. Dafa nekk barab méditation ak weex ci nit ñi takusaan.',
        descriptionEn: 'The spacious inner courtyard offers a haven of peace with its lush gardens and central fountain. It is a place of meditation and rest for the faithful.',
        imageUrl: 'https://picsum.photos/800/600?random=3',
        orderIndex: 3,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
      VirtualTourSpot(
        id: '4',
        nameFr: 'La Bibliothèque',
        nameAr: 'المكتبة',
        nameWo: 'Bibliothèque bi',
        nameEn: 'The Library',
        descriptionFr: 'La bibliothèque abrite une riche collection de manuscrits islamiques anciens, de livres religieux et d\'œuvres du Cheikh Ahmed Tidiane. Un trésor de savoir accessible aux chercheurs et étudiants.',
        descriptionAr: 'تضم المكتبة مجموعة غنية من المخطوطات الإسلامية القديمة والكتب الدينية وأعمال الشيخ أحمد التيجاني. كنز من المعرفة متاح للباحثين والطلاب.',
        descriptionWo: 'Bibliothèque bi am na ay bind yu yéeme yu mag yu ndaw, téere yi yéeme ak liggéeyu Seex Axmed Tijaani. Benn xam-xam bu gëm ci ñi wut ak njàng yi.',
        descriptionEn: 'The library houses a rich collection of ancient Islamic manuscripts, religious books and works of Sheikh Ahmed Tidiane. A treasure trove of knowledge accessible to researchers and students.',
        imageUrl: 'https://picsum.photos/800/600?random=4',
        orderIndex: 4,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
      VirtualTourSpot(
        id: '5',
        nameFr: 'Espace d\'Ablutions',
        nameAr: 'منطقة الوضوء',
        nameWo: 'Barab Tisbaar',
        nameEn: 'Ablution Area',
        descriptionFr: 'Un espace moderne et spacieux dédié aux ablutions rituelles avant la prière. Équipé de nombreux points d\'eau et conçu pour accueillir un grand nombre de fidèles.',
        descriptionAr: 'مساحة حديثة وواسعة مخصصة للوضوء الطقسي قبل الصلاة. مجهز بالعديد من نقاط المياه ومصمم لاستيعاب عدد كبير من المؤمنين.',
        descriptionWo: 'Barab bu bees bu mag bu am ndox yu bari ci tisbaar bi di takusaan. Am na ay barab ndox yu bari te mu defar ci def bari nit.',
        descriptionEn: 'A modern and spacious space dedicated to ritual ablutions before prayer. Equipped with numerous water points and designed to accommodate a large number of worshippers.',
        imageUrl: 'https://picsum.photos/800/600?random=5',
        orderIndex: 5,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
      VirtualTourSpot(
        id: '6',
        nameFr: 'Mihrab et Minbar',
        nameAr: 'المحراب والمنبر',
        nameWo: 'Mihrab ak Minbar',
        nameEn: 'Mihrab and Minbar',
        descriptionFr: 'Le mihrab finement sculpté indique la direction de La Mecque. Le minbar, chaire du vendredi, est une œuvre d\'art en bois précieux, ornée de versets coraniques.',
        descriptionAr: 'يشير المحراب المنحوت بدقة إلى اتجاه مكة. المنبر، منبر الجمعة، هو عمل فني من الخشب الثمين، مزين بآيات قرآنية.',
        descriptionWo: 'Mihrab bi mu sos bu mat dafa wone yoon bu Mekkah. Minbar bi, barab woyam Àllarba, dafa mel benn liggéey bu rafet bu wër wu njëkk, bu am ay aayat yu Koran.',
        descriptionEn: 'The finely carved mihrab indicates the direction of Mecca. The minbar, Friday pulpit, is a work of art in precious wood, adorned with Quranic verses.',
        imageUrl: 'https://picsum.photos/800/600?random=6',
        orderIndex: 6,
        createdAt: now.subtract(const Duration(days: 365)),
        updatedAt: now.subtract(const Duration(days: 30)),
      ),
    ];
  }
}
