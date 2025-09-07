part of 'armada_detail_cubit.dart';

abstract class ArmadaDetailState extends Equatable {
  const ArmadaDetailState();

  @override
  List<Object?> get props => [];
}

class ArmadaDetailInitial extends ArmadaDetailState {}

class ArmadaDetailLoading extends ArmadaDetailState {}

class ArmadaDetailLoaded extends ArmadaDetailState {
  const ArmadaDetailLoaded(this.armada);

  final ArmadaEntity? armada;

  @override
  List<Object?> get props => [armada];
}

class ArmadaDetailLoadFailure extends ArmadaDetailState {
  final String? message;

  const ArmadaDetailLoadFailure({this.message});

  @override
  List<Object?> get props => [message];
}
