import 'package:ayanax/data/repositories/spacex_repository_impl.dart';
import 'package:ayanax/domain/entities/launch_entity.dart';
import 'package:ayanax/domain/repositories/spacex_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

part 'launches_state.dart';

class LaunchesCubit extends Cubit<LaunchesState> {
  LaunchesCubit() : super(LaunchesInitial());

  final SpacexRepository _spacexRepository = SpacexRepositoryImpl();

  Future<void> load() async {
    emit(LaunchesLoading());
    final response = await _spacexRepository.getLaunches();
    emit(
      response.fold(
        (l) {
          return LaunchesLoadFailure(message: l.failureMessage);
        },
        (r) {
          // eye candy filter
          final filtered = r.where((e) {
            return [
              e.flickr != null,
              e.patch != null,
              !(e.name ?? '').toLowerCase().contains('starlink'),
            ].every(id);
          }).toList();
          final sorted = filtered.sorted((a, b) {
            return (b.flightNumber ?? -1).compareTo(a.flightNumber ?? -1);
          });
          return LaunchesLoaded(sorted);
        },
      ),
    );
  }
}
