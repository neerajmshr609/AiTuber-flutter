// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/main/cubit/messunseen/mess.unseen.cubit.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_conversation/conversation.repository.dart';

import '../../constants/assets/image.asset.dart';
import '../../constants/button.not.click.multi.dart';
import '../../constants/component/error.page.dart';
import '../../constants/strings/string.asset.dart';
import '../../constants/strings/string.content.dart';
import '../../constants/textstyle/text.style.asset.dart';
import '../cubit/current.idol.chat.cubit.dart';
import 'chatinputitem/chat.input.bloc.dart';
import 'chatinputitem/chat.input.item.dart';
import 'conversation.bloc.dart';
import 'cubit/conversation.info.cubit.dart';
import 'cubit/conversation.info.state.dart';
import 'cubit/emoji.click.cubit.dart';
import 'cubit/have.new.mess.cubit.dart';
import 'message/another.message.dart';
import 'message/message/messageaudio/controller.play.audio.cubit.dart';
import 'message/own.message.dart';

class ConversationPage extends StatelessWidget {
  final ConversationModel? conversationModel;
  const ConversationPage({super.key, this.conversationModel});

  @override
  Widget build(BuildContext context) {
    context.read<CurrentIdolChatCubit>().changeIdol(conversationModel?.idol?.id ?? -1);
    return BlocBuilder<CurrentIdolChatCubit, int>(
      builder: (context, currentIdolChatId) {
        var repository = ConversationRepository(
          userId: context.read<AuthenticationRepository>().currentUser?.id ?? -1,
          partnerId: conversationModel?.idol?.id ?? -1,
        );
        var infoCubit = ConversationInfoCubit(repository);
        return RepositoryProvider.value(
          value: repository,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => HaveNewMessCubit()),
              BlocProvider.value(value: infoCubit),
            ],
            child: BlocBuilder<ConversationInfoCubit, ConversationInfoState>(
              builder: (context, state) {
                if (state.status == ConversationInfoStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.status == ConversationInfoStatus.success) {
                  return BlocProvider(create: (context) =>  ConversationBloc(
                    context.read<HaveNewMessCubit>(),
                    context.read<MainCubit>(),
                    repository,
                    conversationModel: state.info,
                  ), child: const ConversationComponent());
                }
                if (state.status == ConversationInfoStatus.error) {
                  return const ErrorPage(
                    error: 'Lỗi không tải được conversationModel',
                  );
                }
                return const ErrorPage(
                  error: 'Lỗi gì đó',
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class ConversationComponent extends StatelessWidget {
  const ConversationComponent({super.key});

  @override
  Widget build(BuildContext context) {
    var conversation = context.read<ConversationBloc>().conversationModel;
    return Container(
      decoration: BoxDecoration(image: DecorationImage(fit: BoxFit.cover, image: AssetImage(MyImageAsset.backgroundRegister))),
      child: ButtonNotClickMulti(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: const AppBarPage(title: MyString.chatTitle),
          floatingActionButton: Padding(
            padding: const EdgeInsets.only(bottom: 50.0),
            child: BlocBuilder<HaveNewMessCubit, HaveNewMessState>(
              builder: (context, state) {
                if (state.isAddNew && state.isOutsideView) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 15, right: 15),
                    decoration: BoxDecoration(color: MyColor.neutralBackground.withOpacity(0.8), borderRadius: BorderRadius.circular(25)),
                    child: IconButton(
                        onPressed: () {
                          context.read<ConversationBloc>().scrollToStart();
                        },
                        icon: const Icon(
                          Icons.keyboard_double_arrow_down,
                          color: MyColor.colorStart,
                        )),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
          body: Container(
            color: const Color(0xFFf4e2e8),
            child: Column(
              children: [
                Container(
                  height: 50,
                  decoration: const BoxDecoration(color: Colors.white),
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    children: [
                      ButtonNotClickMulti(
                        onTap: () {
                          context.read<MainCubit>().goBackFormScreenConversation();
                        },
                        child: const Icon(
                          Icons.arrow_back_ios,
                          size: 20,
                          color: Colors.black,
                        ),
                      ),
                      Expanded(
                          child: Center(
                        child: Text(
                          conversation.idol?.idolName ?? "",
                          style: MyTextStyle.title1.copyWith(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF333333)),
                        ),
                      ))
                    ],
                  ),
                ),
                BlocBuilder<ConversationBloc, ConversationState>(
                  buildWhen: (previous, current) => previous is ConversationLoadingMoreState || current is ConversationLoadingMoreState,
                  builder: (context, state) {
                    if (state is ConversationLoadingMoreState) {
                      return const SizedBox(
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                Expanded(
                  child: BlocBuilder<ConversationBloc, ConversationState>(
                    buildWhen: (previous, current) {
                      if (current is ConversationLoadingState) {
                        return true;
                      }
                      if (current is ConversationSuccessState) {
                        return true;
                      }
                      return false;
                    },
                    builder: (context, state) {
                      if (state is ConversationLoadingState) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (context.read<MainCubit>().state.pageNumber == 5) {
                        context.read<MessUnseenCubit>().getMessageUnSeeen();
                      }

                      var listMess = context.read<ConversationBloc>().conversationRepository.messes;
                      if (listMess.isEmpty) {
                        return SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(40),
                                  width: 200,
                                  height: 200,
                                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFF8FBFF)),
                                  child: Image.asset(MyImageAsset.iconNoMess)),
                              const SizedBox(
                                height: 30,
                              ),
                              Text(
                                StringContent.conversationTextNoMess,
                                style: MyTextStyle.body1,
                              )
                            ],
                          ),
                        );
                      }
                      return BlocProvider(
                        create: (context) => ControllerPlayAudioCubit(),
                        child: ListView.separated(
                          reverse: true,
                          addAutomaticKeepAlives: true,
                          padding: const EdgeInsets.only(bottom: 10, top: 10),
                          controller: context.read<ConversationBloc>().scrollController,
                          itemBuilder: (context, index) {
                            var currentUserId = context.read<AuthenticationRepository>().currentUser?.id;
                            var message = listMess[index];
                            if (_isOnwUser(message, currentUserId ?? -1)) {
                              return OwnMessage(
                                message,
                                isShowTime: false,
                                key: ValueKey('own${message.id}'),
                              );
                            }

                            var isShowAvar = true;

                            if (message.createUserImage == null) {
                              message = message.copyWith(createUserImage: conversation.idol?.idolName);
                            }
                            return AnotherMessage(
                              message,
                              isShowAvar: isShowAvar,
                              isShowTime: false,
                              key: ValueKey('another${message.id}'),
                            );
                          },
                          itemCount: listMess.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return const SizedBox(
                              height: 25,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (BuildContext context) => ChatInputBloc(context.read<ConversationRepository>())),
                    BlocProvider(create: (BuildContext context) => EmojiOpenCubit()),
                  ],
                  child: const ChatInputItem(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _isOnwUser(MessageModel message, int? currentUserId) {
    return currentUserId == message.createUserId && message.sendBy == MessageSendBy.user;
  }
}

bool _isShowAvar(MessageModel messageNext, MessageModel message) {
  var nextUserId = messageNext.createUserId;
  var currentUserId = message.createUserId;
  return nextUserId != currentUserId;
}
