// ignore_for_file: use_build_context_synchronously

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main/conversation/conversation.bloc.dart';

import '../../../constants/assets/image.asset.dart';
import '../../../constants/color/color.asset.dart';
import '../../../constants/strings/string.content.dart';
import '../../../constants/textstyle/text.style.asset.dart';
import '../cubit/emoji.click.cubit.dart';
import 'chat.input.bloc.dart';
import 'somebutton/emoji.open.dart';

class ChatInputItem extends StatelessWidget {
  const ChatInputItem({super.key});

  @override
  Widget build(BuildContext context) {
    var textForm = const TextInputChat();
    return MainInput(textForm: textForm);
  }
}

class MainInput extends StatelessWidget {
  const MainInput({
    super.key,
    required this.textForm,
  });

  _onBackspacePressed(BuildContext context) {
    context.read<ChatInputBloc>().controllerChat
      ..text = context
          .read<ChatInputBloc>()
          .controllerChat
          .text
          .characters
          .toString()
      ..selection = TextSelection.fromPosition(TextPosition(
          offset: context.read<ChatInputBloc>().controllerChat.text.length));
  }

  final TextInputChat textForm;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: textForm,
              ),
              const SizedBox(
                width: 8,
              ),
              GestureDetector(
                onTap: () async {
                  var responseSend = await context.read<ChatInputBloc>().send();
                  if (responseSend != null) {
                    context.read<ConversationBloc>().add(
                        AddNewMessFormUserEvent(messageModel: responseSend));
                  }
                },
                behavior: HitTestBehavior.translucent,
                child: Row(
                  children: [
                    Image.asset(
                      MyImageAsset.sendButton,
                      width: 46,
                      height: 46,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 8,
              ),
            ],
          ),
        ),
        BlocBuilder<EmojiOpenCubit, bool>(
          builder: (context, isOpenEmoji) {
            return Offstage(
              offstage: !isOpenEmoji,
              child: SizedBox(
                  height: 250,
                  child: EmojiPicker(
                    textEditingController:
                        context.read<ChatInputBloc>().controllerChat,
                    onBackspacePressed: () {
                      _onBackspacePressed(context);
                    },
                    config: Config(
                      columns: 7,
                      emojiSizeMax: 32 *
                          (foundation.defaultTargetPlatform ==
                                  TargetPlatform.iOS
                              ? 1.30
                              : 1.0),
                      verticalSpacing: 0,
                      horizontalSpacing: 0,
                      gridPadding: EdgeInsets.zero,
                      initCategory: Category.RECENT,
                      bgColor: const Color(0xFFF2F2F2),
                      indicatorColor: Colors.blue,
                      iconColor: Colors.grey,
                      iconColorSelected: Colors.blue,
                      backspaceColor: Colors.blue,
                      skinToneDialogBgColor: Colors.white,
                      skinToneIndicatorColor: Colors.grey,
                      enableSkinTones: true,
                      recentTabBehavior: RecentTabBehavior.RECENT,
                      recentsLimit: 28,
                      replaceEmojiOnLimitExceed: false,
                      noRecents: const Text(
                        'No Recents',
                        style: TextStyle(fontSize: 20, color: Colors.black26),
                        textAlign: TextAlign.center,
                      ),
                      loadingIndicator: const SizedBox.shrink(),
                      tabIndicatorAnimDuration: kTabScrollDuration,
                      categoryIcons: const CategoryIcons(),
                      buttonMode: ButtonMode.MATERIAL,
                      checkPlatformCompatibility: true,
                    ),
                  )),
            );
          },
        )
      ],
    );
  }
}

class TextInputChat extends StatelessWidget {
  const TextInputChat({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmojiOpenCubit, bool>(
      builder: (context, isShowEmoji) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border:
                  Border.all(color: Colors.grey[300] ?? Colors.grey, width: 2)),
          child: Center(
            child: TextFormField(
              minLines: 1,
              maxLines: 3,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  context.read<ChatInputBloc>().noneEmptyChatInput();
                } else {
                  context.read<ChatInputBloc>().emptyChatInput();
                }
              },
              enabled: true,
              controller: context.read<ChatInputBloc>().controllerChat,
              style: MyTextStyle.body2,
              onTap: () {
                context.read<ChatInputBloc>().clickInput();
              },
              keyboardType:
                  isShowEmoji ? TextInputType.none : TextInputType.multiline,
              showCursor: isShowEmoji ? true : null,
              cursorColor: MyColor.neutralPrimaryText,
              decoration: InputDecoration(
                fillColor: Colors.white,
                hintText: StringContent.conversationHintTextChat,
                hintStyle: MyTextStyle.body1.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFBBBBBB)),
                suffixIconConstraints:
                    const BoxConstraints.expand(width: 30, height: 20),
                suffixIcon:
                    const SizedBox(width: 20, height: 20, child: EmojiOpen()),
                contentPadding: const EdgeInsets.only(
                    left: 10, right: 8, top: 8, bottom: 10),
                isCollapsed: true,
                border: InputBorder.none,
              ),
              focusNode: context.read<ChatInputBloc>().focusNode,
            ),
          ),
        );
      },
    );
  }
}
