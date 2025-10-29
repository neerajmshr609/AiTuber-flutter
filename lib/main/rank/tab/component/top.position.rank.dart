import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../constants/assets/image.asset.dart';

class TopPositionRank extends StatelessWidget {
  final int position;

  const TopPositionRank(this.position, {super.key});

  @override
  Widget build(BuildContext context) {
    if (position == 0) {
      return IconKing(
        colors: const [
          Color(0xFFfeed28),
          Color(0xFFce820d),
          Color(0xFFe4b742),
        ],
        size: const Size(50, 28),
        position: position,
      );
    }
    if (position == 1) {
      return IconKing(
        colors: const [
          Color(0xFFe8e8e8),
          Color(0xFF727272),
          Color(0xFFbbb9ba),
        ],
        size: const Size(36, 28),
        position: position,
      );
    }
    if (position == 2) {
      return IconKing(
        colors: const [
          Color(0xFFf4e4c1),
          Color(0xFF64482c),
          Color(0xFFb58352),
        ],
        size: const Size(36, 28),
        position: position,
      );
    }
    return Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFc9c9cb), Color(0xFF8e8e92), Color(0xFF8e8e92)],
              stops: [0.5, 0.55, 1]),
        ),
        child: Text((position + 1).toString(),
            style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.bold)));
  }
}

class IconKing extends StatelessWidget {
  final List<Color> colors;
  final int position;
  final Size size;
  const IconKing(
      {super.key,
      required this.colors,
      required this.size,
      required this.position});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      child: Stack(
        children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (Rect bounds) {
              return ui.Gradient.linear(bounds.centerLeft, bounds.centerRight,
                  colors, [0.05, 0.80, 1]);
            },
            child: Image.asset(
              MyImageAsset.rankKingIcon,
              color: Colors.white,
            ),
          ),
          Positioned.fill(
              child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Text((position + 1).toString(),
                      style: TextStyle(
                          fontSize: size.width / 3,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)))),
        ],
      ),
    );
  }
}
