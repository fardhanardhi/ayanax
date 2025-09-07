part of 'set_fav_armada_cubit.dart';

abstract class SetFavArmadaState extends Equatable {
  const SetFavArmadaState();

  @override
  List<Object?> get props => [];
}

class SetFavArmadaInitial extends SetFavArmadaState {}

class SetFavArmadaLoading extends SetFavArmadaState {}

class SetFavArmadaSuccess extends SetFavArmadaState {}

class SetFavArmadaFailure extends SetFavArmadaState {
  final String? message;

  const SetFavArmadaFailure({this.message});

  @override
  List<Object?> get props => [message];
}
