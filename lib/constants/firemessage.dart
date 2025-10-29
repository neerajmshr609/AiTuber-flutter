// ignore_for_file: unnecessary_brace_in_string_interps, avoid_print, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:ivy_influencer/constants/component/noti.livestream.idol.foreground.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/main.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/conversation/list.conversation.cubit.dart';
import 'package:ivy_influencer/main/cubit/checkpopup/check.popup.cubit.dart';
import 'package:ivy_influencer/main/cubit/current.idol.chat.cubit.dart';
import 'package:ivy_influencer/main/cubit/current.idol.stream.cubit.dart';
import 'package:ivy_influencer/main/cubit/messunseen/mess.unseen.cubit.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:ivy_influencer/main/listnotification/list.notification.cubit.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:ivy_influencer/main/main.cubit.state.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_notification/repository_notification.dart';

import 'component/noti.message.idol.foreground.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // title
  description: 'This channel is used for important notifications.', // description
  importance: Importance.max,
);

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('app_icon');
const DarwinInitializationSettings initializationSettingsDarwin =
    DarwinInitializationSettings(onDidReceiveLocalNotification: onDidReceiveLocalNotification);

const InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid, iOS: initializationSettingsDarwin, macOS: initializationSettingsDarwin);

Future onDidReceiveLocalNotification(int? id, String? title, String? body, String? payload) async {
  print('title');
  print('payload');
}

class FireMessage {
  @pragma('vm:entry-point')
  static Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print("Handling a background message");
    // handleData(message);

