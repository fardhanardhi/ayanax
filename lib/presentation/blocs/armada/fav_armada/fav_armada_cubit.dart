import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'fav_armada_state.dart';

class FavArmadaCubit extends Cubit<FavArmadaState> {
  FavArmadaCubit() : super(FavArmadaInitial());

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();

  Future<void> showAllFavData() async {
    emit(FavArmadaLoading());
    try {
      final userDataLocal = await _spacexLocalDatasource.getFavArmadas();
      emit(FavArmadaLoaded(userDataLocal));
    } catch (error) {
      emit(FavArmadaLoadFailure(message: error.toString()));
    }
  }

  Future<void> reloadFavLocalData({bool mustResetSearch = false}) async {
    try {
      final userDataLocal = await _spacexLocalDatasource.getFavArmadas();
      emit(FavArmadaLoaded(userDataLocal, mustResetSearch));
    } catch (error) {
      emit(FavArmadaLoadFailure(message: error.toString()));
    }
  }

  Future<void> searchFav(String keyword) async {
    emit(FavArmadaLoading());
    try {
      final userDataLocal = await _spacexLocalDatasource.searchFavArmada(
        keyword,
      );
      emit(FavArmadaLoaded(userDataLocal));
    } catch (error) {
      emit(FavArmadaLoadFailure(message: error.toString()));
    }
  }
}
