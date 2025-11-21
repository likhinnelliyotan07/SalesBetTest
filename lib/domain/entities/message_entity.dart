import 'package:equatable/equatable.dart';

/// Message Entity
/// Domain layer representation of a chat message
class MessageEntity extends Equatable {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String? senderPhotoUrl;
  final String content;
  final DateTime timestamp;
  final bool isRead;

  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    this.senderPhotoUrl,
    required this.content,
    required this.timestamp,
    required this.isRead,
  });

  @override
  List<Object?> get props => [
        id,
        chatId,
        senderId,
        senderName,
        senderPhotoUrl,
        content,
        timestamp,
        isRead,
      ];
}

