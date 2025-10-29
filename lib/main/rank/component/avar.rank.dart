import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:models/models.dart';


class AvarRank extends StatelessWidget {
  final IdolModel idol;
  final int position;

  const AvarRank({super.key, required this.idol, required this.position});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: position.sizeRankAvar.width,
      height: position.sizeRankAvar.height,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
          color: position.colorBorderRankAvar,
          shape: BoxShape.circle,
          border: Border.fromBorderSide(
              BorderSide(color: position.colorBorderRankAvar, width: 2)),
          boxShadow: const [MyBoxShadow.shadowRank]),
      child: AvarNormal(avar: idol.avatarPath),
    );
  }
}

extension _PositionExtension on int {
  Size get sizeRankAvar {
    if (this == 0) {
      return const Size(150, 150);
    }
    return const Size(120, 120);
  }

  Color get colorBorderRankAvar {
    if (this == 0) {
      return const Color(0xFFcd810d);
    }
    if (this == 1) {
      return const Color(0xFFb9aea8);
    }
    if (this == 2) {
      return const Color(0xFF9b8567);
    }
    return Colors.transparent;
  }
}
