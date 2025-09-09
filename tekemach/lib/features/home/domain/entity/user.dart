import 'dart:ffi';

import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String? id;
  final String? name;
  final Double? totalbalanc;
  final String? phonenumber;

  const User(this.id, this.name, this.totalbalanc, this.phonenumber);

  @override
  List<Object?> get props => [
        id,
        name,
        totalbalanc,
        phonenumber,
      ];
}
