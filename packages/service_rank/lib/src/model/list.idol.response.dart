// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'idol.response.data.dart';

part 'list.idol.response.g.dart';

@JsonSerializable()
class ListIdolResponseModel {
  final List<IdolResponseDataModel>? data;
  ListIdolResponseModel({
    this.data,
  });

  ListIdolResponseModel copyWith({
    List<IdolResponseDataModel>? data,
  }) {
    return ListIdolResponseModel(
      data: data ?? this.data,
    );
  }

  factory ListIdolResponseModel.fromJson(Map<String, dynamic> json) => _$ListIdolResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListIdolResponseModelToJson(this);
}

