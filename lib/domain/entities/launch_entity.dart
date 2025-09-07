import 'package:ayanax/data/models/launch/launch.dart';
import 'package:equatable/equatable.dart';

class LaunchEntity extends Equatable {
  final String id;
  final String? patch;
  final String? flickr;
  final String? rocket;
  final String? launchpad;
  final int? flightNumber;
  final String? name;
  final String? dateUtc;
  final String? dateLocal;
  final int? upcoming;

  const LaunchEntity({
    required this.id,
    required this.patch,
    required this.flickr,
    required this.rocket,
    required this.launchpad,
    required this.flightNumber,
    required this.name,
    required this.dateUtc,
    required this.dateLocal,
    required this.upcoming,
  });

  factory LaunchEntity.fromModel(Launch model) {
    return LaunchEntity(
      id: model.id,
      patch: model.links.patch.small ?? model.links.patch.large,
      flickr:
          model.links.flickr.original.firstOrNull ??
          model.links.flickr.small.firstOrNull,
      rocket: model.rocket,
      launchpad: model.launchpad,
      flightNumber: model.flightNumber.toInt(),
      name: model.name,
      dateUtc: model.dateUtc,
      dateLocal: model.dateLocal,
      upcoming: model.upcoming ? 1 : 0,
    );
  }
  factory LaunchEntity.fromMap(Map<String, dynamic> json) {
    return LaunchEntity(
      id: json['id'] as String,
      patch: json['patch'] as String?,
      flickr: json['flickr'] as String?,
      rocket: json['rocket'] as String?,
      launchpad: json['launchpad'] as String?,
      flightNumber: json['flight_number'] as int?,
      name: json['name'] as String?,
      dateUtc: json['date_utc'] as String?,
      dateLocal: json['date_local'] as String?,
      upcoming: json['upcoming'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patch': patch,
      'flickr': flickr,
      'rocket': rocket,
      'launchpad': launchpad,
      'flight_number': flightNumber,
      'name': name,
      'date_utc': dateUtc,
      'date_local': dateLocal,
      'upcoming': upcoming,
    };
  }

  LaunchEntity copyWith({
    String? id,
    String? patch,
    String? flickr,
    String? rocket,
    String? launchpad,
    int? flightNumber,
    String? name,
    String? dateUtc,
    String? dateLocal,
    int? upcoming,
  }) {
    return LaunchEntity(
      id: id ?? this.id,
      patch: patch ?? this.patch,
      flickr: flickr ?? this.flickr,
      rocket: rocket ?? this.rocket,
      launchpad: launchpad ?? this.launchpad,
      flightNumber: flightNumber ?? this.flightNumber,
      name: name ?? this.name,
      dateUtc: dateUtc ?? this.dateUtc,
      dateLocal: dateLocal ?? this.dateLocal,
      upcoming: upcoming ?? this.upcoming,
    );
  }

  @override
  List<Object?> get props => [
    id,
    patch,
    flickr,
    rocket,
    launchpad,
    flightNumber,
    name,
    dateUtc,
    dateLocal,
    upcoming,
  ];
}
