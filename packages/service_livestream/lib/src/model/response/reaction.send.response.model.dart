// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'reaction.send.response.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ReactionSendResponseModel {
  final String? status;
  final String? message;
  final ReactionSendModel? data;
  ReactionSendResponseModel({
    this.status,
    this.message,
    this.data,
  });
 

  ReactionSendResponseModel copyWith({
    String? status,
    String? message,
    ReactionSendModel? data,
  }) {
    return ReactionSendResponseModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ReactionSendResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReactionSendResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionSendResponseModelToJson(this);
}


@JsonSerializable()
class ReactionSendModel {
  final int? id;
  @JsonKey(name: 'room_id')
  final int? roomId;
  @JsonKey(name: 'user_id')
  final int? createId;
  @JsonKey(name: 'created_at')
  final String? createAt;
 
  ReactionSendModel({
    this.id,
    this.roomId,
    this.createId,
    this.createAt,
  });

  ReactionSendModel copyWith({
    int? id,
    int? roomId,
    int? createId,
    String? createAt,
  }) {
    return ReactionSendModel(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      createId: createId ?? this.createId,
      createAt: createAt ?? this.createAt,
    );
  }

  factory ReactionSendModel.fromJson(Map<String, dynamic> json) =>
      _$ReactionSendModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionSendModelToJson(this);
}
