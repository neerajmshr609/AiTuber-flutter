import 'dart:async';

import 'package:models/models.dart';
import 'package:service_idol/service_idol.dart';
import 'package:service_livestream/livestream.service.dart';

class LivestreamRepository {
  final LivestreamService _livestreamService;
  final IdolService _idolService;
  final List<CommentLiveStreamModel> comments = [];
  int currentPageComment = 1;
  LivestreamRepository(
      {LivestreamService? livestreamService, IdolService? idolService})
      : _livestreamService = livestreamService ?? LivestreamService(),
        _idolService = idolService ?? IdolService();

  void close() {}

  Future<List<CommentLiveStreamModel>> getComments(
      int? id, String token) async {
    currentPageComment = 1;
    return _livestreamService.getComments(id, currentPageComment, token);
  }

  Future<List<CommentLiveStreamModel>> getCommentsMore(
      int? id, String token) async {
    currentPageComment++;
    return _livestreamService.getComments(id, currentPageComment, token);
  }

  Future<void> joinLiveStream(
      String token, RoomModel room, UserModel? user) async {
    if (room.id == null || user == null || user.id == null) return;
    await _livestreamService.joinLiveStream(token, room.id!, user);
    // bool isIdolStreaming = await _livestreamService.checkStreamIdol(idol.id ?? -1);
    // if (!isIdolStreaming) {
    //   await _livestreamService.joinLiveStream(idol.id ?? -1, user);
    // } else {
    //   await _livestreamService.createLiveStream(idol.id ?? -1, user);
    // }
  }

  outLiveStream(String token, RoomModel room, UserModel? user) async {
    if (room.id == null || user == null || user.id == null) return;
    await _livestreamService.outLiveStream(token, room.id ?? -1, user.id);
    // if (idol.id == null || user == null || user.id == null) return;
    // var totalJoin = await _livestreamService.getJoinerTotal(idol.id ?? -1);
    // if (totalJoin == 1) {
    //   await _livestreamService.deleteLiveStream(idol.id ?? -1, user.id);
    // } else {
    //   await _livestreamService.outLiveStream(idol.id ?? -1, user.id);
    // }
  }

  Stream<String> linkStream(IdolModel idol) {
    return _livestreamService.linkStream(idol.id ?? -1);
  }

  Stream<ReactionLiveStreamModel> streamReaction(
      IdolModel idol, int? lastReactionId) {
    return _livestreamService.reactionStream(
        idol.id ?? -1, lastReactionId ?? -1);
  }

  Stream<GiftFireBaseModel> streamGiftReceive(
      IdolModel idol, int? lastRoomGiftId) {
    return _livestreamService.giftStream(idol.id ?? -1, lastRoomGiftId ?? -1);
  }

  void addReaction(RoomModel roomModel, String token) {
    _livestreamService.addReaction(roomModel, token);
  }

  Stream<CommentLiveStreamModel> streamComment(IdolModel idol, int idLast) {
    return _livestreamService.streamComment(idol.id ?? -1, idLast);
  }

  Stream<bool> streamRoomStatus(IdolModel idol) {
    return _livestreamService.streamRoomStatus(idol.id ?? -1);
  }

  Future<bool> getRoomStatus(IdolModel idol) async {
    return await _livestreamService.getRoomStatus(idol.id ?? -1);
  }

  Future<List<String>> getListBlackWord() async {
    return await _livestreamService.getListBlackWord();
  }

  Future<bool> sendComment(
      {required RoomModel roomModel,
      required String comment,
      required String token}) async {
    return await _livestreamService.sendComment(
        roomModel: roomModel, comment: comment, token: token);
  }

  Stream<JoinerLiveStreamModel> streamJoiner(IdolModel idol) {
    return _livestreamService.streamJoiner(idol.id ?? -1);
  }

  Stream<JoinerLiveStreamModel> streamJoinerOut(IdolModel idol) {
    return _livestreamService.streamJoinerOut(idol.id ?? -1);
  }

  Stream<bool> streamChange(IdolModel idol) {
    return _livestreamService.streamChange(idol.id ?? -1);
  }

  Future<List<JoinerLiveStreamModel>> getJoiners(int? id,
      [String? createTime]) async {
    var joiners = _livestreamService.getJoiners(id, createTime);
    return joiners;
  }

  Future<int> getJoinerTotal(IdolModel idol) {
    return _livestreamService.getJoinerTotal(idol.id ?? -1);
  }

  Future<IdolModel?> getProfileIdol(int idolId, String token) async {
    return await _idolService.getProfileIdol(idolId, token);
  }

  Future<ResponseModel<bool>> followIdol(int idolId, String token) async {
    return await _idolService.followIdol(idolId, token);
  }

  Future<ResponseModel<bool>> unFollowIdol(int idolId, String token) async {
    return await _idolService.unFollowIdol(idolId, token);
  }

  Future<List<GiftTypeModel>> getlistGiftType(String token) async {
    return await _livestreamService.getlistGiftType(token);
  }

  Future<List<GiftLiveStreamModel>> getlistGift(
      String token, int typeGift) async {
    return await _livestreamService.getlistGift(token, typeGift);
  }

  Future<bool?> handleSendGift(
      {required String token,
      required RoomModel idRoom,
      required int idGift,
      required int idUser}) async {
    return await _livestreamService.handleSendGift(
        token: token, roomModel: idRoom, idGift: idGift, idUser: idUser);
  }

  addPointAfterTenMinute(int idolId, String token) async {
    return await _livestreamService.addPointAfterTenMinute(idolId, token);
  }

  Future<GiftFireBaseModel> getLastGift(int idolId) async {
    return await _livestreamService.getLastGift(idolId);
  }

  Future<ReactionLiveStreamModel> getLastReaction(int? idolId) async {
    return await _livestreamService.getLastReaction(idolId);
  }

  Future<CommentLiveStreamModel> getLastComment(int? idolId) async {
    return await _livestreamService.getLastComment(idolId ?? -1);
  }
}
