import 'package:apisonic/features/gold/data/models/gold_model.dart';

abstract class GoldState {}

class GoldInitial extends GoldState {}

class GoldLoading extends GoldState {}

class GoldSuccess extends GoldState {
  final GoldModel goldModel;
  GoldSuccess({required this.goldModel});
}

class GoldError extends GoldState {
  final String message;
  GoldError({required this.message});
}
