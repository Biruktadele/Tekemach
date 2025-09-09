import 'dart:ffi';

import '../../domain/entity/user.dart';


class UserModel extends User {

  const UserModel({
    String? id,
    String? name,
    Double? totalbalanc,
    String? phonenumber,
  }) : super(id, name, totalbalanc, phonenumber);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'totalbalanc': totalbalanc,
      'phonenumber': phonenumber,
    };
  }
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      totalbalanc: map['totalbalanc'],
      phonenumber: map['phonenumber'],
    );
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      totalbalanc: user.totalbalanc,
      phonenumber: user.phonenumber,
    );
  }

}