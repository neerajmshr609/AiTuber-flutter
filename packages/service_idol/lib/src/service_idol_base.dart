import 'package:models/models.dart';
import 'package:service_base/service_base.dart';

import 'models/response.follow.idol.model.dart';
import 'models/response.idol.model.dart';
import 'models/response.list.follow.model.dart';

/// Checks if you are awesome. Spoiler: you are.
class IdolService extends BaseService {
  Future<IdolModel?> getProfileIdol(int idolId, String token) async {
    IdolModel? idolModel;
    try {
      var response = await get<ResponseIdolModel>(
        route: "idols/$idolId",
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json"
        },
        onConvert: (data) {
          return ResponseIdolModel.fromJson(data ?? {});
        },
      );
      if (response != null && response.status == "success") {
        idolModel = response.data?.idol;
        if (idolModel != null) {
          idolModel = idolModel.copyWith(
              followed: response.data?.followed,
              followerCount: response.data?.followerCount);
        }
      }
    } catch (e) {
      print("Error: $e");
    }
    return idolModel;
  }

  Future<ResponseModel<bool>> followIdol(int idolId, String token) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"idol_id": idolId.toString()};
    try {
      var response = await post<ResponseFollowIdolModel>(
        api: "users/follow",
        body: requestBody,
        headers: {"Authorization": "Bearer $token"},
        onConvert: (data) {
          return ResponseFollowIdolModel.fromJson(data ?? {});
        },
      );
      if (response != null) {
        if (response.status == "success") {
          responseModel.response = true;
          return responseModel;
        } else {
          responseModel.response = false;
          responseModel.errorModel = ErrorModel(
              title: response.message ?? "", content: response.message ?? "");
          return responseModel;
        }
      } else {
        responseModel.errorModel = ErrorModel(
          title: "",
          content: "",
        );
      }
    } catch (e) {
      responseModel.errorModel = ErrorModel(
        title: "",
        content: "",
      );
    }
    return responseModel;
  }

  Future<ResponseModel<bool>> unFollowIdol(int idolId, String token) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"idol_id": idolId.toString()};
    try {
      var response = await delete<ResponseFollowIdolModel>(
        api: "users/unfollow",
        body: requestBody,
        headers: {"Authorization": "Bearer $token"},
        onConvert: (data) {
          return ResponseFollowIdolModel.fromJson(data ?? {});
        },
      );
      if (response != null) {
        if (response.status == "success") {
          responseModel.response = true;
          return responseModel;
        } else {
          responseModel.response = false;
          responseModel.errorModel = ErrorModel(
              title: response.message ?? "", content: response.message ?? "");
          return responseModel;
        }
      } else {
        responseModel.errorModel = ErrorModel(
          title: "",
          content: "",
        );
      }
    } catch (e) {
      responseModel.errorModel = ErrorModel(
        title: "",
        content: "",
      );
    }
    return responseModel;
  }

  Future<List<RoomModel>> getListFollow(
      String token, int currentPageFollow) async {
    var listData = await get<List<RoomModel>>(
      route: 'users/follows?page=$currentPageFollow',
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        return ResponseListFollowModel.fromJson(mapData ?? {})
                .data
                ?.map((e) => e)
                .toList() ??
            [];
      },
    );
    return listData ?? [];
  }
}
