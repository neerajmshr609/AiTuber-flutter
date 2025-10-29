// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class IdolCubitSpeedState extends Equatable {
  final double speed;
  final double ratio;
  const IdolCubitSpeedState({
    required this.speed,
    required this.ratio,
  });

  IdolCubitSpeedState copyWith({
    double? speed,
    double? ratio,
  }) {
    return IdolCubitSpeedState(
      speed: speed ?? this.speed,
      ratio: ratio ?? this.ratio,
    );
  }

  @override
  List<Object> get props => [speed, ratio];
}
