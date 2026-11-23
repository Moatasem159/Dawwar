import 'dart:io';
import 'package:dawwar_app/core/api/interceptors/accept_language_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
@module
abstract class DioFactory {
  @lazySingleton
  Dio createInstance(AcceptLanguageInterceptor acceptLanguageInterceptor) {
    return buildDio(interceptors: [acceptLanguageInterceptor]);
  }
}

Dio buildDio({List<Interceptor> interceptors = const []}) {
  const Duration timeout = Duration(seconds: 20);
  final Dio dio = Dio();
  const String baseUrl = "https://localhost:8443/api";
  dio
    ..options.baseUrl = baseUrl
    ..options.headers = {
      "Content-Type": "application/json",
      "Accept": "application/vnd.dawwar+json;v=1.0",
    }
    ..options.sendTimeout = timeout
    ..options.connectTimeout = timeout
    ..options.receiveTimeout = timeout
    ..options.receiveDataWhenStatusError = true
    ..options.followRedirects = false
    ..interceptors.addAll([
      ...interceptors,
      PrettyDioLogger(request: true, requestBody: true),
    ]);

  (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
    final HttpClient client = HttpClient();
    client.idleTimeout = timeout;
    client.badCertificateCallback = (cert, host, port) => true;
    return client;
  };
  return dio;
}