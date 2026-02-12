import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import '../../../core/general_widgets/common_utils.dart';
import '../../../core/general_widgets/show_snackbar.dart';
import '../../../data/network/api_endpoints.dart';
import '../app_exception.dart';
import '../checkStatus.dart';
import 'baseapi_services.dart';

class NetworkApiServices extends BaseApiServices {
  final Dio _dio = Dio();
  @override
  Future<dynamic> getGetApiResponse(BuildContext context,{
    String? url,
    Map<String, dynamic>? body,
  }) async {
    ApiStatus.status = false;
    dynamic responseJson;
    try {
      var headers = {
        'Authorization': ApiEndpoints.bearer,
        'Content-Type': 'application/json',
      };
      var request = http.Request('GET', Uri.parse(url.toString()));
      if (body != null) {
        request.body = json.encode(body);
      }
      request.headers.addAll(headers);
      print('✅ request body: ${request.body}');
      print('✅ request headers: ${request.headers}');
      http.StreamedResponse streamedResponse =
      await request.send().timeout(const Duration(seconds: 15));
      final response = await http.Response.fromStream(streamedResponse);
      print('✅ response body: ${response.body}');
      print('✅ response statusCode: ${response.statusCode}');
      if (response.statusCode == 200) {
        ApiStatus.status = true;
        print('✅ Status: ${ApiStatus.status}');
        responseJson = jsonDecode(response.body);
      } else {
        ApiStatus.status = false;
        print('❌ Status: ${ApiStatus.status}');
        responseJson = returnResponse(response);
      }
    } on SocketException {
      ApiStatus.status = false;
      print('❌ No Internet');
      throw FetchDataException("No Internet Connection");
    } catch (e) {
      ApiStatus.status = false;
      print('❌ Error: $e');
      throw e;
    }
    return responseJson;
  }




  // @override
  // Future<dynamic> getPostApiResponse(String url, dynamic data) async {
  //   dynamic responseJson;
  //   try {
  //     http.Response response = await http.post(Uri.parse(url), body: data, headers: {
  //       // 'Authorization': "Bearer $token"
  //     }).timeout(const Duration(seconds: 10));
  //     print(response.body);
  //     responseJson = returnResponse(response);
  //     if (responseJson is Map<String, dynamic>) {
  //       ApiStatus.status = responseJson['response']["status"] ??"";
  //     }
  //
  //     return responseJson;
  //   } on SocketException {
  //     Utils.toastMessage("No Internet Connection");
  //     throw FetchDataException("No Internet Connection");
  //   } catch (e) {
  //     Utils.toastMessage(e.toString());
  //     throw e;
  //   }
  // }



  static Future<File> convertToPng(File file) async {
    try {
      final bytes = await file.readAsBytes();
      final image = img.decodeImage(bytes);
      if (image == null) return file; // fallback if decode fails
      final resized = img.copyResize(image, width: 800);
      final pngBytes = img.encodePng(resized, level: 6);
      final newPath =
          "${file.parent.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.png";
      final newFile = File(newPath)..writeAsBytesSync(pngBytes);
      print("🔄 Converted & Compressed: ${newFile.path}");
      return newFile;
    } catch (e) {
      throw Exception("Error converting to PNG: $e");
    }
  }




  Future<dynamic> getPostApiResponse(
      BuildContext context,
      String url,
      dynamic data, {
        Map<String, String>? files,
      }) async {
    try {
      dynamic requestData;

      if (files != null && files.isNotEmpty) {
        // ✅ Multipart case
        FormData formData = FormData.fromMap(data);

        for (var entry in files.entries) {
          final filePath = entry.value;
          if (filePath.isNotEmpty && File(filePath).existsSync()) {
            formData.files.add(
              MapEntry(
                entry.key,
                await MultipartFile.fromFile(filePath),
              ),
            );
          }
        }
        requestData = formData;
      } else {
        // ✅ Raw JSON case
        requestData = data;
      }

      final response = await _dio.post(
        url,
        data: requestData,
        options: Options(
          headers: {
            'Authorization': ApiEndpoints.bearer,
            if (files == null || files.isEmpty)
              'Content-Type': 'application/json',
          },
        ),
      );

      print("📩 Raw Response Type: ${response.data.runtimeType}");
      print("📩 Raw Response: ${response.data}");
      print('Raw url : $url');

      print('requestData : $requestData');

      // 🔹 Ensure consistent Map return
      if (response.data is String) {
        return jsonDecode(response.data);
      } else {
        return response.data;
      }
    } catch (e) {
      print("❌ Error: $e");
      throw Exception(e.toString());
    }
  }


  @override
  Future<dynamic> getDeleteApiResponse(BuildContext context, String url, dynamic body) async {
    dynamic responseJson;
    try {
      http.Response response = await http.delete(Uri.parse(url), body: body);
      responseJson = returnResponse(response);
      var message = responseJson["response"]['msg'];
      showSnackBars(context: context, message: message);
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
      case 500:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            "Error occurred while communicating with server with status code ${response.statusCode}");
    }
  }
}
