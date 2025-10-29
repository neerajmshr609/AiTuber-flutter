// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'left.room.request.model.g.dart';

@JsonSerializable()
class LeftRoomRequestModel {
  @JsonKey(name: 'userId')
  final int? userId;
 
  LeftRoomRequestModel({
    this.userId,
  });

  LeftRoomRequestModel copyWith({
    int? userId,
  }) {
    return LeftRoomRequestModel(
      userId: userId ?? this.userId,
    );
  }

  factory LeftRoomRequestModel.fromJson(Map<String, dynamic> json) =>
      _$LeftRoomRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$LeftRoomRequestModelToJson(this);
}

