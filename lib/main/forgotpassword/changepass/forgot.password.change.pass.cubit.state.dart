// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class ForgotPasswordChangePassCubitState extends Equatable {
  final ForgotPasswordStatus status;

  const ForgotPasswordChangePassCubitState({required this.status});
  static get empty => const ForgotPasswordChangePassCubitState(
      status: ForgotPasswordStatus.initial);

  ForgotPasswordChangePassCubitState copyWith({
    ForgotPasswordStatus? status,
  }) {
    return ForgotPasswordChangePassCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum ForgotPasswordStatus { initial, loading, success, error }
