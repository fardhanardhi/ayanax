part of 'delete_armada_cubit.dart';

abstract class DeleteArmadaState extends Equatable {
  const DeleteArmadaState();

  @override
  List<Object?> get props => [];
}

class DeleteArmadaInitial extends DeleteArmadaState {}

class DeleteArmadaLoading extends DeleteArmadaState {}

class DeleteArmadaSuccess extends DeleteArmadaState {}

class DeleteArmadaFailure extends DeleteArmadaState {
  final String? message;

  const DeleteArmadaFailure({this.message});

  @override
  List<Object?> get props => [message];
}
