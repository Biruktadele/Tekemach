part of 'user_bloc.dart';

sealed class UserState extends Equatable {
  const UserState();
  
  @override
  List<Object> get props => [];
}


/////// USER STATES ///////
///
final class UserInitial extends UserState {
  const UserInitial();
}
final class UserLoading extends UserState {
  const UserLoading();
}
final class UserLoaded extends UserState {
  final List<User> users;
  const UserLoaded(this.users);
  
  @override
  List<Object> get props => [users];
}

final class UserError extends UserState {
  final Failure failure;
  const UserError(this.failure);
  
  @override
  List<Object> get props => [failure];
}
 final class UserActionSuccess extends UserState {
  final String message;
  const UserActionSuccess(this.message);
  
  @override
  List<Object> get props => [message];
}
/////// HISTORY STATES ///////
///

final class HistoryLoading extends UserState {
  const HistoryLoading();
}
final class HistoryLoaded extends UserState {
  final List<History> history;
  const HistoryLoaded(this.history);
  
  @override
  List<Object> get props => [history];
}
final class HistoryError extends UserState {
  final Failure failure;
  const HistoryError(this.failure);
  
  @override
  List<Object> get props => [failure];
}
 final class HistoryActionSuccess extends UserState {
  final String message;
  const HistoryActionSuccess(this.message);
  
  @override
  List<Object> get props => [message];
}
final class HistorySuccess extends UserState {
  final List<History> history;
  const HistorySuccess(this.history);
  
  @override
  List<Object> get props => [history];
}