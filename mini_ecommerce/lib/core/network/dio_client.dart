import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DioClient {
  DioClient(this._dio);

  final Dio _dio;
  Dio get dio => _dio;
}
