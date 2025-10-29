import 'package:models/models.dart';
import 'package:service_base/service_base.dart';

import 'model/response.list.notification.model.dart';
import 'model/response.notification.model.dart';
import 'model/response.unseen.notification.mode.dart';

class NotificationService extends BaseService {
  Future<UnSeenNoticationModel> getUnSeenNotification(
      {required String token}) async {
    UnSeenNoticationModel unSeenNoticationModel =
        UnSeenNoticationModel(all: 0, user: 0, campaign: 0);
    try {
      var responseData = await get<ResponseUnSeenNotificationModel>(
        route: "notifications/unseen_count",
        onConvert: (data) {
          print(data);
          return ResponseUnSeenNotificationModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseData != null && responseData.status == 'success') {
        return responseData.data ?? unSeenNoticationModel;
      }
    } catch (e) {
      print("Loi: $e");
    }
    return unSeenNoticationModel;
  }

  Future<List<NoticationModel>> getListNotification(
      {required String token,
      required TypeNotifyStatus typeNotifyStatus,
      required int page}) async {
    try {
      var responseData = await get<ResponseListNotificationModel>(
        route: "notifications?type=${typeNotifyStatus.valueCallApi}&page=$page",
        onConvert: (data) {
          print(data);
          return ResponseListNotificationModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseData != null && responseData.status == 'success') {
        return responseData.data ?? [];
      }
    } catch (e) {
      print("Loi: $e");
    }
    return [];
  }

  Future<void> readNotification(
      {required String token, required int idNotification}) async {
    try {
      await postBodyString(
        api: "notifications/seen_notify",
        body: {"notify_id": idNotification},
        onConvert: (data) {},
        headers: {'Authorization': 'Bearer $token'},
      );
    } catch (e) {
      print("Loi: $e");
    }
  }

  Future<NoticationModel?> getNotificationById(
      {required String token, required int idNotify}) async {
    try {
      var responseData = await get<ResponseNotificationModel>(
        route: "notifications/$idNotify",
        onConvert: (data) {
          print(data);
          return ResponseNotificationModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseData != null && responseData.status == 'success') {
        return responseData.data;
      }
    } catch (e) {
      print("Loi: $e");
    }
    return null;
  }
}
