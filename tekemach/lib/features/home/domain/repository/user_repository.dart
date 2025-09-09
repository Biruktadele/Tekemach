import 'package:dartz/dartz.dart';
import 'package:tekemach/features/home/domain/entity/history.dart';
import '../entity/user.dart';
import '../../../../core/error/failure.dart';

abstract class UserRepository {
  Future<Either<Failure, List<History>>> getHistoryUserTransaction(); //
  Future<Either<Failure, void>> addMonye(History amount); //
  Future<Either<Failure, void>> add_or_update_User(User user);
  Future<Either<Failure, void>> removeUser(int id);
  Future<Either<Failure, void>> updateValue(History amount);
  Future<Either<Failure, void>> removeHistory(int id);//
  Future<Either<Failure, List<User>>> getAllUser();
}
    