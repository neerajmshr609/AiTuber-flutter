import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_conversation/src/request/request.send.mess.dart';
import 'package:service_conversation/src/response/response.get.list.message.model.dart';
import 'package:uuid/uuid.dart';

import 'response/response.count.unmessage.model.dart';
import 'response/response.get.conversation.with.idol.model.dart';
import 'response/response.list.conversion.model.dart';
import 'response/response.send.message.model.dart';

class ConversationService extends BaseService {
  Future<ConversationModel?> createConversationPrivate(int userId, int partnerId) async {
    if (partnerId == -1) {
      return null;
    }
    var groupId = Uuid().v4();
    try {
      await _groupCollection.doc(groupId).set(
        {'id': groupId, 'createUserId': userId, 'idolId': partnerId},
        SetOptions(merge: true),
      );
      return ConversationModel(id: int.tryParse(groupId), idol: IdolModel(id: partnerId));
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ConversationModel?> getConversationPrivate(int currentUserId, int partnerId) async {
    var response = await _groupCollection
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) => ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .where('createUserId', isEqualTo: currentUserId)
        .where('idolId', isEqualTo: partnerId)
        .limit(1)
        .get();
    if (response.docs.isEmpty) {
      return null;
    }
    return response.docs.first.data();
  }

  Future<ConversationModel?> getConversation(String conversationId) async {
    var response = await _groupCollection
        .doc(conversationId)
        .withConverter<ConversationModel>(
          fromFirestore: (snapshot, options) => ConversationModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .get();
    return response.data();
  }

  final firebaseInstance = FirebaseFirestore.instance;
  final CollectionReference<Map<String, dynamic>> _groupCollection = FirebaseFirestore.instance.collection('conversations');

  Stream<List<MessageModel>> messageStream(String groupId) {
    return _groupCollection
        .doc(groupId)
        .collection('message')
        .orderBy("createTime", descending: true)
        .limit(1)
        .withConverter<MessageModel>(
          fromFirestore: (snapshot, options) {
            return MessageModel.fromJson(snapshot.data() ?? {});
          },
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) => event.docChanges.where((element) => element.type == DocumentChangeType.added).map((e) {
              print(e.type);
              return e.doc.data() ?? MessageModel();
            }).toList());
  }

  Stream<String> timeLastChat(String groupId) {
    return _groupCollection
        .doc(groupId)
        .collection('message')
        .orderBy("createTime", descending: true)
        .limit(1)
        .withConverter<MessageModel>(
          fromFirestore: (snapshot, options) => MessageModel.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      return event.docChanges
              .where((element) => element.type == DocumentChangeType.added)
              .map((e) {
                return e.doc.data()?.createTime;
              })
              .toList()
              .first ??
          '';
    });
  }

  Future<ConversationModel?> getConversationWithIdolId({required String token, required int idolId}) async {
    var reponse = await get<ResponseGetConversationWithIdolModel>(
      route: "users/conversation_info?idol_id=$idolId",
      headers: {'Authorization': 'Bearer $token'},
      onConvert: (data) {
        return ResponseGetConversationWithIdolModel.fromJson(data ?? {});
      },
    );
    if (reponse?.status == "success") {
      return reponse?.data;
    }
    return null;
  }

  Future<List<ConversationModel>> getListConversation({required String token, required int page}) async {
    List<ConversationModel> listData = [];

    var reponse = await get<ResponseListConversationModel>(
      route: "users/conversations?page=$page",
      headers: {'Authorization': 'Bearer $token'},
      onConvert: (data) {
        return ResponseListConversationModel.fromJson(data ?? {});
      },
    );
    if (reponse?.status == "success") {
      return reponse?.data ?? [];
    }
    return listData;
  }

  Future<MessageModel?> addMess(String message, String token, int conversationID) async {
    try {
      RequestSendMessModel requestBody =
          RequestSendMessModel(conversationId: conversationID, message: message, type: "text", path: "", fileName: "");
      var response = await postBodyString<ResponseSendMessageModel>(
        api: "users/private_chats",
        body: requestBody.toJson(),
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {
          return ResponseSendMessageModel.fromJson(data ?? {});
        },
      );
      if (response != null && response.status == "success" && response.data != null) {
        return response.data!;
      }
    } catch (e) {}
    return null;
  }

