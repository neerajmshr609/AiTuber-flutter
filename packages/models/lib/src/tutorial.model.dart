import 'package:json_annotation/json_annotation.dart';

part 'tutorial.model.g.dart';

@JsonSerializable()
class TutorialModel {
  @JsonKey(name: 'head')
  final String? head;
  @JsonKey(name: 'content')
  final String? content;

  TutorialModel({
    this.head,
    this.content,
  });

  factory TutorialModel.fromJson(Map<String, dynamic> json) =>
      _$TutorialModelFromJson(json);

  Map<String, dynamic> toJson() => _$TutorialModelToJson(this);
  TutorialModel copyWith({String? head, String? content}) {
    return TutorialModel(
      head: head ?? this.head,
      content: content ?? this.content,
    );
  }
}
