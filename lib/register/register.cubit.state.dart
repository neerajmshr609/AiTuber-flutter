// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class RegisterCubitState extends Equatable {
  final int currentPage;
  const RegisterCubitState({
    required this.currentPage,
  });

  RegisterCubitState copyWith({
    int? currentPage,
    String? email,
  }) {
    return RegisterCubitState(
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object> get props => [currentPage];
}
