// TODO: Put public facing types in this file.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:models/models.dart';
import 'package:service_chat/chat.service.dart';

/// Checks if you are awesome. Spoiler: you are.
class ChatRepository {
  final ChatService _chatService;
  final firebaseInstance = FirebaseFirestore.instance;
  final CollectionReference<Map<String, dynamic>> _groupCollection;
  final String userId;
  bool _isFirstTime = true;

  bool get isFirstTime => _isFirstTime;

  ChatRepository(
      {CollectionReference<Map<String, dynamic>>? groupCollection,
      ChatService? chatService,
      required this.userId})
      : _groupCollection = groupCollection ??
            FirebaseFirestore.instance.collection('conversations'),
        _chatService = chatService ?? ChatService();

  Future<List<ConversationModel>> getAllGroup() async {
    _isFirstTime = false;
    var reference = await _groupCollection
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) =>
              ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .where('userIds', arrayContains: userId)
        .get();
    List<ConversationModel> conversation = [];
    for (var element in reference.docs) {
      conversation.add(element.data());
    }
    return conversation;
  }

  Future<List<ConversationModel>> getAllGroupUnseen() async {
    _isFirstTime = false;
    var reference = await _groupCollection
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) =>
              ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .where('userIds', arrayContains: userId)
        .where('seen', isEqualTo: false)
        .get();
    List<ConversationModel> conversation = [];
    for (var element in reference.docs) {
      conversation.add(element.data());
    }
    return conversation;
  }

  Stream<MessageModel> messStream(String groupId) {
    return _groupCollection
        .doc(groupId)
        .collection('message')
        .orderBy("createTime", descending: true)
        .limit(1)
        .withConverter<MessageModel>(
          fromFirestore: (snapshot, options) =>
              MessageModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docs.map((e) {
        return e.data();
      }).toList();
      if (listChange.isNotEmpty) {
        return listChange.first;
      }
      return MessageModel();
    });
  }

  Stream<QuerySnapshot<ConversationModel>> listenOneGroupUnseenAdd() {
    return _groupCollection
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) =>
              ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .where('userIds', arrayContains: userId)
        .where('seen', isEqualTo: false)
        .snapshots();
  }

  Stream<QuerySnapshot<ConversationModel>> listenOneGroupAdd() {
    return _groupCollection
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) =>
              ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .where('userIds', arrayContains: userId)
        .snapshots();
  }

  Stream<int> listenUnseen() {
    return FirebaseFirestore.instance
        .doc('users/$userId/unseen/1')
        .snapshots()
        .map((event) => (event.data()?['unseen'] ?? 0) as int);
  }

  Stream<int> unSeenListen(String conversationId) {
    return FirebaseFirestore.instance
        .doc('conversations/$conversationId/user/$userId')
        .snapshots()
        .map((event) => (event.data()?['unseen'] ?? 0) as int);
  }
}
