import 'package:dartz/dartz.dart';
import 'package:tekemach/core/error/failure.dart';
import 'package:tekemach/features/home/data/DataSource/local_data_source.dart';
import 'package:tekemach/features/home/domain/entity/history.dart';
import 'package:tekemach/features/home/domain/entity/user.dart';
import 'package:tekemach/features/home/domain/repository/user_repository.dart';


class UserRepositoryImpl implements UserRepository {
  final LocalDataSource localDataSource;

  UserRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, void>> addMonye(History amount) async {
    try {
      await localDataSource.addMoney(amount);
      return const Right(null);
    } catch (e) {
      return const Left(Failure("Failed to add money"));
    }
  }
  @override
  Future<Either<Failure, void>> removeHistory(int id) async {
    try {
      await localDataSource.deleteHistory(id);
      return const Right(null);
    } catch (e) {
      return const Left(Failure("Failed to remove history"));
    }
  }
  @override
  Future<Either<Failure, void>> removeUser(int id) async {
    try {
      await localDataSource.deleteUser(id);
      return const Right(null);
    } catch (e) {
      return const Left(Failure("Failed to remove user"));
    }
  }
 @override
  Future<Either<Failure, void>> updateValue(History amount) async {
    try {
      await localDataSource.updateHistory(amount);
      return const Right(null);
    } catch (e) {
      return const Left(Failure("Failed to update value"));
    }
  }
  @override
  Future<Either<Failure, List<History>>> getHistoryUserTransaction() async {
    try {
      final history = await localDataSource.getAllHistory();
      return Right(history);
    } catch (e) {
      return const Left(Failure("Failed to get history"));
    }
  }
  @override
  Future<Either<Failure, List<User>>> getAllUser() async {
    try {
      final user = await localDataSource.getAllUser();
      return Right(user);
    } catch (e) {
      return const Left(Failure("Failed to get user"));
    }
  }
  @override
  Future<Either<Failure, void>> add_or_update_User(User user) async {
    try {
      if (user.id != null) {
        await localDataSource.updateUser(user);
        return const Right(null);
      }
      await localDataSource.addUser(user);
      return const Right(null);
    } catch (e) {
      return const Left(Failure("Failed to add user"));
    }
  }


}
