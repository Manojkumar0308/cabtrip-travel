import 'package:dio/dio.dart';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class API {

  final Dio _dio = Dio(

  );

  API() {
    _dio.options.baseUrl = ApiEndpoints.apiBaseUrl;
    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      compact: false,
      maxWidth: 90,
    ));
  }

  Dio get sendRequest => _dio;

}