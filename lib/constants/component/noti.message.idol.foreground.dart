import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/firemessage.dart';
import 'package:models/models.dart';

import 'noti.livestream.idol.foreground.dart';

class DialogNotiMessageForeground extends StatelessWidget {
  final TypeNotification typeNotification;
  final ConversationModel conversationModel;
  final Function() onTapButton;
  final BuildContext currentContext;
  const DialogNotiMessageForeground(
      {super.key,
      required this.conversationModel,
      required this.onTapButton,
      required this.currentContext,
      required this.typeNotification});

  @override
  Widget build(BuildContext context) {
    return DialogNotification(
      nameIdol: conversationModel.idol?.idolName ?? "",
      content: (typeNotification == TypeNotification.sendMessagePrivate)
          ? "ちゃんから\nメッセージが届きました"
          : (typeNotification == TypeNotification.sendVoicePrivate)
              ? "ちゃんから\nボイスメッセージが届きました"
              : "",
      avatarPath: conversationModel.idol?.avatarPath ?? '',
      titleButton: "確認する",
      onTapButton: onTapButton,
      currentContext: currentContext,
    );
  }
}
