import 'package:flutter/foundation.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String cnic;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.cnic,
  });
  factory UserModel.fromMap(Map<String, dynamic>map,String id){
    return UserModel(
    id: id,
    name: map['name'] ?? '',
    email: map['email'] ?? '',
    mobile: map['mobile'] ?? '',
    cnic: map['cnic'] ?? '',
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'mobile': mobile,
      'cnic': cnic,
    };
}}