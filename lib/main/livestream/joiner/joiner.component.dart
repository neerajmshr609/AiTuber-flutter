import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:models/models.dart';

import 'joiner.list.cubit.dart';

class JoinerComponent extends StatelessWidget {
  const JoinerComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JoinerListCubit, ListLoadState<JoinerLiveStreamModel>>(
      builder: (context, state) {
        var listJoiner = state.list;
        return SizedBox(
          height: 23,
          child: ListView.separated(
            reverse: true,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            controller: context.read<JoinerListCubit>().scrollController,
            itemBuilder: (BuildContext context, int index) {
              var joiner = listJoiner[index];
              return ChildJoiner(joiner, index);
            },
            separatorBuilder: (BuildContext context, int index) {
              return const SizedBox(
                width: 5,
              );
            },
            padding: EdgeInsets.zero,
            itemCount: listJoiner.length,
          ),
        );
      },
    );
  }
}

class ChildJoiner extends StatelessWidget {
  final JoinerLiveStreamModel joiner;
  final int index;
  const ChildJoiner(this.joiner, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 23, height: 23, child: AvarNormal(avar: joiner.avarPath ?? ''));
  }
}
