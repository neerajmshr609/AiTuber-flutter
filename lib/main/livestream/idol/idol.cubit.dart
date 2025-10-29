import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:ivy_influencer/main/livestream/idol/idol.cubit.state.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:models/models.dart';
import 'package:repository_setting/setting.repository.dart';
import 'package:repository_socket/socket.repository.dart';

class IdolCubit extends Cubit<IdolCubitState> {
  final SettingRepository settingRepository;
  late StreamSubscription<Map<dynamic, dynamic>?> _listenMora;
  late StreamSubscription<IdolDataVoiceModel> _listenIdolData;
  final RoomModel roomModel;
  StreamSubscription<PlayerState>? _stateListen;
  bool isLoading = true;
  bool isOnSound = true;
  AudioPlayer? player;

  late StreamSubscription<GiftFireBaseModel> streamGift;
  IdolCubit(this.roomModel, {SettingRepository? settingRepository})
      : settingRepository = settingRepository ?? SettingRepository(),
        super(const IdolCubitState()) {
    getParams();
    SocketRepository.listenIdol(roomModel.idolId);
    var currentMotion = '';
    _listenIdolData = SocketRepository.idolData.listen((eventResponse) async {
      var event = eventResponse;
      if (currentMotion == event.motion) {
        event = eventResponse.copyWith(motion: null);
      } else {
        currentMotion = event.motion ?? '';
      }
      if (event.currentTimeVoice != null && event.currentTimeVoice! > 0) {
        if (state.moras != null && state.currentTimeVoice == 0) {
          print('start');
          emit(state.copyWith(
              idolData: event, currentTimeVoice: event.currentTimeVoice));

          // _stateListen?.cancel();

          try {
            // Future.delayed(const Duration(milliseconds: 1500), () {
            //   if (!isClosed) {
            //     if (state.status != IdolCubitStatus.playing) {
            //       stopPlayer();
            //       emit(state.copyWith(
            //           status: IdolCubitStatus.endPlaying, currentTimeVoice: 0));
            //     }
            //   }
            // });
            print(DateTime.now().toIso8601String());
            var data = await http
                .get(Uri.parse('$hostNodejs/file?idolId=${roomModel.idolId}'));
            var duration = await player
                ?.setAudioSource(MyCustomSource(data.bodyBytes.toList(),
                    tag: const MediaItem(
                      // Specify a unique ID for each media item:
                      id: '0',
                      // Metadata to display in the notification:
                      playable: false,
                      title: "Idol talking",
                    )));
            print('duration $duration');
            print(DateTime.now().toIso8601String());
            await player
                ?.seek(Duration(milliseconds: event.currentTimeVoice ?? 0));
            if (isLoading) {
              isLoading = false;
              player?.setVolume(0);
            }
            if (!isOnSound) {
              player?.setVolume(0);
            }
            await player?.play();
          } on PlayerException catch (e) {
            // iOS/macOS: maps to NSError.code
            // Android: maps to ExoPlayerException.type
            // Web: maps to MediaError.code
            // Linux/Windows: maps to PlayerErrorCode.index
            print("Error code: ${e.code}");
            // iOS/macOS: maps to NSError.localizedDescription
            // Android: maps to ExoPlaybackException.getMessage()
            // Web/Linux: a generic message
            // Windows: MediaPlayerError.message
            print("Error message: ${e.message}");
          } on PlayerInterruptedException catch (e) {
            // This call was interrupted since another audio source was loaded or the
            // player was stopped or disposed before this audio source could complete
            // loading.
            print("Connection aborted: ${e.message}");
          } catch (e) {
            print('error load file');
            stopPlayer();
          }
        } else {
          if (event.currentTimeVoice == 0) {
            emit(state.copyWith(
                idolData: event,
                status: IdolCubitStatus.endPlaying,
                currentTimeVoice: 0,
                moras: null));
            stopPlayer();
          } else {
            emit(state.copyWith(idolData: event));
          }
        }
      } else {
        emit(state.copyWith(idolData: event, status: IdolCubitStatus.initial));
      }
    });

    _listenMora = SocketRepository.mora.listen((mora) {
      if (!isClosed) {
        emit(state.copyWith(moras: mora));
        startPlayer();
      }
    });
  }

  void loadingLivestreamDone() async {
    isLoading = false;
    if (isOnSound) {
      player?.setVolume(1);
    }
  }

  void offSound() {
    if (isOnSound) {
      player?.setVolume(0);
      isOnSound = false;
    }
  }

  void onSound() {
    if (!isOnSound && !isLoading) {
      player?.setVolume(1);
      isOnSound = true;
    }
  }

  @override
  Future<void> close() {
    SocketRepository.cancelListenIdol(roomModel.idolId);
    _listenIdolData.cancel();
    _listenMora.cancel();
    stopPlayer();
    return super.close();
  }

  void stopPlayer() {
    _stateListen?.cancel();
    player?.stop();
    player?.dispose();
    player = null;
  }

  void startPlayer() async {
    stopPlayer();
    emit(state.copyWith(currentTimeVoice: 0));
    player = AudioPlayer();
    _stateListen = player?.playerStateStream.listen((event) {
      if (event.playing == false &&
          event.processingState == ProcessingState.ready &&
          state.moras != null &&
          state.status != IdolCubitStatus.startPlaying) {
        emit(state.copyWith(status: IdolCubitStatus.startPlaying));
        emit(state.copyWith(status: IdolCubitStatus.playing));
      }
      if (event.playing == true &&
          event.processingState == ProcessingState.completed) {
        emit(state.copyWith(
            status: IdolCubitStatus.endPlaying,
            moras: null,
            currentTimeVoice: 0));
        stopPlayer();
      }
    });
  }

  void getParams() async {
    var listParams = await settingRepository.getParams();
    emit(state.copyWith(params: listParams));
  }
}

class MyCustomSource extends StreamAudioSource {
  final List<int> bytes;
  MyCustomSource(this.bytes, {dynamic tag}) : super(tag: tag);

  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    start ??= 0;
    end ??= bytes.length;
    return StreamAudioResponse(
      sourceLength: bytes.length,
      contentLength: end - start,
      offset: start,
      stream: Stream.value(bytes.sublist(start, end)),
      contentType: 'audio/wav',
    );
  }
}
