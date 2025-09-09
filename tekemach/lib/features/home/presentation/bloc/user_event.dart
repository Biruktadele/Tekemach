part of 'user_bloc.dart';

sealed class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object> get props => [];
}

/////// USER EVENTS ///////
///

final class LoadUsers extends UserEvent {
  const LoadUsers();

  @override
  List<Object> get props => [];
}

final class AddOrUpdateUser extends UserEvent {
  final User user;
  const AddOrUpdateUser(this.user);

  @override
  List<Object> get props => [user];
}

final class RemoveUser extends UserEvent {
  final int id;
  const RemoveUser(this.id);

  @override
  List<Object> get props => [id];
}
/////// HISTORY EVENTS ///////
///
final class LoadHistory extends UserEvent {
  const LoadHistory();

  @override
  List<Object> get props => [];
}
final class AddMoney extends UserEvent {
  final History history;
  const AddMoney(this.history);

  @override
  List<Object> get props => [history];
}
final class RemoveHistory extends UserEvent {
  final int id;
  const RemoveHistory(this.id);

  @override
  List<Object> get props => [id];
}
final class UpdateValue extends UserEvent {
  final History history;
  const UpdateValue(this.history);

  @override
  List<Object> get props => [history];
}
