import '../../domain/entity/history.dart';

class HistoryModel extends History {

  const HistoryModel({
    int? id,
    String? date,
    double? amount,
    bool ? isupdated,
  }) : super(id, date, amount, isupdated);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'amount': amount,
      'isupdated': isupdated,
    };
  }
  factory HistoryModel.fromMap(Map<String, dynamic> map) {
    return HistoryModel(
      id: map['id'] ?? 0,
      date: map['date'] ?? 'none',
      amount: map['amount'] ?? 0.0,
      isupdated: map['isupdated'] ?? false,
    );
  }

  factory HistoryModel.fromEntity(History history) {
    return HistoryModel(
      id: history.id,
      date: history.date,
      amount: history.amount,
      isupdated: history.isupdated,
    );
  }

}

