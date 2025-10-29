import 'package:models/models.dart';
import 'package:service_socket/service_socket.dart';

class SocketRepository {
  static init(int? userId) {
    ServiceSocket.init(userId);
  }

  static Stream<String> get url => ServiceSocket.url;
  static Stream<Map<dynamic, dynamic>> get mora => ServiceSocket.mora;
  static Stream<IdolDataVoiceModel> get idolData => ServiceSocket.idolData;

  static void disconnect() {
    ServiceSocket.disconnect();
  }

  static void listenIdol(int? idolId) {
    ServiceSocket.listenIdol(idolId);
    ServiceSocket.listenIdolData(idolId);
  }

  static void cancelListenIdol(int? idolId) {
    ServiceSocket.cancelListenIdol(idolId);
  }

  static void joinRoom(String token, int? idolId) {
    ServiceSocket.joinRoom(token, idolId);
  }

  static void reJoinRoom(String token, int? idolId) {
    ServiceSocket.reJoinRoom(token, idolId);
  }

  static void outRoom(String token, int? idolId) {
    ServiceSocket.outRoom(token, idolId);
  }

  static void startUse(String token) {
     ServiceSocket.startUseApp(token);
  }

  static void cancelUser(String token) {
    ServiceSocket.cancelUseApp(token);
  }

  static void stopUseApp() {
    ServiceSocket.stopUseApp();

  }
}
