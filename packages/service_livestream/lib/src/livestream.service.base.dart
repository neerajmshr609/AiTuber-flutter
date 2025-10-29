import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_livestream/src/model/request/join.room.request.model.dart';

import 'model/request/left.room.request.model.dart';
import 'model/response/reaction.send.response.model.dart';
import 'model/response/response.list.comment.model.dart';
import 'model/response/response.list.gift.model.dart';
import 'model/response/response.list.gift.type.model.dart';
import 'model/response/response.send.comment.model.dart';
import 'model/response/response.send.gift.model.dart';

class LivestreamService extends BaseService {
  final firebaseInstance = FirebaseFirestore.instance;
  final CollectionReference<Map<String, dynamic>> _liveStreamCollection =
      FirebaseFirestore.instance.collection('liveStream');

  Future<List<CommentLiveStreamModel>> getComments(
      int? roomId, int currentPageFollow, String token) async {
    var listData = await get<List<CommentLiveStreamModel>>(
      route: '/users/comments?room_id=$roomId&page=$currentPageFollow',
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        print("Data: $mapData");
        return ResponseListCommentModel.fromJson(mapData ?? {})
                .data
                ?.map((e) => e.toCommentModel())
                .toList() ??
            [];
      },
    );

    return listData ?? [];
    // if (idolId == null) {
    //   return [];
    // }
    // var result = createTime == null
    // ? await _liveStreamCollection
    //     .doc(idolId.toString())
    //     .collection('comment')
    //     .orderBy("createTime", descending: true)
    //     .limit(20)
    //     .withConverter<CommentLiveStreamModel>(
    //       fromFirestore: (snapshot, options) =>
    //           CommentLiveStreamModel.fromJson(snapshot.data() ?? {}),
    //       toFirestore: (value, options) => value.toJson(),
    //     )
    //     .get()
    //     : await _liveStreamCollection
    //         .doc(idolId.toString())
    //         .collection('comment')
    //         .orderBy("createTime", descending: true)
    //         .limit(20)
    //         .startAfter([createTime])
    //         .withConverter<CommentLiveStreamModel>(
    //           fromFirestore: (snapshot, options) =>
    //               CommentLiveStreamModel.fromJson(snapshot.data() ?? {}),
    //           toFirestore: (value, options) => value.toJson(),
    //         )
    //         .get();
    // return result.docs.map((e) => e.data()).toList();
  }

  Future<bool> joinLiveStream(String token, int roomId, UserModel user) async {
    // var time = DateTime.now().toUtc();
    // await _liveStreamCollection
    //     .doc(idolId.toString())
    //     .collection('userJoin')
    //     .doc(user.id.toString())
    //     .set(JoinerLiveStreamModel(user.avatarPath ?? '', user.nickName ?? '',
    //             user.id.toString(), time.toMyDateTime, user.id.toString())
    //         .toJson());
    var isSuccess = await postBodyString<bool>(
      api: 'rooms/join_room',
      headers: {
        "Authorization": token.isEmpty
            ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
            : token,
        "Content-Type": "application/json"
      },
      body: JoinRoomRequestModel(
              roomParticipant:
                  JoinRoomRequestDetailModel(roomId: roomId, userId: user.id))
          .toJson(),
    );
    return isSuccess ?? false;
  }

  // Future<void> deleteLiveStream(int idolId, int? userId) async {
  //   try {
  //     await _liveStreamCollection
  //         .doc(idolId.toString())
  //         .collection('comment')
  //         .get()
  //         .then((value) {
  //       for (var element in value.docs) {
  //         _liveStreamCollection
  //             .doc(idolId.toString())
  //             .collection('comment')
  //             .doc(element.id)
  //             .delete();
  //       }
  //     });
  //     await _liveStreamCollection
  //         .doc(idolId.toString())
  //         .collection('reaction')
  //         .get()
  //         .then((value) {
  //       for (var element in value.docs) {
  //         _liveStreamCollection
  //             .doc(idolId.toString())
  //             .collection('reaction')
  //             .doc(element.id)
  //             .delete();
  //       }
  //     });
  //     await _liveStreamCollection
  //         .doc(idolId.toString())
  //         .collection('userJoin')
  //         .doc(userId.toString())
  //         .delete();
  //     await _liveStreamCollection.doc(idolId.toString()).delete();
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  Future<bool> outLiveStream(String token, int idolRoom, int? userId) async {
    var isSuccess = await postBodyString<bool>(
      api: 'rooms/$idolRoom/left_room',
      headers: {
        "Authorization": token.isEmpty
            ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
            : token,
        "Content-Type": "application/json"
      },
      body: LeftRoomRequestModel(userId: userId).toJson(),
    );
    return isSuccess ?? false;
    // await _liveStreamCollection
    //     .doc(idolId.toString())
    //     .collection('userJoin')
    //     .doc(userId.toString())
    //     .delete();
  }

  Future<List<JoinerLiveStreamModel>> getJoiners(int? idolId,
      [String? createTime]) async {
    if (idolId == null) {
      return [];
    }
    var result = createTime == null
        ? await _liveStreamCollection
            .doc(idolId.toString())
            .collection('userJoin')
            .orderBy("createTime", descending: true)
            .limit(20)
            .withConverter<JoinerLiveStreamModel>(
              fromFirestore: (snapshot, options) =>
                  JoinerLiveStreamModel.fromJson(snapshot.data() ?? {}),
              toFirestore: (value, options) => value.toJson(),
            )
            .get()
        : await _liveStreamCollection
            .doc(idolId.toString())
            .collection('userJoin')
            .orderBy("createTime", descending: true)
            .limit(20)
            .startAfter([createTime])
            .withConverter<JoinerLiveStreamModel>(
              fromFirestore: (snapshot, options) =>
                  JoinerLiveStreamModel.fromJson(snapshot.data() ?? {}),
              toFirestore: (value, options) => value.toJson(),
            )
            .get();
    return result.docs.map((e) => e.data()).toList();
  }

  Stream<JoinerLiveStreamModel> streamJoiner(int idolId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('userJoin')
        .orderBy("createTime", descending: true)
        .withConverter<JoinerLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              JoinerLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges.where((e) {
        return e.type == DocumentChangeType.added;
      }).map((e) => e.doc.data());

      if (listChange.isNotEmpty && listChange.first != null) {
        return listChange.first!;
      }
      return JoinerLiveStreamModel('', '', 0, '', 0);
    });
  }

  Stream<bool> streamChange(int idolId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('userJoin')
        .orderBy("createTime", descending: true)
        .withConverter<JoinerLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              JoinerLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges.where((e) {
        return e.type == DocumentChangeType.removed ||
            e.type == DocumentChangeType.added;
      });

      if (listChange.isNotEmpty) {
        return true;
      }
      return false;
    });
  }

  Stream<JoinerLiveStreamModel> streamJoinerOut(int idolId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('userJoin')
        .orderBy("createTime", descending: true)
        .withConverter<JoinerLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              JoinerLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges.where((e) {
        return e.type == DocumentChangeType.removed;
      }).map((e) => e.doc.data());

      if (listChange.isNotEmpty && listChange.first != null) {
        return listChange.first!;
      }
      return JoinerLiveStreamModel('', '', null, '', 0);
    });
  }

  Future<int> getJoinerTotal(int idolId) async {
    // var value = await _liveStreamCollection
    //     .doc(idolId.toString())
    //     .collection('userJoin')
    //     .count()
    //     .get();
    // return value.count;
    return 0;
  }

  Future<bool> checkStreamIdol(int idolId) async {
    var roomLive = await _liveStreamCollection.doc(idolId.toString()).get();
    return roomLive.exists;
  }

  // Future<void> createLiveStream(int idolId, UserModel user) async {
  //   await joinLiveStream(idolId, user);
  // }

  Stream<String> linkStream(int idolId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .withConverter<String>(
          fromFirestore: (snapshot, options) => snapshot.data()?['link'],
          toFirestore: (value, options) => {'link': value},
        )
        .snapshots()
        .map((event) => event.data() ?? '');
  }

  Future<ReactionLiveStreamModel> getLastReaction(int? idolId) async {
    var query = await _liveStreamCollection
        .doc(idolId?.toString() ?? '-1')
        .collection('reaction')
        .orderBy("reactionId", descending: true)
        .limit(1)
        .withConverter<ReactionLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              ReactionLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .get();
    if (query.docs.isEmpty) {
      return ReactionLiveStreamModel('', -1, '', null);
    }
    return query.docs.first.data();
  }

  Stream<ReactionLiveStreamModel> reactionStream(
      int idolId, int lastReactionId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('reaction')
        .orderBy("reactionId", descending: true)
        .limit(1)
        .withConverter<ReactionLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              ReactionLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges
          .where((element) => element.type == DocumentChangeType.added)
          .map((e) {
        return e.doc.data();
      }).toList();
      if (listChange.isNotEmpty &&
          listChange.first != null &&
          (listChange.first?.id ?? -1) > lastReactionId) {
        return listChange.first!;
      }
      return ReactionLiveStreamModel('', null, '', null);
    });
  }

  Future<GiftFireBaseModel> getLastGift(int idolId) async {
    var query = await _liveStreamCollection
        .doc(idolId.toString())
        .collection('gift')
        .orderBy("roomGiftId", descending: true)
        .limit(1)
        .withConverter<GiftFireBaseModel>(
          fromFirestore: (snapshot, options) =>
              GiftFireBaseModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .get();
    if (query.docs.isEmpty) {
      return GiftFireBaseModel(roomGiftId: -1);
    }
    return query.docs.first.data();
  }

  Stream<GiftFireBaseModel> giftStream(int idolId, int lastRoomGiftId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('gift')
        .orderBy("roomGiftId", descending: true)
        .limit(1)
        .withConverter<GiftFireBaseModel>(
          fromFirestore: (snapshot, options) =>
              GiftFireBaseModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges
          .where((element) => element.type == DocumentChangeType.added)
          .map((e) {
        return e.doc.data();
      }).toList();
      if (listChange.isNotEmpty &&
          listChange.first != null &&
          (listChange.first?.roomGiftId ?? -1) > lastRoomGiftId) {
        return listChange.first!;
      }
      return GiftFireBaseModel();
    });
  }

  Stream<CommentLiveStreamModel> streamComment(int idolId, int id) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .collection('comment')
        .orderBy("id", descending: true)
        .limit(1)
        .withConverter<CommentLiveStreamModel>(
          fromFirestore: (snapshot, options) {
            return CommentLiveStreamModel.fromJson(snapshot.data() ?? {});
          },
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var listChange = event.docChanges
          .where((element) => element.type == DocumentChangeType.added)
          .map((e) {
        return e.doc.data();
      }).toList();

      if (listChange.isNotEmpty &&
          listChange.first != null &&
          (listChange.first?.id ?? -1) > id) {
        return listChange.first!;
      }
      return CommentLiveStreamModel('', '', '', null, '', null, null);
    });
  }

  Future<CommentLiveStreamModel> getLastComment(int idolId) async {
    var query = await _liveStreamCollection
        .doc(idolId.toString())
        .collection('comment')
        .orderBy("id", descending: true)
        .limit(1)
        .withConverter<CommentLiveStreamModel>(
          fromFirestore: (snapshot, options) =>
              CommentLiveStreamModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .get();
    if (query.docs.isEmpty) {
      return CommentLiveStreamModel('', '', '', null, '', null, null);
    }
    return query.docs.first.data();
  }

  Future<void> addReaction(RoomModel roomModel, String token) async {
    // var idReaction = Uuid().v4();
    // var time = DateTime.now().toUtc();
    // var data =
    //     ReactionLiveStreamModel('like', idReaction, time.toMyDateTime, '')
    //         .toJson();
    // _liveStreamCollection
    //     .doc(idol.id.toString())
    //     .collection('reaction')
    //     .doc(idReaction)
    //     .set(data);
    var body = {"room_id": roomModel.id, "reaction_type": "like"};
    var reactionResponse = await postBodyString<ReactionSendResponseModel>(
      api: "users/send_like",
      body: body,
      headers: {
        "Authorization": "Bearer $token",
      },
      onConvert: (data) {
        return ReactionSendResponseModel.fromJson(data ?? {});
      },
    );
    var reactionData = reactionResponse?.data;
    if (reactionData?.id != null) {
      var data = ReactionLiveStreamModel('like', reactionData?.id,
              reactionData?.createAt?.toMyDateTime, reactionData?.createId)
          .toJson();
      _liveStreamCollection
          .doc(roomModel.idol.id.toString())
          .collection('reaction')
          .doc(reactionData?.id.toString())
          .set(data);
    }
  }

  Future<List<String>> getListBlackWord() async {
    try {
      var result = await FirebaseFirestore.instance
          .collection("setting")
          .doc("ng")
          .get();
      var data = result.data();
      List<String> listBlackWord = [];
      for (var element in data?['data']) {
        listBlackWord.add(element.toString().toUpperCase());
      }
      return listBlackWord;
    } catch (e) {
      print("Loi: $e");
      return [];
    }
  }

  Future<bool> sendComment(
      {required RoomModel roomModel,
      required String comment,
      required String token}) async {
    var body = {"room_id": roomModel.id, "comment": comment};
    var responseSendComment = await postBodyString<ResponseSendCommentModel>(
      api: "users/comments",
      body: body,
      headers: {
        "Authorization": "Bearer $token",
      },
      onConvert: (data) {
        print(data);
        return ResponseSendCommentModel.fromJson(data ?? {});
      },
    );
    if (responseSendComment?.status == "success") {
      _liveStreamCollection
          .doc(roomModel.idol.id.toString())
          .collection('comment')
          .doc(responseSendComment?.data?.id.toString())
          .set(responseSendComment?.data?.toJson() ?? {});
      return true;
    } else {
      return false;
    }
  }

  Future<List<GiftTypeModel>> getlistGiftType(String token) async {
    var listData = await get<List<GiftTypeModel>>(
      route: 'gifts/types',
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        return ResponseListGiftTypeModel.fromJson(mapData ?? {})
                .data
                ?.map((e) => e)
                .toList() ??
            [];
      },
    );
    return listData ?? [];
  }

  Future<List<GiftLiveStreamModel>> getlistGift(
      String token, int typeGift) async {
    var listData = await get<List<GiftLiveStreamModel>>(
      route: 'gifts?gift_type_id=$typeGift',
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        return ResponseListGiftModel.fromJson(mapData ?? {})
                .data
                ?.map((e) => e)
                .toList() ??
            [];
      },
    );
    return listData ?? [];
  }

  Future<bool?> handleSendGift(
      {required String token,
      required RoomModel roomModel,
      required int idGift,
      required int idUser}) async {
    var responseData = await post<ResponseSendGiftModel>(
      api: 'users/send_gift',
      headers: {
        "Authorization": "Bearer $token",
      },
      body: {
        "gift_id": "$idGift",
        "room_id": "${roomModel.id}",
      },
      onConvert: (mapData) {
        return ResponseSendGiftModel.fromJson(mapData ?? {});
      },
    );
    if (responseData?.status == "success") {
      return true;
    } else if (responseData?.status == "not_enough_point") {
      return false;
    } else {
      return null;
    }
  }

  addPointAfterTenMinute(int idolId, String token) async {
    await post(
      api: 'idols/$idolId/update_point_by_view_time',
      headers: {
        "Authorization": "Bearer $token",
      },
      body: {},
      onConvert: (mapData) {},
    );
  }

  Stream<bool> streamRoomStatus(int idolId) {
    return _liveStreamCollection
        .doc(idolId.toString())
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists && snapshot.data()!.containsKey("isOpen")) {
        bool isOpen = snapshot["isOpen"];
        return isOpen;
      }
      return true;
    });
  }

  Future<bool> getRoomStatus(int idolId) async {
    try {
      var snapshot = await _liveStreamCollection.doc(idolId.toString()).get();
      if (snapshot.exists) {
        if (snapshot.data()!.containsKey("isOpen")) {
          dynamic fieldValue = snapshot["isOpen"];
          return fieldValue;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      print("Loi: $e");
      return false;
    }
  }
}

extension DateTimeExtension on DateTime {
  String get toMyDateTime {
    String formattedDate = DateFormat('yyyy/MM/dd HH:mm:ss').format(this);
    return formattedDate;
  }
}

extension DateTimeFromExtension on String {
  String get toMyDateTime {
    var formattedDateFrom = DateFormat('yyyy-MM-ddTHH:mm:sssZ').parse(this);
    String formattedDate =
        DateFormat('yyyy/MM/dd HH:mm:ss').format(formattedDateFrom);
    return formattedDate;
  }
}
