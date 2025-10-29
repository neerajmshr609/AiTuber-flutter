import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:repository_conversation/conversation.repository.dart';

class MessageAudioCubit extends Cubit<MessageAudioCubitState> {
  final ConversationRepository conversationRepository;
  final PlayerController playerController = PlayerController();
  final String linkFile;
  MessageAudioCubit(this.conversationRepository, this.linkFile)
      : super(MessageAudioCubitState(messageAudioLoadStatus: MessageAudioLoadStatus.initial, playAudio: false)) {
    loadFile();
    playerController.onPlayerStateChanged.listen((event) {
      if (event == PlayerState.paused) {
        emit(state.copyWith(playAudio: false));
      }
    });
  }

  void loadFile() async {
    emit(state.copyWith(messageAudioLoadStatus: MessageAudioLoadStatus.loading));
    var director = await getApplicationDocumentsDirectory();
    var fileName = linkFile.getFileName();
    var path = "${director.path}/$fileName";
    File file = File(path);
    if (await file.exists()) {
      await playerController.preparePlayer(
        path: path,
        shouldExtractWaveform: true,
        noOfSamples: 40,
        volume: 1.0,
      );
      await Future.delayed(const Duration(milliseconds: 200));
      if(!isClosed){
       emit(state.copyWith(messageAudioLoadStatus: MessageAudioLoadStatus.success));
      }
    } else {
      await conversationRepository.getFile(linkFile, (bytes) async {
        var file = File(path);
        await file.writeAsBytes(bytes);
        await playerController.preparePlayer(
          path: path,
          shouldExtractWaveform: true,
          noOfSamples: 40,
          volume: 1.0,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        emit(state.copyWith(messageAudioLoadStatus: MessageAudioLoadStatus.success));
      });
    }
  }

  void playVideo() {
    if (playerController.playerState == PlayerState.playing) {
      playerController.pausePlayer();
      emit(state.copyWith(playAudio: false));
    } else {
      playerController.startPlayer(finishMode: FinishMode.pause);
      emit(state.copyWith(playAudio: true));
    }
  }

  void stopVideo() {
    playerController.pausePlayer();
    emit(state.copyWith(playAudio: false));
  }

  void endVideo() {
    playerController.dispose();
    emit(state.copyWith(playAudio: false));
  }
}

enum MessageAudioLoadStatus { initial, loading, success, fail }

extension GetFileName on String {
  String getFileName() {
    var list = split('/');
    if (list.isNotEmpty) {
      return list.last;
    }
    return '';
  }
}

class MessageAudioCubitState {
  final MessageAudioLoadStatus messageAudioLoadStatus;
  final bool playAudio;
  MessageAudioCubitState({
    required this.messageAudioLoadStatus,
    required this.playAudio,
  });
  MessageAudioCubitState copyWith({
    MessageAudioLoadStatus? messageAudioLoadStatus,
    bool? playAudio,
  }) {
    return MessageAudioCubitState(
      messageAudioLoadStatus: messageAudioLoadStatus ?? this.messageAudioLoadStatus,
      playAudio: playAudio ?? this.playAudio,
    );
  }

  List<Object> get props => [
        messageAudioLoadStatus,
        playAudio,
      ];
}
