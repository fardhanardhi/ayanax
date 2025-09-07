import 'package:equatable/equatable.dart';

/// Abstract class of failure
abstract class Failure extends Equatable {
  String get failureMessage;
}

class NoInternetFailure extends Failure {
  @override
  List<Object?> get props => [];

  @override
  String get failureMessage => throw UnimplementedError();
}

class RequestFailure extends Failure {
  /// code from server
  final int? code;

  /// message from server or local
  final String? message;

  /// data from server or local
  final String? data;

  RequestFailure({required this.code, required this.message, this.data});

  @override
  List<Object?> get props => [code, message, data];

  @override
  String get failureMessage => message!;
}

class CacheFailure extends Failure {
  @override
  List<Object?> get props => [];

  @override
  String get failureMessage => throw UnimplementedError();
}

class DatabaseFailure extends Failure {
  final String message;

  DatabaseFailure({required this.message});

  @override
  List<Object?> get props => [message];

  @override
  String get failureMessage => message;
}

class UnexpectedFailure extends Failure {
  final String message;

  UnexpectedFailure({required this.message});

  @override
  List<Object?> get props => [message];

  @override
  String get failureMessage => message;
}
