import '../entities/message_entity.dart';

/// Chat Repository Interface
/// Defines contracts for chat operations
abstract class ChatRepository {
  /// Get messages stream for a chat
  Stream<List<MessageEntity>> getMessagesStream(String chatId);

  /// Send message
  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
    required String content,
  });

  /// Mark message as read
  Future<void> markAsRead(String messageId);

  /// Delete message
  Future<void> deleteMessage(String messageId);
}

