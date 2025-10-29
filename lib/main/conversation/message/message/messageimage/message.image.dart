import 'package:flutter/material.dart';
import 'package:models/src/message.model.dart';

class MessageImage extends StatelessWidget {
  final MessageModel message;
  final bool isAnother;
  const MessageImage(
      {super.key, required this.message, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 162),
      child: Image.network(message.trueLink),
    );
  }
}
