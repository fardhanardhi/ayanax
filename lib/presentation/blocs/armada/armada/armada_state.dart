part of 'armada_cubit.dart';

abstract class ArmadaState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ArmadaInitial extends ArmadaState {}

class ArmadaLoading extends ArmadaState {}

class ArmadaLoaded extends ArmadaState {
  ArmadaLoaded(
    this.armada,
    this.view,
    this.sort, [
    this.mustResetSearch = false,
  ]);

  final List<ArmadaEntity> armada;
  final ViewArmada view;
  final SortArmada sort;
  final bool mustResetSearch;

  @override
  List<Object?> get props => [armada, view, sort, mustResetSearch];
}

class ArmadaLoadFailure extends ArmadaState {
  final String? message;

  ArmadaLoadFailure({this.message});

  @override
  List<Object?> get props => [message];
}
