import 'package:equatable/equatable.dart';

class WelcomeCubitState extends Equatable {
  final WelcomeCubitStatus status;
  const WelcomeCubitState({
    required this.status,
  });

  WelcomeCubitState copyWith({
    WelcomeCubitStatus? status,
    String? urlPolicy,
  }) {
    return WelcomeCubitState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [status];
}

enum WelcomeCubitStatus { initial, loading, success, error }
