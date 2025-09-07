import 'package:ayanax/common/core/failure.dart';
import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:ayanax/domain/entities/launch_entity.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:dartz/dartz.dart';

abstract class SpacexRepository {
  Future<Either<Failure, List<LaunchEntity>>> getLaunches();

  Future<Either<Failure, List<ArmadaEntity>>> getArmadas(SortArmada sort);
}
