import 'package:equatable/equatable.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeSubmitting extends HomeState {
  const HomeSubmitting();
}

final class HomeSuccess extends HomeState {
  const HomeSuccess(this.roomId);

  final String roomId;

  @override
  List<Object?> get props => [roomId];
}

final class HomeFailure extends HomeState {
  const HomeFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
