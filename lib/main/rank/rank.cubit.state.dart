// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class RankCubitState extends Equatable {
  final RankStatus status;
  const RankCubitState({
    required this.status,
  });

  RankCubitState copyWith({
    RankStatus? status,
  }) {
    return RankCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum RankStatus { initial, loading, success, error }
