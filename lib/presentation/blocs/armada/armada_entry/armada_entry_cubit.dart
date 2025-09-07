import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'armada_entry_state.dart';

class ArmadaEntryCubit extends Cubit<ArmadaEntryState> {
  ArmadaEntryCubit() : super(ArmadaEntryInitial());

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();

  Future<void> insert({required ArmadaEntity armada}) async {
    emit(ArmadaEntryLoading());
    try {
      await _spacexLocalDatasource.insertArmada([armada]);
      emit(ArmadaEntrySuccess());
    } catch (error) {
      emit(ArmadaEntryFailure(message: error.toString()));
    }
  }

  Future<void> update({required ArmadaEntity armada}) async {
    emit(ArmadaEntryLoading());
    try {
      await _spacexLocalDatasource.updateArmada(armada);
      emit(ArmadaEntrySuccess());
    } catch (error) {
      emit(ArmadaEntryFailure(message: error.toString()));
    }
  }
}
