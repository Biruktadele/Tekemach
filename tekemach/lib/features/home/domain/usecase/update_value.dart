import 'package:dartz/dartz.dart';
import '../entity/history.dart';
import '../repository/user_repository.dart';
import '../../../../core/error/failure.dart';



class UpdateValue {
  final UserRepository repository;

  UpdateValue(this.repository);

  Future<Either<Failure, void>> call(History amount) {
    return repository.updateValue(amount);
  }
}