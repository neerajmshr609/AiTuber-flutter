import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/main/conversation/cubit/emoji.click.cubit.dart';

import '../../../../constants/color/color.asset.dart';
import '../chat.input.bloc.dart';
import '../chat.input.state.dart';

class EmojiOpen extends StatelessWidget {
  const EmojiOpen({super.key});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(onTap: () async {
      var inputStatus = context.read<ChatInputBloc>();
      if (context.read<EmojiOpenCubit>().state) {
        context.read<EmojiOpenCubit>().closeEmoji();
        inputStatus.unFocusAndFocus();
      } else {
        if (inputStatus.state is ChatInputTextFocustingState ||
            inputStatus.state is ChatInputChating) {
          inputStatus.unFocusAndFocus();
        }
        context.read<EmojiOpenCubit>().openEmoji();
      }
    }, child: BlocBuilder<EmojiOpenCubit, bool>(
      builder: (context, isEmojiOpen) {
        return Icon(
          Icons.emoji_emotions_outlined,
          size: 20,
          color: isEmojiOpen ? MyColor.otherWarning : MyColor.neutralGrey,
        );
      },
    ));
  }
}
