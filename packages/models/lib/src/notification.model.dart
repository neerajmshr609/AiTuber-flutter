// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'notification.model.g.dart';

@JsonSerializable()
class NoticationModel {
    @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'read_status')
  final ReadStatus? readStatus;
  @JsonKey(name: 'message')
  final String? message;
    @JsonKey(name: 'created_at')
  final String? createdAt;
    @JsonKey(name: 'updated_at')
  final String? updatedAt;
    @JsonKey(name: 'notify_type')
  final TypeNotifyStatus? notifyType;

  NoticationModel({
    this.id,
    this.readStatus,
    this.message,
    this.createdAt,
    this.updatedAt,
    this.notifyType,
  });

  factory NoticationModel.fromJson(Map<String, dynamic> json) =>
      _$NoticationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoticationModelToJson(this);
  NoticationModel copyWith({
    int? id,
    ReadStatus? readStatus,
    String? message,
    String? createdAt,
    String? updatedAt,
    TypeNotifyStatus? notifyType,
  }) {
    return NoticationModel(
      id: id ?? this.id,
      readStatus: readStatus ?? this.readStatus,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      notifyType: notifyType ?? this.notifyType,
    );
  }
}
