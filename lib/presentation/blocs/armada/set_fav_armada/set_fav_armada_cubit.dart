import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'set_fav_armada_state.dart';

class SetFavArmadaCubit extends Cubit<SetFavArmadaState> {
  SetFavArmadaCubit() : super(SetFavArmadaInitial());

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();

  Future<void> updateFav({required ArmadaEntity armada}) async {
    emit(SetFavArmadaLoading());
    try {
      await _spacexLocalDatasource.updateFav(armada);
      emit(SetFavArmadaSuccess());
    } catch (error) {
      emit(SetFavArmadaFailure(message: error.toString()));
    }
  }
}
