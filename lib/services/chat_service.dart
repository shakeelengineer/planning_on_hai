import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/message_model.dart';
import '../models/user_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Send a message
  Future<bool> sendMessage({
    required String chatId,
    required String text,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Get user data
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      final userData = UserModel.fromMap(userDoc.data()!);

      final messageId = _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .doc()
          .id;

      final message = MessageModel(
        id: messageId,
        chatId: chatId,
        senderId: user.uid,
        senderName: userData.name,
        text: text,
        timestamp: DateTime.now(),
      );

      // Add message to chat
      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .doc(messageId)
          .set(message.toMap());

      // Update match with last message
      await _firestore.collection('matches').doc(chatId).update({
        'lastMessage': text,
        'lastMessageTime': DateTime.now().millisecondsSinceEpoch,
      });

      return true;
    } catch (e) {
      print('Send message error: $e');
      return false;
    }
  }

  // Get messages for a chat
  Stream<List<MessageModel>> getMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromMap(doc.data()))
          .toList();
    });
  }

  // Create initial chat document
  Future<void> createChat(String chatId, List<String> members) async {
    try {
      await _firestore.collection('chats').doc(chatId).set({
        'members': members,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });

      // Send welcome message
      final welcomeMessage = MessageModel(
        id: _firestore.collection('chats').doc(chatId).collection('messages').doc().id,
        chatId: chatId,
        senderId: 'system',
        senderName: 'Planning On Hai',
        text: '🎉 You\'ve got a planning match! Time to make it happen!',
        timestamp: DateTime.now(),
        type: MessageType.system,
      );

      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .doc(welcomeMessage.id)
          .set(welcomeMessage.toMap());
    } catch (e) {
      print('Create chat error: $e');
    }
  }
}