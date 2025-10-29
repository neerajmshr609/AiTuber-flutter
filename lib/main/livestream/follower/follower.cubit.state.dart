// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class FollowerCubitState extends Equatable {
  final DonateStatus status;
  final DonateLiveStreamModel? lastDonate;
  const FollowerCubitState({
    this.status = DonateStatus.initial,
    this.lastDonate,
  });

  FollowerCubitState copyWith({
    DonateStatus? status,
    DonateLiveStreamModel? lastDonate,
  }) {
    return FollowerCubitState(
      status: status ?? this.status,
      lastDonate: lastDonate ?? this.lastDonate,
    );
  }

  @override
  List<Object?> get props => [status, lastDonate];
}

enum DonateStatus { initial, loading, success, error }
