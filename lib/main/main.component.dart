import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants/color/color.asset.dart';
import '../constants/textstyle/text.style.asset.dart';
import 'cubit/messunseen/mess.unseen.cubit.dart';

class NotifiMessage extends StatelessWidget {
  const NotifiMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MessUnseenCubit, int>(
      builder: (context, messUnseen) {
        if (messUnseen == 0) return const SizedBox.shrink();
        var text = messUnseen.toString();
        if (messUnseen > 20) {
          text = '20+';
        }
        return Positioned(
          right: -8,
          top: -3,
          child: Container(
              width: 20,
              alignment: Alignment.center,
              height: 20,
              padding: const EdgeInsets.only(left: 1, right: 1, top: 1),
              decoration: const BoxDecoration(
                color: MyColor.otherDanger,
                shape: BoxShape.circle,
              ),
              child: FittedBox(
                child: Text(
                  text,
                  style: MyTextStyle.caption
                      .copyWith(color: Colors.white, height: 1),
                ),
              )),
        );
      },
    );
  }
}
