import 'package:tekemach/features/home/data/model/history_model.dart';
import 'package:tekemach/features/home/data/model/user_model.dart';

import '../.././../../core/dbmanager/database_helper.dart';
import '../../domain/entity/history.dart';
import '../../domain/entity/user.dart';

class LocalDataSource {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

 
  Future<List<History>> getAllHistory() async {
    final List<Map<String, dynamic>> history = await _databaseHelper.getall(
      'history',
    );
    return history.map((e) => HistoryModel.fromMap(e)).toList();
  }
  Future<List<User>> getAllUser() async {
    final List<Map<String, dynamic>> user =
        await _databaseHelper.getall('user');
    return user.map((e) => UserModel.fromMap(e)).toList();
  }
  Future<void> deleteHistory(int id) async {
    await _databaseHelper.delete(id.toString(), 'history');
  }
  Future<void> deleteUser(int id) async {
    await _databaseHelper.delete(id.toString(), 'user');
  }
  Future<void> addMoney(History history) async {
    await _databaseHelper.insert(HistoryModel.fromEntity(history).toMap(), 'history');
  }
   Future<void> addUser(User user) async {
    await _databaseHelper.insert(UserModel.fromEntity(user).toMap(), 'user');
  }
 Future<void> updateUser(User user) async {
    await _databaseHelper.update(UserModel.fromEntity(user).toMap(), 'user');
  }

  Future<void> updateHistory(History history) async {
    await _databaseHelper.update(HistoryModel.fromEntity(history).toMap(), 'history');
  }
}
