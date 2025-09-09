import 'package:dartz/dartz.dart';
import '../entity/user.dart';
import '../repository/user_repository.dart';
import '../../../../core/error/failure.dart';



class AddOrUpdateUser {
  final UserRepository repository;

  AddOrUpdateUser(this.repository);

  Future<Either<Failure, void>> call(User user) {
    return repository.add_or_update_User(user);
  }
}