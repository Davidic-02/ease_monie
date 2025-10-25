import 'package:json_annotation/json_annotation.dart';
part 'bank_model.g.dart';

@JsonSerializable()
class BankResponse{
  final String status;
  final String message;
  final List<Bank> data;
  BankResponse({
    required this.status,
    required this.message,
    required this.data,
  });
  factory BankResponse.fromJson(Map<String, dynamic> json) => _$BankResponseFromJson(json);
  Map<String, dynamic> toJson() => _$BankResponseToJson(this);
}


@JsonSerializable()
class Bank {
  final int id;
  final String code;
  final String name;

  Bank({
    required this.id,
    required this.code,
    required this.name,
  });
factory Bank.fromJson(Map<String,dynamic> json) => _$BankFromJson(json);
Map<String, dynamic> toJson() => _$BankToJson(this);}