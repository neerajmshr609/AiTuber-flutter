import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_setting/src/response/response.list.conect.sns.model.dart';

import 'response/response.conect.sns.model.dart';
import 'response/response.list.image.gift.model.dart';

class SettingService extends BaseService {
  final firebaseInstance = FirebaseFirestore.instance.collection("setting");

  Future<List<TutorialModel>> getTutorialImage() async {
    var result = await firebaseInstance
        .doc("tutorial")
        .collection('image')
        .orderBy("show", descending: false)
        .withConverter<TutorialModel>(
          fromFirestore: (snapshot, options) {
            return TutorialModel.fromJson(snapshot.data() ?? {});
          },
          toFirestore: (value, options) => value.toJson(),
        )
        .get();
    return result.docs.map((e) {
      // print(e.data().toJson());
      return e.data();
    }).toList();
  }

  Future<String> getUniLink() async {
    var result = await firebaseInstance
        .doc("hostUnilink")
        .withConverter<String>(
          fromFirestore: (snapshot, options) {
            return snapshot.data()?['host'];
          },
          toFirestore: (value, options) => {'host': value},
        )
        .get();
    return result.data() ?? '';
  }

  Future<List<String>> getListImageGift() async {
    List<String> result = [];
    try {
      var responseData = await get<ResponseListImageGiftModel>(
        route: "gifts/effects",
        onConvert: (data) {
          return ResponseListImageGiftModel.fromJson(data ?? {});
        },
        headers: {
          // 'Content-Type': 'application/json',
        },
      );
      if (responseData != null && responseData.status == "success") {
        result = responseData.data ?? [];
        return result;
      }
    } catch (e) {}
    return result;
  }

  Future<List<String>> getListImageDefault(Gender gender) async {
    List<String> resultImage = [];
    try {
      var result = await firebaseInstance.doc("images").get();
      print(result.data());
      if (result.data() != null &&
          result.data()!.keys.isNotEmpty &&
          result.data()!.keys.contains(gender.name)) {
        if (result.data()![gender.name].runtimeType == List) {
          for (var element in result.data()![gender.name]) {
            resultImage.add(element.toString());
          }
          return resultImage;
        }
      }
    } catch (e) {
      print("Loi: $e");
    }
    return resultImage;
  }

  Future<NameRandomModel> getListNameDefault() async {
    NameRandomModel nameRandomModel =
        NameRandomModel(listNameOfMale: [], listNameOfFemale: []);
    try {
      var result = await firebaseInstance.doc("names").get();
      if (result.data() != null && result.data()!.keys.isNotEmpty) {
        if (result.data()!.keys.contains("female") &&
            result.data()!["female"].runtimeType == List) {
          for (var element in result.data()!["female"]) {
            nameRandomModel.listNameOfFemale.add(element.toString());
          }
        }
        if (result.data()!.keys.contains("male") &&
            result.data()!["male"].runtimeType == List) {
          for (var element in result.data()!["male"]) {
            nameRandomModel.listNameOfMale.add(element.toString());
          }
        }
      }
    } catch (e) {
      print("Loi: $e");
    }
    return nameRandomModel;
  }

  Future<List<ConectSnsModel>> getListConectSnsModel(String token) async {
    var response = await get<ResponseListConectSnsModel>(
      route: 'users/linked_accounts',
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      },
      onConvert: (mapData) {
        return ResponseListConectSnsModel.fromJson(mapData ?? {});
      },
    );
    if (response?.status == "success") {
      return response?.data ?? [];
    } else {
      return [];
    }
  }

  Future<bool> conectSns(
      {required String token,
      required String uid,
      required String avatar,
      required String name,
      required String snsLogin}) async {
    var body = {
      'uid': uid,
      'avatar': avatar,
      'name': name,
      'sns_login': snsLogin,
    };
    try {
      var responseUserData = await post<ResponseConectSnsModel>(
        api: "users/linked_accounts",
        onConvert: (data) {
          return ResponseConectSnsModel.fromJson(data ?? {});
        },
        body: body,
        headers: {'Authorization': 'Bearer $token'},
      );
      if (responseUserData?.status == "success") {
        return true;
      }
    } catch (e) {
      print("error: $e");
    }
    return false;
  }

  Future<bool> disConectSns(
      {required String token, required int idConectSns}) async {
    try {
      var responseData = await delete<ResponseConectSnsModel>(
        api: "/users/linked_accounts/$idConectSns",
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {
          return ResponseConectSnsModel.fromJson(data ?? {});
        },
      );
      if (responseData?.status == "success") {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<String> getLinkPolicy() async {
    try {
      var result = await firebaseInstance
          .doc("link")
          .withConverter<String>(
            fromFirestore: (snapshot, options) {
              return snapshot.data()?['policy'];
            },
            toFirestore: (value, options) => {'policy': value},
          )
          .get();
      print("object: ${result.data()}");
      return result.data() ?? '';
    } catch (e) {
      print("Loi: $e");
      return "";
    }
  }

  Stream<double> getSpeedAnimate() {
    var result = firebaseInstance
        .doc("animate")
        .withConverter<double>(
          fromFirestore: (snapshot, options) {
            return double.tryParse(
                    snapshot.data()?['speed'].toString() ?? '0.02') ??
                0.02;
          },
          toFirestore: (value, options) => {'speed': value},
        )
        .snapshots();
    return result.map((event) => event.data() ?? 0.02);
  }

  Stream<double> getRatioSpeedAnimate() {
    var result = firebaseInstance
        .doc("animate")
        .withConverter<double>(
          fromFirestore: (snapshot, options) {
            return double.tryParse(
                    snapshot.data()?['ratio'].toString() ?? '1.5') ??
                1.5;
          },
          toFirestore: (value, options) => {'ratio': value},
        )
        .snapshots();
    return result.map((event) => event.data() ?? 1.5);
  }

  Future<Map<String, dynamic>> getParams() async {
    var result = await firebaseInstance
        .doc("params")
        .withConverter<Map<String, dynamic>>(
          fromFirestore: (snapshot, options) {
            return  snapshot.data() ?? {};
          },
          toFirestore: (value, options) => {},
        )
        .get();
    return result.data() ?? {};
  }
}
