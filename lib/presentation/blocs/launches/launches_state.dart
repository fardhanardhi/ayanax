part of 'launches_cubit.dart';

abstract class LaunchesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LaunchesInitial extends LaunchesState {}

class LaunchesLoading extends LaunchesState {}

class LaunchesLoaded extends LaunchesState {
  LaunchesLoaded(this.launches);

  final List<LaunchEntity> launches;

  @override
  List<Object?> get props => [launches];
}

class LaunchesLoadFailure extends LaunchesState {
  final String? message;

  LaunchesLoadFailure({this.message});

  @override
  List<Object?> get props => [message];
}
