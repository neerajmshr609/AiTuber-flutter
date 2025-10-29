// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class ItemScheduleCubitState extends Equatable {
  final Status status;
  final LivestreamScheduleModel livestreamScheduleModel;
  final RoomModel roomModel;
  const ItemScheduleCubitState({
    required this.status,
    required this.livestreamScheduleModel,
    required this.roomModel,
  });

  ItemScheduleCubitState copyWith({
    Status? status,
    LivestreamScheduleModel? livestreamScheduleModel,
    RoomModel? roomModel,
  }) {
    return ItemScheduleCubitState(
      status: status ?? this.status,
      livestreamScheduleModel: livestreamScheduleModel ?? this.livestreamScheduleModel,
      roomModel: roomModel ?? this.roomModel,
    );
  }

  @override
  List<Object?> get props => [
        status,
        livestreamScheduleModel,
        roomModel,
      ];
}

enum Status { initial, loading, success, loadMore }
