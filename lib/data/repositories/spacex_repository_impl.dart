import 'package:ayanax/common/core/failure.dart';
import 'package:ayanax/common/core/helpers/api_helpers.dart';
import 'package:ayanax/data/datasources/local/spacex_local_datasource.dart';
import 'package:ayanax/data/datasources/remote/spacex_remote_datasource.dart';
import 'package:ayanax/data/models/launch/launch.dart';
import 'package:ayanax/data/models/rocket/rocket.dart';
import 'package:ayanax/data/models/ship.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:ayanax/domain/entities/launch_entity.dart';
import 'package:ayanax/domain/repositories/spacex_repository.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:dartz/dartz.dart';

class SpacexRepositoryImpl extends SpacexRepository {
  final _remote = SpacexRemoteDatasource();
  final _local = SpacexLocalDatasource();

  @override
  Future<Either<Failure, List<LaunchEntity>>> getLaunches() async {
    try {
      final local = await _local.getLaunches();
      if (local.isNotEmpty) {
        return Right(local);
      } else {
        final res = await _remote.getAllLaunches();
        final resModel = ApiHelpers.convertResponseToList<Launch>(
          res,
          (e) => Launch.fromJson(e),
        );
        final resEntity = resModel
            .map((e) => LaunchEntity.fromModel(e))
            .toList();
        await _local.insertLaunches(resEntity);
        return Right(resEntity);
      }
    } catch (e) {
      return Left(
        RequestFailure(
          code: -1,
          message: 'Error get launches',
          data: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<ArmadaEntity>>> getArmadas(
    SortArmada sort,
  ) async {
    try {
      final local = await _local.getArmadas(sort);
      if (local.isNotEmpty) {
        return Right(local);
      } else {
        final resRockets = await _remote.getAllRockets();
        final resShips = await _remote.getAllShips();
        final resRocketsModel = ApiHelpers.convertResponseToList<Rocket>(
          resRockets,
          (e) => Rocket.fromJson(e),
        );
        final resShipsModel = ApiHelpers.convertResponseToList<Ship>(
          resShips,
          (e) => Ship.fromJson(e),
        );
        final resRocketEntity = resRocketsModel
            .map((e) => ArmadaEntity.fromRocketModel(e))
            .toList();
        final resShipEntity = resShipsModel
            .map((e) => ArmadaEntity.fromShipModel(e))
            .toList();
        final resEntity = [...resRocketEntity, ...resShipEntity];
        final filtered = resEntity.where((e) {
          return [e.image != null].every(id);
        }).toList();
        await _local.insertArmada(filtered);
        return Right(resEntity);
      }
    } catch (e) {
      return Left(
        RequestFailure(
          code: -1,
          message: 'Error get armada',
          data: e.toString(),
        ),
      );
    }
  }
}
