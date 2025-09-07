import 'package:ayanax/domain/entities/armada_entity.dart';
import 'package:ayanax/domain/entities/launch_entity.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:sqflite/sqflite.dart';
import 'package:ayanax/common/core/local_db.dart';

class SpacexLocalDatasource {
  final dbProvider = LocalDb.instance;

  // launches

  Future<List<LaunchEntity>> getLaunches() async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> allRows = await db!.query('launch');
    return allRows.map(LaunchEntity.fromMap).toList();
  }

  Future<void> insertLaunches(List<LaunchEntity> launches) async {
    final db = await dbProvider.database;
    var batch = db!.batch();
    for (var element in launches) {
      batch.insert(
        'launch',
        element.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit();
  }

  Future<void> deleteLaunch(String id) async {
    final db = await dbProvider.database;
    await db!.delete('launch', where: "id = ?", whereArgs: [id]);
  }

  Future<LaunchEntity?> getLaunch(String id) async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> maps = await db!.query(
      'launch',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return LaunchEntity.fromMap(maps.first);
    }
    return null;
  }

  // armada

  Future<List<ArmadaEntity>> getArmadas(SortArmada sort) async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> allRows = await db!.query(
      'armada',
      orderBy: sort == SortArmada.asc ? 'name ASC' : 'name DESC',
    );
    return allRows.map(ArmadaEntity.fromMap).toList();
  }

  Future<List<ArmadaEntity>> getFavArmadas() async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> allRows = await db!.query(
      'armada',
      where: 'favorite = 1',
    );
    return allRows.map(ArmadaEntity.fromMap).toList();
  }

  Future<void> insertArmada(List<ArmadaEntity> armadas) async {
    final db = await dbProvider.database;
    var batch = db!.batch();
    for (var element in armadas) {
      batch.insert(
        'armada',
        element.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit();
  }

  Future<void> updateArmada(ArmadaEntity armada) async {
    final db = await dbProvider.database;
    await db!.update(
      'people',
      armada.toMap(),
      where: "id = ?",
      whereArgs: [armada.id],
    );
  }

  Future<void> deleteArmada(String id) async {
    final db = await dbProvider.database;
    await db!.delete('armada', where: "id = ?", whereArgs: [id]);
  }

  Future<ArmadaEntity?> getArmada(String id) async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> maps = await db!.query(
      'armada',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return ArmadaEntity.fromMap(maps.first);
    }
    return null;
  }

  Future<void> updateFav(ArmadaEntity armada) async {
    final db = await dbProvider.database;
    await db!.update(
      'armada',
      {'favorite': armada.favorite == 0 ? 1 : 0},
      where: "id = ?",
      whereArgs: [armada.id],
    );
  }

  Future<List<ArmadaEntity>> searchArmada(
    String keyword,
    SortArmada sort,
  ) async {
    final db = await dbProvider.database;
    final String order = sort == SortArmada.asc ? 'ASC' : 'DESC';
    List<Map<String, dynamic>> maps = await db!.rawQuery(
      "select * from armada where "
      "mass like '%$keyword%' or "
      "name like '%$keyword%' or "
      "cost_per_launch like '%$keyword%' or "
      "success_rate_pct like '%$keyword%' or "
      "year like '%$keyword%' or "
      "home like '%$keyword%' "
      "order by name $order",
    );
    List<ArmadaEntity> armada = maps
        .map((item) => ArmadaEntity.fromMap(item))
        .toList();
    return armada;
  }

  Future<List<ArmadaEntity>> searchFavArmada(String keyword) async {
    final db = await dbProvider.database;
    List<Map<String, dynamic>> maps = await db!.rawQuery(
      "select * from armada where "
      "( "
      "mass like '%$keyword%' or "
      "name like '%$keyword%' or "
      "cost_per_launch like '%$keyword%' or "
      "success_rate_pct like '%$keyword%' or "
      "year like '%$keyword%' or "
      "home like '%$keyword%' or "
      ") "
      "and favorite=1",
    );
    List<ArmadaEntity> armada = maps
        .map((item) => ArmadaEntity.fromMap(item))
        .toList();
    return armada;
  }
}
