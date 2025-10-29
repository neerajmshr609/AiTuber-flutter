// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class ChangePasswordCubitState extends Equatable {
  final ForgotPasswordStatus status;

  const ChangePasswordCubitState({required this.status});
  static get empty =>
      const ChangePasswordCubitState(status: ForgotPasswordStatus.initial);

  ChangePasswordCubitState copyWith({
    ForgotPasswordStatus? status,
  }) {
    return ChangePasswordCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum ForgotPasswordStatus { initial, loading, success, error }
