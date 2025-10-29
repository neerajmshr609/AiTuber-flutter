import 'package:models/models.dart';
import 'package:service_home/home.service.dart';
import 'package:service_idol/service_idol.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:service_livestream/livestream.service.dart';

class HomeRepository {
  final HomeService _homeService;
  final IdolService _idolService;
  final LivestreamService _livestreamService;
  final onePageItem = 20;
  int currentPageRoom = 1;
  int currentPageFollow = 1;
  HomeRepository({HomeService? homeService, IdolService? idolService, LivestreamService? livestreamService})
      : _homeService = homeService ?? HomeService(),
        _idolService = idolService ?? IdolService(),
        _livestreamService = livestreamService ?? LivestreamService();

  Future<List<RoomModel>> getListLiveRoom(String token) async {
    currentPageRoom = 1;
    return _homeService.getListLiveRoom(token, currentPageRoom);
  }

  Future<List<RoomModel>> loadListLiveRoomMore(String token) async {
    currentPageRoom++;
    return _homeService.getListLiveRoom(token, currentPageRoom);
  }

  Future<List<RoomModel>> getListFollow(String token) async {
    currentPageFollow = 1;
    return _idolService.getListFollow(token, currentPageFollow);
  }

  Future<List<RoomModel>> loadListFollowMore(String token) async {
    currentPageFollow++;
    return _idolService.getListFollow(token, currentPageFollow);
  }

  Future<MapDataQueryLivestreamSchedule> getLivestreamScheduleAfter({DocumentSnapshot? startAfterDoc}) async {
    return await _homeService.getLivestreamScheduleAfter(startAfterDoc: startAfterDoc);
  }

  Future<MapDataQueryLivestreamSchedule> getLivestreamScheduleEnd({DocumentSnapshot? endBeforeDoc}) async {
    return await _homeService.getLivestreamScheduleEnd(startAfterDoc: endBeforeDoc);
  }

  Future<MapDataQueryLivestreamSchedule> getFirstSchedule() async {
    return await _homeService.getFirstSchedule();
  }

  Future<String> getDateSchedule() async {
    return await _homeService.getDateSchedule();
  }

  Stream<LivestreamScheduleModel> streamLivestreamSchedule(String id) {
    return _homeService.streamLivestreamScheduleModel(id);
  }

  Stream<bool> streamRoomStatus(int idolID) {
    return _livestreamService.streamRoomStatus(idolID);
  }

  Stream<String> streamTimeSchedule() {
    return _homeService.streamTimeSchedule();
  }

  Future<RoomModel> getRoomModel({required String token, required int idRoom}) async {
    return await _homeService.getRoomModel(token: token, idRoom: idRoom);
  }

  Future<LivestreamScheduleStatus> getlivestreamScheduleModelStatus(String? id) async{
    return await _homeService.getlivestreamScheduleModelStatus(id);
  }
}
