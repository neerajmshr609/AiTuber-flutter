// ignore_for_file: public_member_api_docs, sort_constructors_first, unused_field, implementation_imports
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/main.dart';
import 'package:ivy_influencer/main/cubit/current.idol.stream.cubit.dart';
import 'package:just_audio/just_audio.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/src/authentication.repository.dart';
import 'package:repository_livestream/livestream.repository.dart';
import 'package:repository_socket/socket.repository.dart';

import 'livestream.cubit.state.dart';

class LivestreamCubit extends Cubit<LivestreamCubitState> {
  final LivestreamRepository _livestreamRepository;
  final AuthenticationRepository authenRepository;
  final RoomModel room;
  late StreamSubscription<String>? _stream;
  bool isFirstCallLoadDone = true;
  double getVolume = 0;
  double volume = 0;
  var player = AudioPlayer();

  LivestreamCubit(this.room,
      {LivestreamRepository? livestreamRepository,
      required this.authenRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const LivestreamCubitState(
            status: LivestreamStatus.initial,
            statusLoading: LivestreamLoadingStatus.initial)) {
    getIdolInfo();
    // getVolumeDevice();
  }
  // getVolumeDevice() async {
  //   player.setVolume(0);
  // }

  void joinLink() async {
    var token = await MySharedPreferences.getToken();
    SocketRepository.joinRoom(token, room.idol.id);
    // await _livestreamRepository.joinLiveStream(
    //     token, room, authenRepository.currentUser);
    // _stream = _livestreamRepository.linkStream(room.idol).listen((event) {
    //   emit(state.copyWith(linkIdol: event));
    // });
  }

  @override
  Future<void> close() async {
    // _stream?.cancel();
    // _stream = null;
    myKey.currentContext?.read<CurrentIdolStreamCubit>().changeIdol(-1);
    outRoom();
    return super.close();
  }

  void outRoom() async {
    var token = await MySharedPreferences.getToken();
    SocketRepository.outRoom(token, room.idol.id);
    // await _livestreamRepository.outLiveStream(
    //     token, room, authenRepository.currentUser);
  }

  void getIdolInfo() async {
    // emit(state.copyWith(status: LivestreamStatus.loading));
    var token = await MySharedPreferences.getToken();
    IdolModel? idolModel =
        await _livestreamRepository.getProfileIdol(room.idol.id ?? -1, token);
    emit(state.copyWith(
        idolModel: idolModel ?? room.idol, status: LivestreamStatus.success));
  }

  followIdol(IdolModel idolModel) async {
    var token = await MySharedPreferences.getToken();
    ResponseModel<bool> responseModel =
        await _livestreamRepository.followIdol(room.idol.id ?? -1, token);
    if (responseModel.response == true) {
      emit(state.copyWith(idolModel: idolModel.copyWith(followed: true)));
      getIdolInfo();
    }
  }

  unFollowIdol(IdolModel idolModel) async {
    var token = await MySharedPreferences.getToken();
    ResponseModel<bool> responseModel =
        await _livestreamRepository.unFollowIdol(room.idol.id ?? -1, token);
    if (responseModel.response == true) {
      emit(state.copyWith(idolModel: idolModel.copyWith(followed: false)));
      getIdolInfo();
    }
  }

  loadingDone() async {
    if (isFirstCallLoadDone) {
      joinLink();
      emit(state.copyWith(statusLoading: LivestreamLoadingStatus.loadingDone));
      isFirstCallLoadDone = false;
    }
  }
}
