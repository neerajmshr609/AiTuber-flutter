// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.conversion.model.g.dart';

@JsonSerializable()
class ResponseConversationModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'idol')
  final IdolModel? idol;
  ResponseConversationModel({
    this.id,
    this.idol,
  });

  factory ResponseConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseConversationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseConversationModelToJson(this);

  ResponseConversationModel copyWith({
    int? id,
    IdolModel? idol,
  }) {
    return ResponseConversationModel(
      id: id ?? this.id,
      idol: idol ?? this.idol,
    );
  }
}
