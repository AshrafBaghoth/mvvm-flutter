import 'package:apisonic/features/gold/data/repo/gold_repo.dart';
import 'package:apisonic/features/gold/presentation/cubit/gold_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoldCubit extends Cubit<GoldState> {
  final GoldRepo goldRepo;
  GoldCubit(this.goldRepo) : super(GoldInitial());

  Future<void> fetchGold() async {
    emit(GoldLoading());
    final result = await goldRepo.getGold();
    result.fold((error) {
      emit(GoldError(message: error));
    }, (goldModel) => emit(GoldSuccess(goldModel: goldModel)));
  }
}
