class Donation {
  final String id;
  final String userId;
  final double amount;
  final String currency;
  final String donationType;
  final String? message;
  final String? eventId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Donation({
    required this.id,
    required this.userId,
    required this.amount,
    this.currency = 'XOF',
    required this.donationType,
    this.message,
    this.eventId,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'amount': amount,
    'currency': currency,
    'donationType': donationType,
    'message': message,
    'eventId': eventId,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Donation.fromJson(Map<String, dynamic> json) => Donation(
    id: json['id'] as String,
    userId: json['userId'] as String,
    amount: (json['amount'] as num).toDouble(),
    currency: json['currency'] as String? ?? 'XOF',
    donationType: json['donationType'] as String,
    message: json['message'] as String?,
    eventId: json['eventId'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Donation copyWith({
    String? id,
    String? userId,
    double? amount,
    String? currency,
    String? donationType,
    String? message,
    String? eventId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Donation(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    amount: amount ?? this.amount,
    currency: currency ?? this.currency,
    donationType: donationType ?? this.donationType,
    message: message ?? this.message,
    eventId: eventId ?? this.eventId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
