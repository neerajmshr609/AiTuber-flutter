// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class RequestChangePasswordCubitState extends Equatable {
  final String email;
  const RequestChangePasswordCubitState({
    required this.email,
  });
  static get empty => const RequestChangePasswordCubitState(email: '');

  RequestChangePasswordCubitState copyWith({
    String? email,
  }) {
    return RequestChangePasswordCubitState(
      email: email ?? this.email,
    );
  }

  @override
  List<Object> get props => [email];
}
