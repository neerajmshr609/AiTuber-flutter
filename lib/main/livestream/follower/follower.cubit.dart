// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'follower.cubit.state.dart';

class FollowerCubit extends Cubit<FollowerCubitState> {
  final LivestreamRepository _livestreamRepository;
  final IdolModel idol;
  late StreamSubscription<JoinerLiveStreamModel> _streamDonate;

  FollowerCubit(this.idol, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const FollowerCubitState());
}
