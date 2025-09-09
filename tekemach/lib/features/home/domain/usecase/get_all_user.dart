import 'package:dartz/dartz.dart';
import '../repository/user_repository.dart';
import '../../../../core/error/failure.dart';



class GetAllUser {
  final UserRepository repository;

  GetAllUser(this.repository);

  Future<Either<Failure, void>> call(int id) {
    return repository.removeUser(id);
  }
}