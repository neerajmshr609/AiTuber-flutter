import 'package:flutter/material.dart';
import 'package:models/src/message.model.dart';

import '../../../../constants/textstyle/text.style.asset.dart';

class MessageMess extends StatelessWidget {
  final MessageModel message;
  final bool isAnother;
  const MessageMess(this.message, this.isAnother, {super.key});

  @override
  Widget build(BuildContext context) {
    if (isAnother) {
      return Text(
        message.message ?? '',
        style: MyTextStyle.body2.copyWith(height: 1.2, fontSize: 12, fontWeight: FontWeight.w500),
      );
    }
    return Text(
      message.message ?? '',
      style: MyTextStyle.body2
          .copyWith(color: const Color(0xFF363636), height: 1.2, fontSize: 12, fontWeight: FontWeight.w500),
    );
  }
}
