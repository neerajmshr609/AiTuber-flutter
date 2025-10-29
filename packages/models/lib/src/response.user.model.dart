import '../models.dart';

class ResponseModel<T> {
  ErrorModel? errorModel;
  T? response;
  ResponseModel({
    this.errorModel,
    this.response,
  });
}

class ResponseStatusModel {
  ResponseStatus status;
  String message;
  ResponseStatusModel({
    required this.status,
    required this.message,
  });
}

getResponseStatus(String status) {
  switch (status) {
    case "success":
      return ResponseStatus.success;
    case "error":
      return ResponseStatus.error;
    default:
      return ResponseStatus.error;
  }
}
