import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/firemessage.dart';
import 'package:repository_socket/socket.repository.dart';

import 'constants/sharepreference/share.preference.dart';
import 'main.dart';

class LifecycleEventHandler extends WidgetsBindingObserver {
  final AsyncCallback? resumeCallBack;
  final AsyncCallback? suspendingCallBack;
  final AsyncCallback? cancelCallBack;
  final bool isCloseServer;

  LifecycleEventHandler(
      {this.resumeCallBack,
      this.suspendingCallBack,
      this.cancelCallBack,
      this.isCloseServer = false});

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    print(state);
    if (state == AppLifecycleState.paused && isCloseServer) {
      await localhostServer.close();
    }
    if (state == AppLifecycleState.resumed) {
      if (resumeCallBack != null) {
        await resumeCallBack!();
      }
      if (!localhostServer.isRunning() && isCloseServer) {
        await localhostServer.start();
      }
    }
    switch (state) {
      case AppLifecycleState.resumed:
        FireMessage.subscribeToTopic();
        var token = await MySharedPreferences.getToken();
        if(token.isNotEmpty){
           SocketRepository.startUse(token);
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        var token = await MySharedPreferences.getToken();
        if(token.isNotEmpty){
           SocketRepository.stopUseApp();
        }
        FireMessage.unsubscribeFromTopicLiveStream();
        if (cancelCallBack != null) {
          await cancelCallBack!();
        }
        break;
      case AppLifecycleState.detached:
        if (suspendingCallBack != null) {
          await suspendingCallBack!();
        }
        break;
    }
  }
}
