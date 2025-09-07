part of 'fav_armada_cubit.dart';

abstract class FavArmadaState extends Equatable {
  const FavArmadaState();

  @override
  List<Object?> get props => [];
}

class FavArmadaInitial extends FavArmadaState {}

class FavArmadaLoading extends FavArmadaState {}

class FavArmadaLoaded extends FavArmadaState {
  const FavArmadaLoaded(this.armada, [this.mustResetSearch = false]);

  final List<ArmadaEntity> armada;
  final bool mustResetSearch;

  @override
  List<Object?> get props => [armada, mustResetSearch];
}

class FavArmadaLoadFailure extends FavArmadaState {
  final String? message;

  const FavArmadaLoadFailure({this.message});

  @override
  List<Object?> get props => [message];
}
