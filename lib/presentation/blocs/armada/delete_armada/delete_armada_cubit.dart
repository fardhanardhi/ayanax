import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'delete_armada_state.dart';

class DeleteArmadaCubit extends Cubit<DeleteArmadaState> {
  DeleteArmadaCubit() : super(DeleteArmadaInitial());

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();

  Future<void> delete({required String id}) async {
    emit(DeleteArmadaLoading());
    try {
      await _spacexLocalDatasource.deleteArmada(id);
      emit(DeleteArmadaSuccess());
    } catch (error) {
      emit(DeleteArmadaFailure(message: error.toString()));
    }
  }
}
