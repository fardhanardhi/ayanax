import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'armada_detail_state.dart';

class ArmadaDetailCubit extends Cubit<ArmadaDetailState> {
  ArmadaDetailCubit() : super(ArmadaDetailInitial());

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();

  Future<void> load(String id) async {
    emit(ArmadaDetailLoading());
    try {
      final response = await _spacexLocalDatasource.getArmada(id);
      emit(ArmadaDetailLoaded(response));
    } catch (error) {
      // print(error.toString());
      emit(ArmadaDetailLoadFailure(message: error.toString()));
    }
  }

  Future<void> reload(String id) async {
    try {
      final response = await _spacexLocalDatasource.getArmada(id);
      emit(ArmadaDetailLoaded(response));
    } catch (error) {
      // print(error.toString());
      emit(ArmadaDetailLoadFailure(message: error.toString()));
    }
  }
}
