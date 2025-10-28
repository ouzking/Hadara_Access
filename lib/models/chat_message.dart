class ChatMessage {
  final String id;
  final String content;
  final bool isUserMessage;
  final DateTime timestamp;
  final String? relatedTeachingId;

  ChatMessage({
    required this.id,
    required this.content,
    required this.isUserMessage,
    required this.timestamp,
    this.relatedTeachingId,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': content,
    'isUserMessage': isUserMessage,
    'timestamp': timestamp.toIso8601String(),
    'relatedTeachingId': relatedTeachingId,
  };

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
    id: json['id'] as String,
    content: json['content'] as String,
    isUserMessage: json['isUserMessage'] as bool,
    timestamp: DateTime.parse(json['timestamp'] as String),
    relatedTeachingId: json['relatedTeachingId'] as String?,
  );

  ChatMessage copyWith({
    String? id,
    String? content,
    bool? isUserMessage,
    DateTime? timestamp,
    String? relatedTeachingId,
  }) => ChatMessage(
    id: id ?? this.id,
    content: content ?? this.content,
    isUserMessage: isUserMessage ?? this.isUserMessage,
    timestamp: timestamp ?? this.timestamp,
    relatedTeachingId: relatedTeachingId ?? this.relatedTeachingId,
  );
}
