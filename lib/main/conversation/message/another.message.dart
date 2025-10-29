import 'package:flutter/material.dart';
import 'package:models/models.dart';

import '../../../constants/avar.with.type.contact.dart';
import 'info.message.dart';

class AnotherMessage extends StatelessWidget {
  final MessageModel message;
  final bool isShowAvar;
  final bool isShowTime;
  const AnotherMessage(this.message,
      {super.key, required this.isShowAvar, required this.isShowTime});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (isShowAvar)
            Positioned(
                left: 0,
                top: 0,
                child: SizedBox(
                    width: 46,
                    height: 46,
                    child: AvarNormal(avar: message.createUserImage ?? ''))),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(
                width: 44,
              ),

              Padding(
                padding: const EdgeInsets.only(top:10 ,left: 10),
                child: InfoMessage(
                  message,
                  isAnother: true,
                ),
              ),
              const Expanded(child: SizedBox.shrink()),
            ],
          ),
        ],
      ),
    );
  }
}
