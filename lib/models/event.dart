class Event {
  final String id;
  final String titleFr;
  final String titleAr;
  final String titleWo;
  final String titleEn;
  final String descriptionFr;
  final String descriptionAr;
  final String descriptionWo;
  final String descriptionEn;
  final DateTime eventDate;
  final String location;
  final String? imageUrl;
  final int maxParticipants;
  final int currentParticipants;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Event({
    required this.id,
    required this.titleFr,
    required this.titleAr,
    required this.titleWo,
    required this.titleEn,
    required this.descriptionFr,
    required this.descriptionAr,
    required this.descriptionWo,
    required this.descriptionEn,
    required this.eventDate,
    required this.location,
    this.imageUrl,
    required this.maxParticipants,
    this.currentParticipants = 0,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'titleFr': titleFr,
    'titleAr': titleAr,
    'titleWo': titleWo,
    'titleEn': titleEn,
    'descriptionFr': descriptionFr,
    'descriptionAr': descriptionAr,
    'descriptionWo': descriptionWo,
    'descriptionEn': descriptionEn,
    'eventDate': eventDate.toIso8601String(),
    'location': location,
    'imageUrl': imageUrl,
    'maxParticipants': maxParticipants,
    'currentParticipants': currentParticipants,
    'isActive': isActive,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    id: json['id'] as String,
    titleFr: json['titleFr'] as String,
    titleAr: json['titleAr'] as String,
    titleWo: json['titleWo'] as String,
    titleEn: json['titleEn'] as String,
    descriptionFr: json['descriptionFr'] as String,
    descriptionAr: json['descriptionAr'] as String,
    descriptionWo: json['descriptionWo'] as String,
    descriptionEn: json['descriptionEn'] as String,
    eventDate: DateTime.parse(json['eventDate'] as String),
    location: json['location'] as String,
    imageUrl: json['imageUrl'] as String?,
    maxParticipants: json['maxParticipants'] as int,
    currentParticipants: json['currentParticipants'] as int? ?? 0,
    isActive: json['isActive'] as bool? ?? true,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Event copyWith({
    String? id,
    String? titleFr,
    String? titleAr,
    String? titleWo,
    String? titleEn,
    String? descriptionFr,
    String? descriptionAr,
    String? descriptionWo,
    String? descriptionEn,
    DateTime? eventDate,
    String? location,
    String? imageUrl,
    int? maxParticipants,
    int? currentParticipants,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Event(
    id: id ?? this.id,
    titleFr: titleFr ?? this.titleFr,
    titleAr: titleAr ?? this.titleAr,
    titleWo: titleWo ?? this.titleWo,
    titleEn: titleEn ?? this.titleEn,
    descriptionFr: descriptionFr ?? this.descriptionFr,
    descriptionAr: descriptionAr ?? this.descriptionAr,
    descriptionWo: descriptionWo ?? this.descriptionWo,
    descriptionEn: descriptionEn ?? this.descriptionEn,
    eventDate: eventDate ?? this.eventDate,
    location: location ?? this.location,
    imageUrl: imageUrl ?? this.imageUrl,
    maxParticipants: maxParticipants ?? this.maxParticipants,
    currentParticipants: currentParticipants ?? this.currentParticipants,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
