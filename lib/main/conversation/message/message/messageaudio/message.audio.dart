import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/convert/time.convert.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/main/conversation/conversation.bloc.dart';
import 'package:ivy_influencer/main/main.cubit.dart';
import 'package:ivy_influencer/main/main.cubit.state.dart';
import 'package:models/src/message.model.dart';

import '../../../../../constants/color/color.asset.dart';
import '../../../../../constants/helper.dart';
import '../../../../../constants/textstyle/text.style.asset.dart';
import 'controller.play.audio.cubit.dart';
import 'message.cubit.dart';

class MessageAudio extends StatelessWidget {
  final MessageModel message;
  final bool isAnother;
  const MessageAudio({super.key, required this.message, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<MessageAudioCubit>();
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 162),
      child: BlocListener<MainCubit, MainCubitState>(
        listener: (context, stateMain) {
          if (stateMain.pageNumber != MainPageTab.conversation.index) {
            context.read<MessageAudioCubit>().endVideo();
          }
        },
        child: BlocBuilder<MessageAudioCubit, MessageAudioCubitState>(
          builder: (context, state) {
            if (state.messageAudioLoadStatus == MessageAudioLoadStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.messageAudioLoadStatus == MessageAudioLoadStatus.success) {
              return BlocListener<ControllerPlayAudioCubit, MessageModel>(
                listener: (context, stateControllerPlayAudioCubit) {
                  if (message.id != stateControllerPlayAudioCubit.id) {
                    bloc.stopVideo();
                  }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.message ?? '${context.read<ConversationBloc>().conversationModel.idol?.idolName ?? ""}イスメッセージ',
                      style: MyTextStyle.body3,
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    SizedBox(
                        width: Helper.textSize(
                                message.message ?? '${context.read<ConversationBloc>().conversationModel.idol?.idolName ?? ""}イスメッセージ',
                                MyTextStyle.body3)
                            .width,
                        child: const Divider(
                          height: 1,
                          thickness: 1,
                          color: Color(0xFFbbbbbb),
                        )),
                    const SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        context.read<ControllerPlayAudioCubit>().changePlayAudio(message);
                        bloc.playVideo();
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), gradient: MyGradient.gradientMain),
                            child: Center(
                                child: Icon(
                              !state.playAudio ? Icons.play_arrow : Icons.pause,
                              color: Colors.white,
                              size: 22,
                            )),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 1.5),
                            child: StreamBuilder<int>(
                                stream: bloc.playerController.onCurrentDurationChanged,
                                builder: (context, snapshot) {
                                  return Text(
                                    Duration(milliseconds: snapshot.data ?? bloc.playerController.maxDuration).display,
                                    style: MyTextStyle.body3.copyWith(color: Colors.black),
                                  );
                                }),
                          ),
                          const SizedBox(
                            width: 2,
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 1.5),
                              child: LayoutBuilder(builder: (context, constrain) {
                                var width = constrain.constrainWidth();
                                var thickNess = width / ((bloc.playerController.waveformData.length - 15) * 3);
                                return AudioFileWaveforms(
                                  size: Size(width, 20.0),
                                  playerController: bloc.playerController,
                                  enableSeekGesture: true,
                                  animationDuration: const Duration(milliseconds: 10),
                                  waveformType: WaveformType.fitWidth,
                                  waveformData: const [],
                                  playerWaveStyle: PlayerWaveStyle(
                                      waveThickness: thickNess > 0 ? thickNess : 0.5,
                                      showSeekLine: false,
                                      fixedWaveColor: Colors.black,
                                      spacing: thickNess > 0 ? thickNess * 2 : 1,
                                      liveWaveColor: MyColor.neutralDivider),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return const Text('fail');
          },
        ),
      ),
    );
  }
}
