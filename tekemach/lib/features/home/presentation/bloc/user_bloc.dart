import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tekemach/features/home/domain/repository/user_repository.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entity/user.dart';
import '../../domain/entity/history.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserRepository repository;

  UserBloc(this.repository) : super(UserInitial()) {
    on<LoadUsers>(_onLoadUsers);
    on<AddOrUpdateUser>(_onAddOrUpdateUser);
    on<RemoveUser>(_onRemoveUser);
    on<LoadHistory>(_onLoadHistory);
    on<AddMoney>(_onAddMoney);
    on<RemoveHistory>(_onRemoveHistory);
    on<UpdateValue>(_onUpdateValue);
    // on<Getuser>(_onGetuser);
  }

  Future<void> _onLoadUsers(LoadUsers event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.getAllUser();
      result.fold(
        (failure) => emit(UserError(failure)),
        (users) => emit(UserLoaded(users)),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }
  Future<void> _onAddOrUpdateUser(AddOrUpdateUser event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.add_or_update_User(event.user);
      result.fold(
        (failure) => emit(UserError(failure)),
        (_) => emit(const UserActionSuccess("User added/updated successfully")),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }

  Future<void> _onRemoveUser(RemoveUser event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.removeUser(event.id);
      result.fold(
        (failure) => emit(UserError(failure)),
        (_) => emit(const UserActionSuccess("User removed successfully")),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }

  //// HISTORY EVENTS ////
  ///
  Future<void> _onLoadHistory(LoadHistory event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.getHistoryUserTransaction();
      result.fold(
        (failure) => emit(UserError(failure)),
        (history) => emit(HistoryLoaded(history)),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }

  Future<void> _onAddMoney(AddMoney event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.addMonye(event.history);
      result.fold(
        (failure) => emit(UserError(failure)),
        (_) => emit(const UserActionSuccess("Money added successfully")),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }
  Future<void> _onRemoveHistory(RemoveHistory event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.removeHistory(event.id);
      result.fold(
        (failure) => emit(UserError(failure)),
        (_) => emit(const UserActionSuccess("History removed successfully")),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }

  Future<void> _onUpdateValue(UpdateValue event, Emitter<UserState> emit) async {
    emit(const UserLoading());
    try {
      final result = await repository.updateValue(event.history);
      result.fold(
        (failure) => emit(UserError(failure)),
        (_) => emit(const UserActionSuccess("Value updated successfully")),
      );
    } catch (e) {
      emit(UserError(Failure(e.toString())));
    }
  }
}