    print('Handling a background message ${message.messageId}');
  }

  static final AuthenticationRepository authenticationRepository = AuthenticationRepository();
  static var firebaseCloudMessaging = FirebaseMessaging.instance;
  static void registerFirebase() async {
    var settings = await firebaseCloudMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestPermission();
    print('User granted permission: ${settings.authorizationStatus}');
    FirebaseMessaging.onBackgroundMessage(FireMessage.firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen((message) {
      handleDataInApp(message);
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handleData(message);
    });
    checkOpenAppFromTerminate();
  }

  static Future<void> registerToken() async {
    try {
      if (Platform.isIOS) {
        await firebaseCloudMessaging.requestPermission(provisional: true);
      } else {}
      await firebaseCloudMessaging.getToken().then((token) async {
        print("token firebase $token");
        authenticationRepository.updateTokenFirebase(token);
      });
    } catch (e) {
      print(e);
    }
  }

  static void removeToken(String? id) async {
    await firebaseCloudMessaging.getToken().then((value) async {});
  }

  static void checkOpenAppFromTerminate() async {
    var initialMessage = await firebaseCloudMessaging.getInitialMessage();
    print('terminal ${jsonEncode(initialMessage?.data ?? {})}');
    print('terminal1 ${jsonEncode(initialMessage.toString())}');
    if (initialMessage != null) {
      Future.delayed(const Duration(seconds: 4)).then((value) {
        handleData(initialMessage);
        return;
      });
    }
  }

  static void onDidReceiveNotificationResponse(NotificationResponse details) async {
    if (details.payload != null) {}
  }

  static void notificationTapBackground(NotificationResponse details) {
    print("abc: ${details.notificationResponseType}");
  }

  static void handleData(
    RemoteMessage message,
  ) async {
    print("message messs ${message.data}");
    NotiConvertModel notiConvertModel = NotiConvertModel.fromJson(message.data);
    if (myKey.currentContext != null) {
      myKey.currentContext?.read<ListNotificationCubit>().haveNewNotification(int.tryParse(notiConvertModel.id ?? "") ?? 0);
    }
    if (notiConvertModel.type?.toTypeNotification() == TypeNotification.startLiveStream) {
      RoomModel roomModel = RoomModel.fromJsonToNotification(jsonDecode((notiConvertModel.data ?? "")));
      checkShowDialogNotiLivestream(roomModel);
    } else if (notiConvertModel.type?.toTypeNotification() == TypeNotification.sendMessagePrivate) {
      await addBadge(int.tryParse(notiConvertModel.badge ?? "") ?? 0);
      ConversationModel conversationModel = ConversationModel.fromJson(jsonDecode((notiConvertModel.data ?? "")));
      if (myKey.currentContext != null) {
        myKey.currentContext!.popUntilPath(MainRouterPath.routerMain);
        myKey.currentContext!
            .read<MainCubit>()
            .selectBottomBar(conversationModel: conversationModel, page: 5, pageNumberGoToConversation: null);
      }
    }
  }

  static void handleDataInApp(RemoteMessage message) async {
    print("message ${message.data}");
    NotiConvertModel notiConvertModel = NotiConvertModel.fromJson(message.data);
    RoomModel roomModel = RoomModel.fromJsonToNotification(json.decode(notiConvertModel.data ?? ""));
    if (notiConvertModel.type?.toTypeNotification() == TypeNotification.startLiveStream) {
      checkShowDialogNotiLivestream(roomModel);
    } else if (notiConvertModel.type?.toTypeNotification() == TypeNotification.sendMessagePrivate ||
        notiConvertModel.type?.toTypeNotification() == TypeNotification.sendVoicePrivate) {
      checkShowDialogNotiMessage(notiConvertModel);
    }
    myKey.currentContext?.read<ListNotificationCubit>().haveNewNotification(int.tryParse(notiConvertModel.id ?? "") ?? 0);
    myKey.currentContext?.read<ListConversationCubit>().getListConverSations();
    // await addBadge(int.tryParse(notiConvertModel.badge ?? "") ?? 0);
  }

  static void checkShowDialogNotiMessage(NotiConvertModel notiConvertModel) async {
    ConversationModel conversationModel = ConversationModel.fromJson(jsonDecode((notiConvertModel.data ?? "")));
    if (myKey.currentContext != null) {
      var checkPopupShow = myKey.currentContext!.read<CheckPopupCubit>().state.isOpen;
      if (checkPopupShow) {
        myKey.currentContext!.read<CheckPopupCubit>().closePopup();
      }
      await Future.delayed(const Duration(milliseconds: 100));
      var currentIdolId = myKey.currentContext!.read<CurrentIdolChatCubit>().state;
      var isRouterMain = MyNavigatorObserver.listRoute.last == MainRouterPath.routerMain;
      var pageNumber = myKey.currentContext?.read<MainCubit>().state.pageNumber;
      if (isRouterMain && pageNumber == MainPageTab.conversation.index && currentIdolId == conversationModel.idol?.id) {
        //Xử lý đọc hông báo khi đang ở màn coversation
        var token = await MySharedPreferences.getToken();
        await myKey.currentContext!
            .read<NotificationRepository>()
            .readNotification(token: token, idNotification: int.tryParse(notiConvertModel.id ?? "") ?? 0);
        myKey.currentContext?.read<NotifyUnseenCubit>().getUnSeeenNotification();
        return;
      }
      showDialog(
        context: myKey.currentContext!,
        builder: (context) {
          return DialogNotiMessageForeground(
            typeNotification: notiConvertModel.type!.toTypeNotification(),
            currentContext: myKey.currentContext!,
            conversationModel: conversationModel,
            onTapButton: () {
              Navigator.pop(context);
              myKey.currentContext!.popUntilPath(MainRouterPath.routerMain);
              myKey.currentContext!
                  .read<MainCubit>()
                  .selectBottomBar(conversationModel: conversationModel, page: 5, pageNumberGoToConversation: null);
            },
          );
        },
      );
      myKey.currentContext?.read<MessUnseenCubit>().getMessageUnSeeen();
      myKey.currentContext?.read<NotifyUnseenCubit>().getUnSeeenNotification();
    }
  }

  static void checkShowDialogNotiLivestream(RoomModel roomModel) async {
    if (myKey.currentContext != null) {
      var checkPopupShow = myKey.currentContext!.read<CheckPopupCubit>().state.isOpen;
      if (checkPopupShow) {
        myKey.currentContext!.read<CheckPopupCubit>().closePopup();
      }
      await Future.delayed(const Duration(milliseconds: 100));
      var currentLiveStreamId = myKey.currentContext!.read<CurrentIdolStreamCubit>().state;
      var isMain = MyNavigatorObserver.listRoute.last == MainRouterPath.routerMain;
      if (myKey.currentContext?.read<MainCubit>().state.pageNumber == 0 && isMain) {
        showDialog(
          context: myKey.currentContext!,
          builder: (context) {
            return DialogNotiLivestreamForeground(
                currentContext: myKey.currentContext!, roomModel: roomModel, currentIdolId: currentLiveStreamId);
          },
        );
      }
      myKey.currentContext?.read<MessUnseenCubit>().getMessageUnSeeen();
      myKey.currentContext?.read<NotifyUnseenCubit>().getUnSeeenNotification();
    }
  }

  static Future<void> addBadge(int number) async {
    await FlutterAppBadger.updateBadgeCount(number);
  }

  static void subscribeToTopic() async {
    try {
      var user = myKey.currentContext?.read<AuthenticationRepository>().currentUser;
      if (user != null) {
        print("Topic: userId_${user.id}");
        await FirebaseMessaging.instance.subscribeToTopic("userId_${user.id}").onError((error, stackTrace) => print("error: $error"));
        await FirebaseMessaging.instance.subscribeToTopic("liveStream").onError((error, stackTrace) => print("error: $error"));
      } else {
        await Future.delayed(const Duration(seconds: 3));
        var userGet = myKey.currentContext?.read<AuthenticationRepository>().currentUser;
        await FirebaseMessaging.instance.subscribeToTopic("userId_${userGet?.id}").onError((error, stackTrace) => print("error: $error"));
        await FirebaseMessaging.instance.subscribeToTopic("liveStream").onError((error, stackTrace) => print("error: $error"));
      }
    } catch (e) {
      print("topic error: $e");
    }
  }

  static void unsubscribeFromTopic() async {
    try {
      var user = myKey.currentContext?.read<AuthenticationRepository>().currentUser;
      print("Topic: userId_${user?.id}");
      await FirebaseMessaging.instance.unsubscribeFromTopic("userId_${user?.id}");
      await FirebaseMessaging.instance.unsubscribeFromTopic("liveStream");
    } catch (e) {
      print("topic error: $e");
    }
  }

  static void unsubscribeFromTopicLiveStream() async {
    try {
      var user = myKey.currentContext?.read<AuthenticationRepository>().currentUser;
      print("Topic: userId_${user?.id}");
      await FirebaseMessaging.instance.unsubscribeFromTopic("liveStream");
    } catch (e) {
      print("topic error: $e");
    }
  }
}

enum TypeNotification { startLiveStream, sendMessagePrivate, sendVoicePrivate, none }

extension StringToTypeNotification on String {
  TypeNotification toTypeNotification() {
    switch (this) {
      case "start_live_stream":
        return TypeNotification.startLiveStream;
      case "send_message_private":
        return TypeNotification.sendMessagePrivate;
      case "send_voice_private":
        return TypeNotification.sendVoicePrivate;
      default:
        return TypeNotification.none;
    }
  }
}