  Future<List<MessageModel>> getMess(int conversationId, int page, String token) async {
    List<MessageModel> messages = [];

    var response = await get<ResponseGetListMessageModel>(
      route: "users/chat_history?conversation_id=$conversationId&page=$page",
      headers: {'Authorization': 'Bearer $token'},
      onConvert: (data) {
        return ResponseGetListMessageModel.fromJson(data ?? {});
      },
    );

    if (response?.status == 'success') {
      return response?.data ?? [];
    }

    // var result = createTime == null
    //     ? await _groupCollection
    //         .doc(groupId)
    //         .collection('message')
    //         .orderBy("createTime", descending: true)
    //         .limit(20)
    //         .withConverter<MessageModel>(
    //           fromFirestore: (snapshot, options) =>
    //               MessageModel.fromJson(snapshot.data() ?? {}),
    //           toFirestore: (value, options) => value.toJson(),
    //         )
    //         .get()
    //     : await _groupCollection
    //         .doc(groupId)
    //         .collection('message')
    //         .orderBy("createTime", descending: true)
    //         .limit(20)
    //         .startAfter([createTime])
    //         .withConverter<MessageModel>(
    //           fromFirestore: (snapshot, options) =>
    //               MessageModel.fromJson(snapshot.data() ?? {}),
    //           toFirestore: (value, options) => value.toJson(),
    //         )
    //         .get();
    // return result.docs.map((e) => e.data()).toList();
    return messages;
  }

  Future<bool> sendFileAudio(File file, int userId, int partnerId, String? conversationId) async {
    if (conversationId == null) return false;
    return await sendFileToServer('conversation/sendAudioToAnother', file,
        {"userId": userId.toString(), "partnerId": partnerId.toString(), "conversationId": conversationId});
  }

  Future<bool> sendFileVideo(File file, int userId, int partnerId, String? conversationId) async {
    if (conversationId == null) return false;
    return await sendFileToServer('conversation/sendVideoToAnother', file,
        {"userId": userId.toString(), "partnerId": partnerId.toString(), "conversationId": conversationId});
  }

  Future<bool> sendFileImage(File file, int userId, int partnerId, String? conversationId) async {
    if (conversationId == null) return false;
    return await sendFileToServer('conversation/sendImageToAnother', file,
        {"userId": userId.toString(), "partnerId": partnerId.toString(), "conversationId": conversationId});
  }

  Future<void> getFile(String linkFile, Function(List<int>) callBack) async {
    await getByteFromLink(route: linkFile, callBack: callBack);
  }

  Stream<String> listenAddNewGroup(int userId, String currentId) {
    return _groupCollection.where('userIds', arrayContains: userId).snapshots().map((event) => event.docChanges
        .where((element) => element.type == DocumentChangeType.added && (element.doc.data()!['userIds'] as List).contains(currentId))
        .first
        .doc
        .data()?['id']);
  }

  Future<int> getAllConversationsUnSeen(String token) async {
    int count = 0;
    var response = await get<ResponseCountUnmessageModel>(
      route: "users/unseen_messages",
      headers: {'Authorization': 'Bearer $token'},
      onConvert: (data) {
        return ResponseCountUnmessageModel.fromJson(data ?? {});
      },
    );
    if (response?.status == "success") {
      count = response?.data ?? 0;
    }
    return count;
  }

  handleReadAllMessage({required String token, required int idolId}) async {
    await post(
      api: "users/seen_all_message",
      body: {"idol_id": idolId.toString()},
      headers: {'Authorization': 'Bearer $token'},
      onConvert: (p0) {
        print(p0);
      },
    );
  }

