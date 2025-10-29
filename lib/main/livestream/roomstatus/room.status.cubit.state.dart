// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class RoomStatusCubitState extends Equatable {
  final RoomStatus roomStatus;
  final int timeClose;

  const RoomStatusCubitState({
    this.roomStatus = RoomStatus.open,
    required this.timeClose,
  });

  RoomStatusCubitState copyWith({
    RoomStatus? roomStatus,
    int? timeClose,
  }) {
    return RoomStatusCubitState(
      roomStatus: roomStatus ?? this.roomStatus,
      timeClose: timeClose ?? this.timeClose,
    );
  }

  @override
  List<Object?> get props {
    return [
      roomStatus,
      timeClose,
    ];
  }
}
