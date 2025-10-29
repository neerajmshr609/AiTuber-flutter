
// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class ReactionCubitState extends Equatable {
  final ReactionStatus status;
  final ReactionLiveStreamModel? lastReaction;

  const ReactionCubitState({
     this.status = ReactionStatus.initial,
     this.lastReaction,
  });

  ReactionCubitState copyWith({
    ReactionStatus? status,
    ReactionLiveStreamModel? lastReaction,
  }) {
    return ReactionCubitState(
      status: status ?? this.status,
      lastReaction: lastReaction,
    );
  }

  @override
  List<Object?> get props => [status, lastReaction];
}

enum  ReactionStatus { initial, animateReaction }
