import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/data/repositories/spacex_repository_impl.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:ayanax/domain/repositories/spacex_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'armada_state.dart';

enum ViewArmada { grid, list }

enum SortArmada { asc, desc, none }

class ArmadaCubit extends Cubit<ArmadaState> {
  ArmadaCubit() : super(ArmadaInitial());
  ViewArmada viewArmada = ViewArmada.list;
  SortArmada sortArmada = SortArmada.asc;
  List<ArmadaEntity> armada = [];

  final SpacexLocalDatasource _spacexLocalDatasource = SpacexLocalDatasource();
  final SpacexRepository _spacexRepository = SpacexRepositoryImpl();

  void setView() {
    viewArmada = viewArmada == ViewArmada.list
        ? ViewArmada.grid
        : ViewArmada.list;
    emit(ArmadaLoading());
    emit(ArmadaLoaded(armada, viewArmada, sortArmada));
  }

  Future<void> sort() async {
    sortArmada = sortArmada == SortArmada.asc
        ? SortArmada.desc
        : SortArmada.asc;
    await _showAllLocal();
  }

  Future<void> load() async {
    emit(ArmadaLoading());
    final response = await _spacexRepository.getArmadas(sortArmada);
    response.fold(
      (l) {
        emit(ArmadaLoadFailure(message: l.failureMessage));
      },
      (r) {
        armada = r;
        emit(ArmadaLoaded(r, viewArmada, sortArmada));
      },
    );
  }

  Future<void> showAllLocalData() async {
    await _showAllLocal();
  }

  Future<void> _showAllLocal() async {
    try {
      final armadaDataLocal = await _spacexLocalDatasource.getArmadas(
        sortArmada,
      );
      armada = armadaDataLocal;
      emit(ArmadaLoaded(armadaDataLocal, viewArmada, sortArmada));
    } catch (error) {
      emit(ArmadaLoadFailure(message: error.toString()));
    }
  }

  Future<void> reloadLocalData({bool mustResetSearch = false}) async {
    try {
      final armadaDataLocal = await _spacexLocalDatasource.getArmadas(
        sortArmada,
      );
      armada = armadaDataLocal;
      emit(
        ArmadaLoaded(armadaDataLocal, viewArmada, sortArmada, mustResetSearch),
      );
    } catch (error) {
      emit(ArmadaLoadFailure(message: error.toString()));
    }
  }

  Future<void> search(String keyword) async {
    try {
      final armadaDataLocal = await _spacexLocalDatasource.searchArmada(
        keyword,
        sortArmada,
      );
      armada = armadaDataLocal;
      emit(ArmadaLoaded(armadaDataLocal, viewArmada, sortArmada));
    } catch (error) {
      emit(ArmadaLoadFailure(message: error.toString()));
    }
  }
}
