import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/src/idol.model.dart';

import '../component/avar.rank.dart';
import '../painter/rank.painter.dart';
import 'component/top.position.rank.dart';
import 'tab.rank.cubit.dart';
import 'tab.rank.cubit.state.dart';

class TabRankComponent extends StatelessWidget {
  final String timeShow;
  const TabRankComponent({super.key, required this.timeShow});

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TabRankCubit>();
    return BlocBuilder<TabRankCubit, TabRankState>(
      bloc: bloc,
      builder: (context, state) {
        if (state.status == TabRankStatus.loading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state.status == TabRankStatus.success) {
          var idols = state.idols;
          if (idols.isEmpty) {
            return const Center(
              child: Text(''),
            );
          }
          var firstIdol = idols[0];
          var anotherIdols = idols.skip(1).toList();
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Text(
                  timeShow,
                  style: MyTextStyle.body1.copyWith(
                      fontSize: 11,
                      color: const Color(0xFF424242),
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  height: 20,
                ),
                ChildIdolRank(firstIdol.rank ?? 0, firstIdol),
                const SizedBox(
                  height: 20,
                ),
                GridView.builder(
                  itemBuilder: (context, index) {
                    var idol = anotherIdols[index];
                    return ChildIdolRank(idol.rank ?? 0, idol);
                  },
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: anotherIdols.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: 1),
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class ChildIdolRank extends StatelessWidget {
  final int position;
  final IdolModel idol;
  const ChildIdolRank(this.position, this.idol, {super.key});

  @override
  Widget build(BuildContext context) {
    if (position == 0) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              TopPositionRank(position),
              const SizedBox(
                height: 5,
              ),
              AvarRank(idol: idol, position: position),
            ],
          ),
          Positioned(
              bottom: 0, left: -5, child: BottomPositionRank(position, idol))
        ],
      );
    }
    return Column(
      children: [
        TopPositionRank(position),
        const SizedBox(
          height: 5,
        ),
        AvarRank(idol: idol, position: position),
        const SizedBox(
          height: 2,
        ),
        Text(idol.idolName ?? '日向さやか',
            style: MyTextStyle.body2.copyWith(color: MyColor.neutralGrey))
      ],
    );
  }
}

class BottomPositionRank extends StatelessWidget {
  final int position;
  final IdolModel idol;

  const BottomPositionRank(this.position, this.idol, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 30,
      child: Stack(
        children: [
          CustomPaint(
            painter: MyPainter(),
            child: Container(),
          ),
          CustomPaint(
            painter: MyPainterText(idol.idolName ?? ''),
            child: Container(),
          ),
        ],
      ),
    );
  }
}
