import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_home/src/model/list.room.response.data.dart';

import 'model/response.get.room.model.dart';

class HomeService extends BaseService {
  static Query<Map<String, dynamic>> queryDataCollection = FirebaseFirestore.instance.collection('setting/schedule/data');
  Future<List<RoomModel>> getListLiveRoom(String token, int currentPage) async {
    var listData = await get<List<RoomModel>>(
      route: 'rooms?page=$currentPage',
      headers: {
        "Authorization": token.isEmpty
            ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
            : token,
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        print("mapData: $mapData");
        return ListRoomResponseDataModel.fromJson(mapData ?? {}).data?.data?.map((e) => e.toRoomlModel()).toList() ?? [];
      },
    );
    return listData ?? [];
  }

  Future<MapDataQueryLivestreamSchedule> getFirstSchedule() async {
    try {
      Query<Map<String, dynamic>> query = queryDataCollection.orderBy('start_time').where("status", isEqualTo: "livestreaming").limit(1);
      QuerySnapshot<Map<String, dynamic>> querySnapshot = await query.get();
      if (querySnapshot.docs.isNotEmpty) {
        LivestreamScheduleModel livestreamScheduleModel = LivestreamScheduleModel.fromJson(querySnapshot.docs.first.data());
        print("livestreamScheduleModellivestreamScheduleModel: ${livestreamScheduleModel.toJson()}");
        MapDataQueryLivestreamSchedule responseData = MapDataQueryLivestreamSchedule<DocumentSnapshot>(
            data: [livestreamScheduleModel.copyWith(id: querySnapshot.docs.first.id)],
            startAfterDoc: (querySnapshot.docs.isNotEmpty) ? querySnapshot.docs.first : null,
            endBeforeDoc: (querySnapshot.docs.isNotEmpty) ? querySnapshot.docs.first : null);
        return responseData;
      } else {
        return MapDataQueryLivestreamSchedule(data: []);
      }
    } catch (e) {
      print("Loi: $e");
      return MapDataQueryLivestreamSchedule(data: []);
    }
  }

  Future<MapDataQueryLivestreamSchedule> getLivestreamScheduleAfter({DocumentSnapshot? startAfterDoc}) async {
    try {
      Query<Map<String, dynamic>> query = queryDataCollection.orderBy('start_time').limit(20);
      if (startAfterDoc != null) {
        query = query.startAfterDocument(startAfterDoc);
      }
      QuerySnapshot<Map<String, dynamic>> querySnapshot = await query.get();

      List<LivestreamScheduleModel> data = [];
      for (var doc in querySnapshot.docs) {
        LivestreamScheduleModel livestreamScheduleModel = LivestreamScheduleModel.fromJson(doc.data());
        data.add(livestreamScheduleModel.copyWith(id: doc.id));
      }
      MapDataQueryLivestreamSchedule responseData = MapDataQueryLivestreamSchedule<DocumentSnapshot>(
          data: data, startAfterDoc: (querySnapshot.docs.isNotEmpty) ? querySnapshot.docs.last : null);
      return responseData;
    } catch (e) {
      print("Loi: $e");
      return MapDataQueryLivestreamSchedule(data: []);
    }
  }

  Future<MapDataQueryLivestreamSchedule> getLivestreamScheduleEnd({DocumentSnapshot? startAfterDoc}) async {
    try {
      Query<Map<String, dynamic>> query = queryDataCollection.orderBy('start_time', descending: true).limit(20);
      if (startAfterDoc != null) {
        query = query.startAtDocument(startAfterDoc);
      }
      QuerySnapshot<Map<String, dynamic>> querySnapshot = await query.get();
      List<LivestreamScheduleModel> data = [];
      if (querySnapshot.docs.isNotEmpty) {
        for (var i = querySnapshot.docs.length - 1; i > 0; i--) {
          LivestreamScheduleModel livestreamScheduleModel = LivestreamScheduleModel.fromJson(querySnapshot.docs[i].data());
          data.add(livestreamScheduleModel.copyWith(id: querySnapshot.docs[i].id));
        }
      }

      MapDataQueryLivestreamSchedule responseData = MapDataQueryLivestreamSchedule<DocumentSnapshot>(
          data: data, endBeforeDoc: (querySnapshot.docs.isNotEmpty) ? querySnapshot.docs.last : null);
      return responseData;
    } catch (e) {
      print("Loi: $e");
      return MapDataQueryLivestreamSchedule(data: []);
    }
  }

  Stream<LivestreamScheduleModel> streamLivestreamScheduleModel(String id) {
    CollectionReference<Map<String, dynamic>> dataCollection = FirebaseFirestore.instance.collection('setting/schedule/data');
    return dataCollection.doc(id).snapshots().map((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        LivestreamScheduleModel livestreamScheduleModel = LivestreamScheduleModel.fromJson(snapshot.data() ?? {});
        return livestreamScheduleModel.copyWith(id: id);
      }
      return LivestreamScheduleModel();
    });
  }

  Future<String> getDateSchedule() async {
    try {
      var result = await FirebaseFirestore.instance.collection("setting").doc("schedule").get();
      var data = result.data();
      if (data != null && data.containsKey("date")) {
        return data['date'].toString();
      } else {
        return "";
      }
    } catch (e) {
      print("Loi: $e");
      return "";
    }
  }

  Stream<String> streamTimeSchedule() {
    return FirebaseFirestore.instance.collection("setting").doc("schedule").snapshots().map((snapshot) {
      if (snapshot.exists && snapshot.data()!.containsKey("date")) {
        return snapshot["date"].toString();
      }
      return "";
    });
  }

  Future<RoomModel> getRoomModel({required String token, required int idRoom}) async {
    var response = await get<ResponseGetRoomModel>(
      route: 'rooms/$idRoom',
      headers: {"Authorization": token, "Content-Type": "application/json"},
      onConvert: (mapData) {
        print("mapData: $mapData");
        return ResponseGetRoomModel.fromJson(mapData ?? {});
      },
    );
    return response?.data?.data ?? RoomModel();
  }

  Future<LivestreamScheduleStatus> getlivestreamScheduleModelStatus(String? id) async {
    try {
      var result = await FirebaseFirestore.instance.collection("setting").doc("schedule").collection("data").doc(id ?? "").get();
      var data = result.data();
      LivestreamScheduleModel livestreamScheduleModel = LivestreamScheduleModel.fromJson(data ?? {});
      return livestreamScheduleModel.status ?? LivestreamScheduleStatus.livestreamed;
    } catch (e) {
      return LivestreamScheduleStatus.livestreamed;
    }
  }
}
