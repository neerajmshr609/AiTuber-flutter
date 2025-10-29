// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class SteponeCubitState extends Equatable {
  final SteponeStatus status;
  const SteponeCubitState({
    required this.status,
  });

  SteponeCubitState copyWith({
    SteponeStatus? status,
  }) {
    return SteponeCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum SteponeStatus { initial, loading, success, error, cacheRegister }
