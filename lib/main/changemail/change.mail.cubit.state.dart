// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class ChangeMailCubitState extends Equatable {
  final String email;
  const ChangeMailCubitState({
    required this.email,
  });
  static get empty => const ChangeMailCubitState(email: '');

  ChangeMailCubitState copyWith({
    String? email,
  }) {
    return ChangeMailCubitState(
      email: email ?? this.email,
    );
  }

  @override
  List<Object> get props => [email];
}
