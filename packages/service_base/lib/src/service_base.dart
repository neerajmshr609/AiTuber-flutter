// TODO: Put public facing types in this file.

/// Checks if you are awesome. Spoiler: you are.
///
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

// const String host = 'http://192.168.1.152:3001';
const String host =
    'https://ye7v418yzc.execute-api.ap-northeast-1.amazonaws.com/production';
// const String host = 'https://7a50-171-229-241-74.ngrok-free.app';

class BaseService {
  Future<T?> get<T>(
      {required String route,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout}) async {
    var client = http.Client();
    print("url get: $host/$route");
    print("headers get: $headers");
    try {
      var response = await client
          .get(Uri.parse('$host/$route'), headers: headers)
          .timeout(Duration(seconds:timeout?? 10));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");
      if (onConvert == null) return response.statusCode as T;
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService get ${route} $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> post<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout,
      required Map body}) async {
    var client = http.Client();
    try {
      print("url post: $host/$api");
      print("request: $body");
      var response = await client
          .post(Uri.parse('$host/$api'), body: body, headers: headers)
          .timeout(Duration(seconds: timeout ?? 10));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> postBodyString<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeOut,
      required Map body}) async {
    var client = http.Client();
    if (headers == null) {
      headers = {'Content-Type': 'application/json'};
    } else {
      headers['Content-Type'] = 'application/json';
    }
    print('$host/$api');
    try {
      print("responseBody: ${json.encode(body)}");
      var response = await client
          .post(Uri.parse('$host/$api'),
              body: json.encode(body), headers: headers)
          .timeout(Duration(seconds: timeOut ?? 10));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> patch<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout,
      required Map body}) async {
    var client = http.Client();
    try {
      print("url get: $host/$api");
      print("response: $body");
      var response = await client
          .patch(Uri.parse('$host/$api'), body: body, headers: headers)
          .timeout(Duration(seconds: timeout ?? 10));
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> upFile<T>({
    required File file,
    required String path,
    int? timeOut,
    Map<String, String>? headers,
    T Function(Map<String, dynamic>?)? onConvert,
  }) async {
    try {
      var url = '$host/$path';
      var request = http.MultipartRequest(
        'PUT',
        Uri.parse(url),
      );
      request.headers.addAll(headers ?? {});
      var data = await http.MultipartFile.fromPath(
        'uploaded_file',
        file.path,
      );
      request.files.add(data);
      var response =
          await request.send().timeout(Duration(seconds: timeOut ?? 10));
      print("responseUpFile: ${response.statusCode}");
      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        print('Response body: $responseBody');
        if (onConvert == null) {
          return true as T;
        }
        var decodedResponse = jsonDecode(responseBody) as Map<String, dynamic>;
        return onConvert(decodedResponse);
      } else {
        // print('Upload failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('BaseService post $e');
    }
    return null;
  }

  Future<T?> delete<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout,
      Map? body}) async {
    var client = http.Client();
    try {
      print("url get: $host/$api");
      print("response: $body");
      var response = await client
          .delete(Uri.parse('$host/$api'), body: body, headers: headers)
          .timeout(Duration(seconds: timeout ?? 10));
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
      rethrow;
    } finally {
      client.close();
    }
  }

  Future<void> getByteFromLink({
    required String route,
    required Function(List<int> data) callBack,
    int? timeout,
  }) async {
    var httpClient = http.Client();
    var request = http.Request('GET', Uri.parse(route));
    var response = httpClient.send(request).timeout(Duration(seconds: timeout ?? 5));

    List<List<int>> chunks = [];
    int downloaded = 0;

    response.asStream().listen((http.StreamedResponse r) {
      r.stream.listen((List<int> chunk) {
        // Display percentage of completion
        print('downloadPercentage: ${downloaded / r.contentLength! * 100}');

        chunks.add(chunk);
        downloaded += chunk.length;
      }, onDone: () async {
        // Display percentage of completion
        print('downloadPercentage: ${downloaded / r.contentLength! * 100}');

        // Save the file
        final Uint8List bytes = Uint8List(r.contentLength!);
        int offset = 0;
        for (List<int> chunk in chunks) {
          bytes.setRange(offset, offset + chunk.length, chunk);
          offset += chunk.length;
        }
        callBack(bytes);
        return;
      });
    });
  }

  Future<void> getByte({
    required String route,
    required Function(List<int> data) callBack,
  }) async {
    var httpClient = http.Client();
    var request = http.Request('GET', Uri.parse('$host/$route'));
    var response = httpClient.send(request);

    List<List<int>> chunks = [];
    int downloaded = 0;

    response.asStream().listen((http.StreamedResponse r) {
      r.stream.listen((List<int> chunk) {
        // Display percentage of completion
        print('downloadPercentage: ${downloaded / r.contentLength! * 100}');

        chunks.add(chunk);
        downloaded += chunk.length;
      }, onDone: () async {
        // Display percentage of completion
        print('downloadPercentage: ${downloaded / r.contentLength! * 100}');

        // Save the file
        final Uint8List bytes = Uint8List(r.contentLength!);
        int offset = 0;
        for (List<int> chunk in chunks) {
          bytes.setRange(offset, offset + chunk.length, chunk);
          offset += chunk.length;
        }
        callBack(bytes);
        return;
      });
    });
  }

  Future<bool> sendFileToServer(
      String path, File file, Map<String, String> data) async {
    var uri = Uri.parse('$host/$path');
    late MediaType mediatype;
    if (file.path.contains('.m4a') || file.path.contains('.mp3')) {
      mediatype = MediaType('audio', file.path.split('.').last);
    } else if (file.path.contains('.jepg') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('image', file.path.split('.').last);
    } else if (file.path.contains('.mp4') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('video', file.path.split('.').last);
    } else {
      mediatype = MediaType('application', 'x-tar');
    }

    var request = http.MultipartRequest('POST', uri)
      ..fields.addAll(data)
      ..files.add(await http.MultipartFile.fromPath('files', file.path,
          contentType: mediatype));
    var response = await request.send();
    if (response.statusCode == 200) return true;
    return false;
  }

  Future<bool> sendMultiImageFileToServer(
      String path, List<String> file, Map<String, String> data) async {
    var uri = Uri.parse('$host/$path');
    late MediaType mediatype;
    mediatype = MediaType('application', 'x-tar');

    var request = http.MultipartRequest('POST', uri)..fields.addAll(data);
    for (var element in file) {
      http.MultipartFile multi = await http.MultipartFile.fromPath(
          'files', element,
          contentType: mediatype);
      request.files.add(multi);
    }

    var response = await request.send();
    if (response.statusCode == 200) return true;
    return false;
  }
}
