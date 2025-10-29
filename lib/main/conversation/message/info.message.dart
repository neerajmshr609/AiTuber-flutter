import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_conversation/conversation.repository.dart';

import 'message/message.mess.dart';
import 'message/messageaudio/message.audio.dart';
import 'message/messageaudio/message.cubit.dart';
import 'message/messageimage/message.image.dart';

class InfoMessage extends StatelessWidget {
  final MessageModel message;
  final bool isAnother;
  const InfoMessage(this.message, {super.key, this.isAnother = false});

  @override
  Widget build(BuildContext context) {
    if (message.type == null) return const SizedBox.shrink();
    switch (message.type!) {
      case MessageType.audio:
        return isAnother
            ? DecorationAnotherNormal(
                child: BlocProvider(
                  create: (context) => MessageAudioCubit(
                      context.read<ConversationRepository>(),
                      message.linkFile ?? ''),
                  child: MessageAudio(message: message, isAnother: isAnother),
                ),
              )
            : DecorationOwnNormal(
                child: BlocProvider(
                  create: (context) => MessageAudioCubit(
                      context.read<ConversationRepository>(),
                      message.fileName ?? ''),
                  child: MessageAudio(message: message, isAnother: isAnother),
                ),
              );
      case MessageType.text:
        return isAnother
            ? DecorationAnotherNormal(child: MessageMess(message, isAnother))
            : DecorationOwnNormal(child: MessageMess(message, isAnother));
      case MessageType.image:
        return isAnother
            ? DecorationMedia(
                child: MessageImage(message: message, isAnother: isAnother))
            : DecorationMedia(
                child: MessageImage(message: message, isAnother: isAnother));
    }
  }
}

class DecorationAnotherNormal extends StatelessWidget {
  final Widget child;

  const DecorationAnotherNormal({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: CustomPaint(
            painter: PainterAnotherMessageTail(),
            child: const SizedBox(
              width: 8,
              height: 10,
            ),
          ),
        ),
        Container(
            constraints: const BoxConstraints(minWidth: 50, maxWidth: 200),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16)),
            padding:
                const EdgeInsets.only(left: 20, top: 10, bottom: 10, right: 6),
            child: child),
      ],
    );
  }
}

class DecorationOwnNormal extends StatelessWidget {
  final Widget child;

  const DecorationOwnNormal({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            constraints: const BoxConstraints(minWidth: 50, maxWidth: 200),
            decoration: BoxDecoration(
                color: const Color(0xfff5bfd1),
                borderRadius: BorderRadius.circular(16)),
            padding:
                const EdgeInsets.only(left: 15, top: 10, bottom: 10, right: 15),
            child: child),
        Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: CustomPaint(
            painter: PainterOwnMessageTail(),
            child: const SizedBox(
              width: 8,
              height: 10,
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        )
      ],
    );
  }
}

class DecorationMedia extends StatelessWidget {
  final Widget child;

  const DecorationMedia({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: ClipRRect(borderRadius: BorderRadius.circular(8), child: child),
      ),
    );
  }
}

class PainterOwnMessageTail extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();

    // Path number 1

    paint.color = const Color(0xfff5bfd1);
    path = Path();
    path.moveTo(-size.width * 0.08, size.height * 0.37);
    path.cubicTo(-size.width * 0.08, size.height * 0.37, size.width * 0.6,
        size.height / 2, size.width, 0);
    path.cubicTo(size.width, 0, size.width * 0.6, size.height * 1, 0,
        size.height * 1.1);
    path.cubicTo(0, size.height * 1.1, -size.width * 1.02, size.height * 0.37,
        -size.width * 0.08, size.height * 0.37);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class PainterAnotherMessageTail extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();

    // Path number 1

    paint.color = Colors.white;
    path = Path();
    path.moveTo(size.width * 1.8, size.height * 0.37);
    path.cubicTo(size.width * 1.8, size.height * 0.37, size.width * 0.4,
        size.height / 2, 0, 0);
    path.cubicTo(
        0, 0, size.width * 0.3, size.height, size.width, size.height * 1.1);
    path.cubicTo(size.width, size.height * 1.1, size.width * 2,
        size.height * 0.37, size.width * 0.92, size.height * 0.2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
