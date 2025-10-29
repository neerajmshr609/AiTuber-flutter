import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:models/models.dart';
import 'package:rxdart/subjects.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class ServiceSocket {
  static IO.Socket? socket;
  static WebSocket? socketRoom;
  static WebSocket? socketUseApp;
  static int? currentUserId;
  static final PublishSubject<String> _url = PublishSubject<String>();
  static final PublishSubject<Map<dynamic, dynamic>> _mora =
      PublishSubject<Map<dynamic, dynamic>>();

  static final PublishSubject<IdolDataVoiceModel> _idolData =
      PublishSubject<IdolDataVoiceModel>();
  static Stream<String> get url {
    return _url.stream;
  }

  static Stream<IdolDataVoiceModel> get idolData {
    return _idolData.stream;
  }

  static Stream<Map<dynamic, dynamic>> get mora {
    return _mora.stream;
  }

  static init(int? userId) {
    currentUserId = userId;
    socket = IO.io(
        hostNodejs,
        IO.OptionBuilder()
            .setQuery({'userID': userId})
            .setTransports(["websocket"])
            .disableAutoConnect()
            .build());
    socket?.onConnect((_) {
      print('connect');
    });

    socket?.onDisconnect((_) => print('disconnect'));

    socket?.connect();
  }

  static void disconnect() {
    if (currentUserId != null) {
      socket?.disconnect();
    }
  }

  static void listenIdol(int? idolId) {
    print('playVoice$idolId');
    socket?.on('playVoice$idolId', (mora) {
      print('voiceData $mora');
      if (mora != null) {
        _mora.add(mora);
      }
    });
  }

  static void listenIdolData(int? idolId) {
    print('dataVoice$idolId');
    socket?.on('dataVoice$idolId', (data) {
      var idolData = IdolDataVoiceModel.fromJson(data);
      _idolData.add(idolData);
    });
  }

  static void cancelListenIdol(int? idolId) {
    socket?.off('playVoice$idolId');
    socket?.off('dataVoice$idolId');
  }

  static void outOfRoom(String? conversationId) {
    socket?.emit(
        'outConversation', jsonEncode([conversationId, currentUserId]));
  }

  static void startUseApp(String token) async {
    socketUseApp = await WebSocket.connect(
      'wss://pcumedh3ka.execute-api.ap-northeast-1.amazonaws.com/production?startUse=1',
      headers: {'Authorization': token},
    );
  }

  static void cancelUseApp(String token) async {
    socketUseApp = await WebSocket.connect(
      'wss://pcumedh3ka.execute-api.ap-northeast-1.amazonaws.com/production?startUse=0',
      headers: {'Authorization': token},
    );
  }


  static void joinRoom(String token, int? idolId) async {
    socketRoom = await WebSocket.connect(
      'wss://pcumedh3ka.execute-api.ap-northeast-1.amazonaws.com/production?idol=$idolId',
      headers: {'Authorization': token},
    );
  }

  static void reJoinRoom(String token, int? idolId) async {
    outRoom(token, idolId);
    socketRoom = await WebSocket.connect(
      'wss://pcumedh3ka.execute-api.ap-northeast-1.amazonaws.com/production?idol=$idolId&rejoin=1',
      headers: {'Authorization': token},
    );
  }

  static void outRoom(String token, int? idolId) {
    socketRoom?.close();
    socketRoom = null;
  }

  static void stopUseApp() {
    socketUseApp?.close();
    socketUseApp = null;
  }
}
