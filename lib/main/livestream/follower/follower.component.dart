// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/convert/number.convert.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

import '../../../constants/button.not.click.multi.dart';
import '../../../constants/strings/string.asset.dart';
import '../livestream.cubit.dart';
import '../livestream.cubit.state.dart';

class FollowerComponent extends StatelessWidget {
  final IdolModel idol;
  const FollowerComponent({super.key, required this.idol});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LivestreamCubit, LivestreamCubitState>(
      builder: (context, state) {
        return Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                const SizedBox(
                  width: 5,
                ),
                Column(
                  children: [
                    const SizedBox(
                      height: 4,
                    ),
                    Text(state.idolModel?.idolName ?? '',
                        style: MyTextStyle.body2.copyWith(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(
                      height: 2,
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Text(formatNumber(state.idolModel?.followerCount ?? 0),
                        style: MyTextStyle.body2.copyWith(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(
                  width: 5,
                ),
                ButtonNotClickMulti(
                    onTap: () async {
                      if (state.idolModel != null &&
                          state.idolModel?.followed != true) {
                        await context
                            .read<LivestreamCubit>()
                            .followIdol(state.idolModel ?? IdolModel());
                      } else {
                        await context
                            .read<LivestreamCubit>()
                            .unFollowIdol(state.idolModel ?? IdolModel());
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      width: 85,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: (state.idolModel != null &&
                                state.idolModel?.followed != true)
                            ? null
                            : Colors.white,
                        gradient: (state.idolModel != null &&
                                state.idolModel?.followed != true)
                            ? MyGradient.gradientMain
                            : null,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: (state.idolModel != null &&
                              state.idolModel?.followed != true)
                          ? Text(MyString.followString,
                              style: MyTextStyle.body1.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500))
                          : GradientText(MyString.unFollowString,
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFa136f0),
                                  Color(0xFFe278b1),
                                ],
                                stops: [0.5, 1],
                                transform: GradientRotation(120),
                              ),
                              style: MyTextStyle.body1.copyWith(
                                  fontSize: 14, fontWeight: FontWeight.w500)),
                    ))
              ],
            ));
      },
    );
  }
}
