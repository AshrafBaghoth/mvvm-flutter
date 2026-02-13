import 'package:apisonic/core/networking/api_constants.dart';
import 'package:apisonic/core/networking/dio_helper.dart';
import 'package:apisonic/features/silver/data/models/silver_model.dart';
import 'package:dartz/dartz.dart';

class SilverRepo {
  Future<Either<String, SilverModel>> getSilver() async {
    try {
      final res = await DioHelper.getData(endPoint: APIConstants.silverEndpoint);
      return right(SilverModel.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
    
  }
}
