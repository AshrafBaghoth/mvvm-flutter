import 'package:dio/dio.dart';
import 'api_constants.dart';

class DioHelper {
  static late Dio dio;
static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: APIConstants.baseUrl,
        receiveDataWhenStatusError: false,
        connectTimeout: Duration(seconds: 20),
        receiveTimeout: Duration(seconds: 20),
        // headers: {'Content-Type': 'application/json' },
      ),
    );
  }
  



  Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await dio.get(endPoint, queryParameters: queryParameters);
    return response;
  }
  }

  

  
 

