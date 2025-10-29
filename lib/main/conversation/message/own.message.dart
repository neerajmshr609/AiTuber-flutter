import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/avar.dart';
import 'package:models/src/message.model.dart';

import 'info.message.dart';

class OwnMessage extends StatelessWidget {
  final MessageModel message;
  final bool isShowTime;
  const OwnMessage(this.message, {super.key, required this.isShowTime});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(child: SizedBox.shrink()),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: InfoMessage(message),
        ),
        const ClipOval(child: SizedBox(width: 46, height: 46, child: Avar())),
        const SizedBox(width: 20,)
      ],
    );
  }
}
