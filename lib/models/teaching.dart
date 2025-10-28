class Teaching {
  final String id;
  final String titleFr;
  final String titleAr;
  final String titleWo;
  final String titleEn;
  final String contentFr;
  final String contentAr;
  final String contentWo;
  final String contentEn;
  final String category;
  final String? audioUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  Teaching({
    required this.id,
    required this.titleFr,
    required this.titleAr,
    required this.titleWo,
    required this.titleEn,
    required this.contentFr,
    required this.contentAr,
    required this.contentWo,
    required this.contentEn,
    required this.category,
    this.audioUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'titleFr': titleFr,
    'titleAr': titleAr,
    'titleWo': titleWo,
    'titleEn': titleEn,
    'contentFr': contentFr,
    'contentAr': contentAr,
    'contentWo': contentWo,
    'contentEn': contentEn,
    'category': category,
    'audioUrl': audioUrl,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Teaching.fromJson(Map<String, dynamic> json) => Teaching(
    id: json['id'] as String,
    titleFr: json['titleFr'] as String,
    titleAr: json['titleAr'] as String,
    titleWo: json['titleWo'] as String,
    titleEn: json['titleEn'] as String,
    contentFr: json['contentFr'] as String,
    contentAr: json['contentAr'] as String,
    contentWo: json['contentWo'] as String,
    contentEn: json['contentEn'] as String,
    category: json['category'] as String,
    audioUrl: json['audioUrl'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Teaching copyWith({
    String? id,
    String? titleFr,
    String? titleAr,
    String? titleWo,
    String? titleEn,
    String? contentFr,
    String? contentAr,
    String? contentWo,
    String? contentEn,
    String? category,
    String? audioUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Teaching(
    id: id ?? this.id,
    titleFr: titleFr ?? this.titleFr,
    titleAr: titleAr ?? this.titleAr,
    titleWo: titleWo ?? this.titleWo,
    titleEn: titleEn ?? this.titleEn,
    contentFr: contentFr ?? this.contentFr,
    contentAr: contentAr ?? this.contentAr,
    contentWo: contentWo ?? this.contentWo,
    contentEn: contentEn ?? this.contentEn,
    category: category ?? this.category,
    audioUrl: audioUrl ?? this.audioUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
