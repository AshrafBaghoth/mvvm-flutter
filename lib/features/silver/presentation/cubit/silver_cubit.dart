
import 'package:apisonic/features/silver/data/repo/silver_repo.dart';
import 'package:apisonic/features/silver/presentation/cubit/silver_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SilverCubit extends Cubit<SilverState> {
  final SilverRepo silverRepo;
  SilverCubit(this.silverRepo) : super(SilverInitial());

  Future<void> fetchSilver() async {
    emit(SilverLoading());
    final result = await silverRepo.getSilver();
    result.fold((error) {
      emit(SilverError(message: error));
    }, (silverModel) => emit(SilverSuccess(silverModel: silverModel)));
  }
}