  Future<IdolModel> getIdolFromId(int partnerId) async {
    return [
      IdolModel(
          id: 1,
          avatarPath: 'https://www.hindustantimes.com/ht-img/img/2023/07/13/550x309/oshi-ni-ko_1gvm_1685689785188_1689289392418.jpg'),
      IdolModel(
          id: 2,
          avatarPath:
              'https://img.freepik.com/premium-photo/cheerful-idol-anime-girl-with-bright-blue-hair-microphone-her-hand-singing-dancing-colorful-stage-manga-style-illustration-generative-ai_850000-9753.jpg'),
      IdolModel(id: 3, avatarPath: 'https://www.tokyoweekender.com/wp-content/uploads/2023/06/Idol-Anime.jpg'),
      IdolModel(
          id: 4,
          avatarPath:
              'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/901ea1b7-1e67-493e-99a8-2839231041f4/dfy6nfm-7b7d7ab8-5b24-4065-a30a-4456614bac5b.png/v1/fill/w_800,h_1000,q_70,strp/the__1_idol_by_anzatiridonia_dfy6nfm-pre.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9MTYwMCIsInBhdGgiOiJcL2ZcLzkwMWVhMWI3LTFlNjctNDkzZS05OWE4LTI4MzkyMzEwNDFmNFwvZGZ5Nm5mbS03YjdkN2FiOC01YjI0LTQwNjUtYTMwYS00NDU2NjE0YmFjNWIucG5nIiwid2lkdGgiOiI8PTEyODAifV1dLCJhdWQiOlsidXJuOnNlcnZpY2U6aW1hZ2Uub3BlcmF0aW9ucyJdfQ.7cazJfX_a6zbG8HvnWY1ksMizdeAABfDYx49TUXNosw'),
      IdolModel(
          id: 5,
          avatarPath:
              'https://www.hindustantimes.com/ht-img/img/2023/03/30/1600x900/oshi_no_ko_2023_debut_feature_1680143947530_1680143955672_1680143955672.webp'),
      IdolModel(
          id: 6,
          avatarPath:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGO8CwR_fQbkzt6MJhdu1qX_sprRyWoMcDAKUGtbk3lPYVTc_tUezSdsR9zsbFq42RmgE&usqp=CAU'),
      IdolModel(
          id: 7,
          avatarPath:
              'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/297be08c-1ddb-4b84-be0c-01f60d984bdc/dfm24ci-96881be3-80bd-4ea3-847a-86ec3aca64eb.jpg/v1/fill/w_730,h_1095,q_70,strp/beautiful_anime_kawaii_cute_idol_singer_girl_by_sianworld_dfm24ci-pre.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9MTUzNiIsInBhdGgiOiJcL2ZcLzI5N2JlMDhjLTFkZGItNGI4NC1iZTBjLTAxZjYwZDk4NGJkY1wvZGZtMjRjaS05Njg4MWJlMy04MGJkLTRlYTMtODQ3YS04NmVjM2FjYTY0ZWIuanBnIiwid2lkdGgiOiI8PTEwMjQifV1dLCJhdWQiOlsidXJuOnNlcnZpY2U6aW1hZ2Uub3BlcmF0aW9ucyJdfQ.dekHD5WfVHdbyOepi6XUDPS2thb53PzKJzIDJARDGCw'),
      IdolModel(
          id: 8,
          avatarPath:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQ4zjrF-t_h9emsGEHpBvycpfupXs0sTebsziPM2SURPGCfLRBISp_i5A-lTcX4QnK1bs&usqp=CAU'),
      IdolModel(id: 9, avatarPath: 'https://image.lexica.art/full_jpg/56946208-0566-419a-b5cb-9da30eb45449'),
      IdolModel(
          id: 10,
          avatarPath:
              'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/297be08c-1ddb-4b84-be0c-01f60d984bdc/dfle0wy-117352ab-f6b6-49f8-b149-83c9387b2bfe.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcLzI5N2JlMDhjLTFkZGItNGI4NC1iZTBjLTAxZjYwZDk4NGJkY1wvZGZsZTB3eS0xMTczNTJhYi1mNmI2LTQ5ZjgtYjE0OS04M2M5Mzg3YjJiZmUuanBnIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.YUIBX2XlZavZLgU9v-cOf0r5z9jJk-K-dyVGU-BDaP4')
    ].firstWhere((element) => element.id == partnerId,
        orElse: () => IdolModel(
            id: 10,
            avatarPath:
                'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/297be08c-1ddb-4b84-be0c-01f60d984bdc/dfle0wy-117352ab-f6b6-49f8-b149-83c9387b2bfe.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcLzI5N2JlMDhjLTFkZGItNGI4NC1iZTBjLTAxZjYwZDk4NGJkY1wvZGZsZTB3eS0xMTczNTJhYi1mNmI2LTQ5ZjgtYjE0OS04M2M5Mzg3YjJiZmUuanBnIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.YUIBX2XlZavZLgU9v-cOf0r5z9jJk-K-dyVGU-BDaP4'));
  }
}

extension DateTimeExtension on DateTime {
  String get toMyDateTime {
    String formattedDate = DateFormat('yyyy/MM/dd HH:mm:ss').format(this);
    return formattedDate;
  }
}
