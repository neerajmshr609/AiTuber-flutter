// ignore_for_file: must_be_immutable, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/constants/convert/time.convert.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';

import 'list.conversation.cubit.dart';
import 'list.conversation.state.dart';

class ListConversationPage extends StatelessWidget {
  const ListConversationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage(MyImageAsset.backgroundRegister))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const AppBarPage(
          title: MyString.listConversationTitle,
        ),
        body: BlocBuilder<ListConversationCubit, ListConversationCubitState>(
          builder: (context, state) {
            if (state.status == ListConversationStatus.loading) {
              context.read<LoadingCubit>().makeLoading();
            } else {
              context.read<LoadingCubit>().makeNoneLoading();
            }
            return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: (state.listConversationModel.isNotEmpty)
                  ? ListView.separated(
                      padding: const EdgeInsets.all(20),
                      controller: context.read<ListConversationCubit>().scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemCount: state.listConversationModel.length,
                      itemBuilder: (context, index) {
                        var conversation = state.listConversationModel[index];
                        return ChildConversation(
                          conversationModel: conversation,
                          isEnd: index == state.listConversationModel.length - 1,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          width: 10,
                        );
                      },
                    )
                  : Column(
                      children: [
                        Container(
                            margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.width * 0.4,
                              bottom: 40,
                            ),
                            width: 100,
                            height: 120,
                            child: Image.asset(
                              MyImageAsset.iconNoMessage,
                              fit: BoxFit.contain,
                            )),
                        Text(
                          MyString.contentNoMessage,
                          style: MyTextStyle.body1.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        )
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}

class ChildConversation extends StatelessWidget {
  final ConversationModel conversationModel;
  final bool isEnd;
  const ChildConversation({super.key, required this.conversationModel, required this.isEnd});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: () async {
        context.read<MainCubit>().selectBottomBar(conversationModel: conversationModel, page: 5, pageNumberGoToConversation: 4);
      },
      child: Container(
        padding: const EdgeInsets.only(top: 15, bottom: 15),
        decoration: BoxDecoration(border: isEnd ? null : const Border(bottom: BorderSide(width: 1, color: Color(0xFF999999)))),
        child: Row(
          children: [
            SizedBox(
              width: 52,
              height: 52,
              child: AvarNormal(
                avar: conversationModel.idol?.avatarPath ?? "",
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(bottom: 3),
                height: 52,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            conversationModel.idol?.idolName ?? "",
                            overflow: TextOverflow.ellipsis,
                            style: MyTextStyle.title1.copyWith(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF333333)),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          //  '${context.read<ConversationBloc>().conversationModel.idol?.idolName ?? ""}イスメッセージ'
                          child: Text(
                            (conversationModel.lastMessage?.sentBy == MessageSendBy.idol.value)
                                ? (conversationModel.lastMessage?.messageType == "audio")
                                    ? conversationModel.lastMessage?.messageContent ?? "${conversationModel.idol?.idolName ?? ""} イスメッセージ"
                                    : conversationModel.lastMessage?.messageContent ?? ""
                                : "あなた: ${conversationModel.lastMessage?.messageContent ?? ""}",
                            overflow: TextOverflow.ellipsis,
                            style: (conversationModel.unseenMessage != null && conversationModel.unseenMessage! > 0)
                                ? MyTextStyle.body1.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black)
                                : MyTextStyle.body1.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF666666)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 15),
            SizedBox(
              height: 52,
              child: Column(
                children: [
                  Text(
                    formatDateTimeConversation(conversationModel.lastMessage?.createdAt ?? ""),
                    style: MyTextStyle.body1.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: const Color(0xFF666666)),
                  ),
                  (conversationModel.unseenMessage != null && conversationModel.unseenMessage! > 0)
                      ? Container(
                          margin: const EdgeInsets.only(top: 5),
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                          child: Center(
                            child: FittedBox(
                              child: Text(
                                "${conversationModel.unseenMessage}",
                                style: MyTextStyle.body1.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
