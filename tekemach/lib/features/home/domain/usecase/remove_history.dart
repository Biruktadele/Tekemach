import 'package:dartz/dartz.dart';
import '../repository/user_repository.dart';
import '../../../../core/error/failure.dart';



class removeUser {
  final UserRepository repository;

  removeUser(this.repository);

  Future<Either<Failure, void>> call(int id) {
    return repository.removeHistory(id);
  }
}