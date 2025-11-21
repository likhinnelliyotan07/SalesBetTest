import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../models/message_model.dart';

/// Chat Repository Implementation
class ChatRepositoryImpl implements ChatRepository {
  final FirebaseFirestore _firestore;
  final Uuid _uuid;

  ChatRepositoryImpl({
    FirebaseFirestore? firestore,
    Uuid? uuid,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _uuid = uuid ?? const Uuid();

  @override
  Stream<List<MessageEntity>> getMessagesStream(String chatId) {
    return _firestore
        .collection(AppConstants.chatsCollection)
        .doc(chatId)
        .collection(AppConstants.messagesCollection)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
    required String content,
  }) async {
    try {
      final message = MessageModel(
        id: _uuid.v4(),
        chatId: chatId,
        senderId: senderId,
        senderName: senderName,
        senderPhotoUrl: senderPhotoUrl,
        content: content,
        timestamp: DateTime.now(),
        isRead: false,
      );

      await _firestore
          .collection(AppConstants.chatsCollection)
          .doc(chatId)
          .collection(AppConstants.messagesCollection)
          .doc(message.id)
          .set(message.toFirestore());
    } catch (e) {
      throw Exception('Failed to send message: $e');
    }
  }

  @override
  Future<void> markAsRead(String messageId) async {
    try {
      // This would require knowing the chatId, so let's search for it
      // In a production app, you'd want to pass chatId as well
      final chatsSnapshot =
          await _firestore.collection(AppConstants.chatsCollection).get();

      for (final chatDoc in chatsSnapshot.docs) {
        final messageDoc = await chatDoc.reference
            .collection(AppConstants.messagesCollection)
            .doc(messageId)
            .get();

        if (messageDoc.exists) {
          await messageDoc.reference.update({'isRead': true});
          break;
        }
      }
    } catch (e) {
      throw Exception('Failed to mark message as read: $e');
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      final chatsSnapshot =
          await _firestore.collection(AppConstants.chatsCollection).get();

      for (final chatDoc in chatsSnapshot.docs) {
        final messageDoc = await chatDoc.reference
            .collection(AppConstants.messagesCollection)
            .doc(messageId)
            .get();

        if (messageDoc.exists) {
          await messageDoc.reference.delete();
          break;
        }
      }
    } catch (e) {
      throw Exception('Failed to delete message: $e');
    }
  }
}

