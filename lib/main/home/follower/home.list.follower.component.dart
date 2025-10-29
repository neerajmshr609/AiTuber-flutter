import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';

import '../../cubit/current.idol.chat.cubit.dart';
import 'home.list.follower.cubit.dart';

const _sizeImage = 50.0;

class ListFollowerComponent extends StatelessWidget {
  const ListFollowerComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeListFollowerCubit, ListLoadState<RoomModel>>(
      builder: (context, state) {
        var idols = state.list;
        return (idols.isNotEmpty)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(MyString.homeFollowIdolTitle,
                      style: MyTextStyle.body2.copyWith(
                          color: const Color(0xFF333333),
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    height: _sizeImage,
                    child: ListView.separated(
                      controller: context
                          .read<HomeListFollowerCubit>()
                          .scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemCount: idols.length,
                      itemBuilder: (context, index) {
                        var idol = idols[index];
                        return ChildIdol(idol: idol.idol);
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          width: 10,
                        );
                      },
                    ),
                  ),
                ],
              )
            : Center(
                child: Text(
                MyString.contentDonnotFollowIdol,
                style: MyTextStyle.body1.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF333333)),
              ));
      },
    );
  }
}

class ChildIdol extends StatelessWidget {
  final IdolModel idol;
  const ChildIdol({super.key, required this.idol});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: () async {
        context.read<CurrentIdolChatCubit>().changeIdol(idol.id ?? -1);
        context.read<MainCubit>().selectBottomBar(
            conversationModel: ConversationModel(idol: idol),
            page: 5,
            pageNumberGoToConversation: 0);
      },
      child: SizedBox(
        width: _sizeImage,
        height: _sizeImage,
        child:
            CircleAvatar(foregroundImage: NetworkImage(idol.avatarPath ?? '')),
      ),
    );
  }
}
