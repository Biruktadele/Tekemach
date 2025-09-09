import 'package:equatable/equatable.dart';

class History extends Equatable {
  final int? id;
  final String? date;
  final double? amount;
  final bool? isupdated;

  const History(this.id, this.date, this.amount , this.isupdated);

  @override
  List<Object?> get props => [id, date, amount , isupdated];
}
