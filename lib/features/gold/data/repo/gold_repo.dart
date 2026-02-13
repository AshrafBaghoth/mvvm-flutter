import 'package:apisonic/core/networking/api_constants.dart';
import 'package:apisonic/core/networking/dio_helper.dart';
import 'package:apisonic/features/gold/data/models/gold_model.dart';
import 'package:dartz/dartz.dart';

class GoldRepo {
  Future<Either<String, GoldModel>> getGold() async {
    try {
      final res = await DioHelper.getData(endPoint: APIConstants.goldEndpoint);
      return right(GoldModel.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
    
  }
}
