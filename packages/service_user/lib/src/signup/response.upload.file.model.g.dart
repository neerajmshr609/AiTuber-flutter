// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.upload.file.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseUploadFileModel _$ResponseUploadFileModelFromJson(
        Map<String, dynamic> json) =>
    ResponseUploadFileModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] as String?,
    );

Map<String, dynamic> _$ResponseUploadFileModelToJson(
        ResponseUploadFileModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
