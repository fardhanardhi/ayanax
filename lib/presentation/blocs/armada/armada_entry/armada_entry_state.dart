part of 'armada_entry_cubit.dart';

abstract class ArmadaEntryState extends Equatable {
  const ArmadaEntryState();

  @override
  List<Object?> get props => [];
}

class ArmadaEntryInitial extends ArmadaEntryState {}

class ArmadaEntryLoading extends ArmadaEntryState {}

class ArmadaEntrySuccess extends ArmadaEntryState {}

class ArmadaEntryFailure extends ArmadaEntryState {
  final String? message;

  const ArmadaEntryFailure({this.message});

  @override
  List<Object?> get props => [message];
}
