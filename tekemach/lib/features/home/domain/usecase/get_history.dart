import 'package:dartz/dartz.dart';
import '../repository/user_repository.dart';
import '../../../../core/error/failure.dart';



class GetHistoryTransaction {
  final UserRepository userRepository;

  GetHistoryTransaction(this.userRepository);

  Future<Either<Failure, void>> call() {
    return userRepository.getHistoryUserTransaction();
  }
}