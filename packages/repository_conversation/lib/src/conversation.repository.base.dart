// TODO: Put public facing types in this file.

import 'dart:async';
import 'dart:io';

import 'package:models/models.dart';
import 'package:service_conversation/conversation.service.dart';

/// Checks if you are awesome. Spoiler: you are.
class ConversationRepository {
  final ConversationService _conversationService;
  final List<MessageModel> messes = [];
  final List<MessageModel> tempMess = [];
  int? conversationId;
  final int? userId;
  final int? partnerId;
  late StreamSubscription<List<MessageModel>>? _streamMess;

  bool isFull = false;

  bool isFirstTime = true;
  int pageNumber = 1;
  int pageNumberConversation = 1;

  ConversationRepository(
      {ConversationService? chatService,
      this.conversationId,
      this.userId,
      this.partnerId})
      : _conversationService = chatService ?? ConversationService() {}

  Future<List<ConversationModel>> getListConversation(
      {required String token}) async {
    pageNumberConversation = 1;
    return await _conversationService.getListConversation(
        token: token, page: pageNumberConversation);
  }

  Future<List<ConversationModel>> getListConversationLoadMore(
      {required String token}) async {
    pageNumberConversation++;
    return await _conversationService.getListConversation(
        token: token, page: pageNumberConversation);
  }

  Stream<List<MessageModel>> messageStream(String groupId) {
    return _conversationService.messageStream(groupId);
  }

  Future<int?> getConversationIdWithIdolId({required String token}) async {
    var conversation = await _conversationService.getConversationWithIdolId(
        token: token, idolId: partnerId ?? 0);
    return conversation?.id;
  }

  Future<ConversationModel?> getConversationWithIdolId(
      {required String token}) async {
    return await _conversationService.getConversationWithIdolId(
        token: token, idolId: partnerId ?? 0);
  }

  Future<MessageModel?> addMess(String message, String token) async {
    return await _conversationService.addMess(
        message, token, conversationId ?? 0);
  }

  Future<List<MessageModel>> loadMessageMore(
      int conversationID, String token) async {
    pageNumber++;
    var listMess =
        await _conversationService.getMess(conversationID, pageNumber, token);
    if (listMess.isEmpty) {
      isFull = true;
    } else {}
    messes.addAll(listMess);
    return messes;
  }

  Future<List<MessageModel>> loadAllMessage(
      int conversationID, String token) async {
    pageNumber = 1;
    var listMess =
        await _conversationService.getMess(conversationID, pageNumber, token);
    isFull = false;
    messes.clear();
    messes.addAll(listMess);
    return messes;
  }

  void init(Function(MessageModel message) callBack) async {
    if (conversationId == null) {
      print('not conversationID');
      return;
    }
    _streamMess = messageStream("$conversationId").listen((event) {
      print('callback ${event.first}');
      if (!isFirstTime &&
          event.first.createUserId != null &&
          event.first.createUserId != userId &&
          (messes.isNotEmpty &&
                  event.first.id != null &&
                  messes.first.id! < event.first.id! ||
              messes.isEmpty)) {
        print('callback');
        callBack(event.first);
      }
      isFirstTime = false;
    });
  }

  void addMessToTemp(MessageModel message) {
    tempMess.insert(0, message);
  }

  void addMessToList(MessageModel message) {
    messes.insert(0, message);
  }

  void mergeMess() {
    if (tempMess.isNotEmpty) {
      messes.insertAll(0, tempMess);
      tempMess.clear();
    }
  }

  void close() {
    isFirstTime = true;
    _streamMess?.cancel();
    _streamMess = null;
  }

  Future<ConversationModel?> getConversation() async {
    var conversation = await _conversationService.getConversationPrivate(
        userId ?? 0, partnerId ?? 0);
    if (conversation?.id == null) {
      conversation = await _conversationService.createConversationPrivate(
          userId ?? 0, partnerId ?? 0);
    }
    var conversationIdol =
        await _conversationService.getIdolFromId(partnerId ?? 0);
    var conversationInfo = conversation?.copyWith(idol: conversationIdol);
    conversationId = conversationInfo?.id;
    return conversationInfo;
  }

  Future<bool> sendFileAudio(File file) async {
    var isSuccess = await _conversationService.sendFileAudio(
        file, userId ?? 0, partnerId ?? 0, "$conversationId");
    return isSuccess;
  }

  Future<bool> sendFileImage(File file) async {
    var isSuccess = await _conversationService.sendFileImage(
        file, userId ?? 0, partnerId ?? 0, "$conversationId");
    return isSuccess;
  }

  Future<bool> sendFileVideo(File file) async {
    var isSuccess = await _conversationService.sendFileVideo(
        file, userId ?? 0, partnerId ?? 0, "$conversationId");
    return isSuccess;
  }

  Future<void> getFile(String fileName, Function(List<int>) callBack) async {
    await _conversationService.getFile(fileName, callBack);
  }

  void updateConversationId(int? id) {
    conversationId = id;
  }

  Future<int> getAllConversationsUnSeen(String token) async {
    return _conversationService.getAllConversationsUnSeen(token);
  }

  handleReadAllMessage({required String token, required int idolId}) async {
    await _conversationService.handleReadAllMessage(
        token: token, idolId: idolId);
  }
}
