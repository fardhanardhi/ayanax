import 'package:ayanax/data/models/rocket/rocket.dart';
import 'package:ayanax/data/models/ship.dart';
import 'package:equatable/equatable.dart';

class ArmadaEntity extends Equatable {
  final String id;
  final String? type;
  final int? mass;
  final String? image;
  final String? name;
  final int? active;
  final int? costPerLaunch;
  final int? successRatePct;
  final String? year;
  final String? home;
  final int? favorite;

  ArmadaEntity({
    required this.id,
    required this.type,
    required this.mass,
    required this.image,
    required this.name,
    required this.active,
    required this.costPerLaunch,
    required this.successRatePct,
    required this.year,
    required this.home,
    required this.favorite,
  });

  bool get isFav => favMap[favorite] ?? false;

  final favMap = {1: true, 0: false};

  factory ArmadaEntity.fromRocketModel(Rocket model) {
    return ArmadaEntity(
      id: model.id,
      type: model.type,
      mass: model.mass.kg.toInt(),
      image: model.flickrImages.firstOrNull,
      name: model.name,
      active: model.active ? 1 : 0,
      costPerLaunch: model.costPerLaunch.toInt(),
      successRatePct: model.successRatePct.toInt(),
      year: model.firstFlight.split('-').firstOrNull,
      home: model.country,
      favorite: 0,
    );
  }

  factory ArmadaEntity.fromShipModel(Ship model) {
    return ArmadaEntity(
      id: model.id ?? '',
      type: model.type,
      mass: model.massKg?.toInt(),
      image: model.image,
      name: model.name,
      active: (model.active ?? false) ? 1 : 0,
      costPerLaunch: 2000,
      successRatePct: 97,
      year: model.yearBuilt?.toString(),
      home: model.homePort,
      favorite: 0,
    );
  }

  factory ArmadaEntity.fromMap(Map<String, dynamic> json) {
    return ArmadaEntity(
      id: json['id'] as String,
      type: json['type'] as String?,
      mass: json['mass'] as int?,
      image: json['image'] as String?,
      name: json['name'] as String?,
      active: json['active'] as int?,
      costPerLaunch: json['cost_per_launch'] as int?,
      successRatePct: json['success_rate_pct'] as int?,
      year: json['year'] as String?,
      home: json['home'] as String?,
      favorite: json['favorite'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'mass': mass,
      'image': image,
      'name': name,
      'active': active,
      'cost_per_launch': costPerLaunch,
      'success_rate_pct': successRatePct,
      'year': year,
      'home': home,
      'favorite': favorite,
    };
  }

  ArmadaEntity copyWith({
    String? id,
    String? type,
    int? mass,
    String? image,
    String? name,
    int? active,
    int? costPerLaunch,
    int? successRatePct,
    String? year,
    String? home,
    int? favorite,
  }) {
    return ArmadaEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      mass: mass ?? this.mass,
      image: image ?? this.image,
      name: name ?? this.name,
      active: active ?? this.active,
      costPerLaunch: costPerLaunch ?? this.costPerLaunch,
      successRatePct: successRatePct ?? this.successRatePct,
      year: year ?? this.year,
      home: home ?? this.home,
      favorite: favorite ?? this.favorite,
    );
  }

  @override
  List<Object?> get props => [
    id,
    type,
    mass,
    image,
    name,
    active,
    costPerLaunch,
    successRatePct,
    year,
    home,
    favorite,
  ];
}
