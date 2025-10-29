// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class ForgotPasswordCubitState extends Equatable {
  final String email;
  const ForgotPasswordCubitState({
    required this.email,
  });
  static get empty => const ForgotPasswordCubitState(email: '');

  ForgotPasswordCubitState copyWith({
    String? email,
  }) {
    return ForgotPasswordCubitState(
      email: email ?? this.email,
    );
  }

  @override
  List<Object> get props => [email];
}
