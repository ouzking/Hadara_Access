class VirtualTourSpot {
  final String id;
  final String nameFr;
  final String nameAr;
  final String nameWo;
  final String nameEn;
  final String descriptionFr;
  final String descriptionAr;
  final String descriptionWo;
  final String descriptionEn;
  final String imageUrl;
  final int orderIndex;
  final bool isAccessible;
  final DateTime createdAt;
  final DateTime updatedAt;

  VirtualTourSpot({
    required this.id,
    required this.nameFr,
    required this.nameAr,
    required this.nameWo,
    required this.nameEn,
    required this.descriptionFr,
    required this.descriptionAr,
    required this.descriptionWo,
    required this.descriptionEn,
    required this.imageUrl,
    required this.orderIndex,
    this.isAccessible = true,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'nameFr': nameFr,
    'nameAr': nameAr,
    'nameWo': nameWo,
    'nameEn': nameEn,
    'descriptionFr': descriptionFr,
    'descriptionAr': descriptionAr,
    'descriptionWo': descriptionWo,
    'descriptionEn': descriptionEn,
    'imageUrl': imageUrl,
    'orderIndex': orderIndex,
    'isAccessible': isAccessible,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory VirtualTourSpot.fromJson(Map<String, dynamic> json) => VirtualTourSpot(
    id: json['id'] as String,
    nameFr: json['nameFr'] as String,
    nameAr: json['nameAr'] as String,
    nameWo: json['nameWo'] as String,
    nameEn: json['nameEn'] as String,
    descriptionFr: json['descriptionFr'] as String,
    descriptionAr: json['descriptionAr'] as String,
    descriptionWo: json['descriptionWo'] as String,
    descriptionEn: json['descriptionEn'] as String,
    imageUrl: json['imageUrl'] as String,
    orderIndex: json['orderIndex'] as int,
    isAccessible: json['isAccessible'] as bool? ?? true,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  VirtualTourSpot copyWith({
    String? id,
    String? nameFr,
    String? nameAr,
    String? nameWo,
    String? nameEn,
    String? descriptionFr,
    String? descriptionAr,
    String? descriptionWo,
    String? descriptionEn,
    String? imageUrl,
    int? orderIndex,
    bool? isAccessible,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => VirtualTourSpot(
    id: id ?? this.id,
    nameFr: nameFr ?? this.nameFr,
    nameAr: nameAr ?? this.nameAr,
    nameWo: nameWo ?? this.nameWo,
    nameEn: nameEn ?? this.nameEn,
    descriptionFr: descriptionFr ?? this.descriptionFr,
    descriptionAr: descriptionAr ?? this.descriptionAr,
    descriptionWo: descriptionWo ?? this.descriptionWo,
    descriptionEn: descriptionEn ?? this.descriptionEn,
    imageUrl: imageUrl ?? this.imageUrl,
    orderIndex: orderIndex ?? this.orderIndex,
    isAccessible: isAccessible ?? this.isAccessible,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
