// TODO: Put public facing types in this file.

import 'package:models/models.dart';
import 'package:service_notification/service_notification.dart';

/// Checks if you are awesome. Spoiler: you are.
class NotificationRepository {
  final NotificationService notificationService;
  int currentPage = 1;
  NotificationRepository({NotificationService? notificationService})
      : notificationService = notificationService ?? NotificationService();

  Future<UnSeenNoticationModel> getUnSeenNotification(
      {required String token}) async {
    return await notificationService.getUnSeenNotification(token: token);
  }

  Future<List<NoticationModel>> getListNotification(
      {required String token,
      required TypeNotifyStatus typeNotifyStatus}) async {
    currentPage = 1;
    return await notificationService.getListNotification(
        token: token, typeNotifyStatus: typeNotifyStatus, page: currentPage);
  }

  Future<List<NoticationModel>> getListNotificationMore(
      {required String token,
      required TypeNotifyStatus typeNotifyStatus}) async {
    currentPage++;
    return await notificationService.getListNotification(
        token: token, typeNotifyStatus: typeNotifyStatus, page: currentPage);
  }

  Future<void> readNotification(
      {required String token, required int idNotification}) async {
    return await notificationService.readNotification(
        token: token, idNotification: idNotification);
  }

  Future<List<NoticationModel>> getListNotificationWhenHaveNewNotify(
      {required String token,
      required TypeNotifyStatus typeNotifyStatus}) async {
    return await notificationService.getListNotification(
        token: token, typeNotifyStatus: typeNotifyStatus, page: 1);
  }

  Future<NoticationModel?> getNotificationById(
      {required String token, required int idNotify}) async {
    return await notificationService.getNotificationById(
        token: token, idNotify: idNotify);
  }
}
