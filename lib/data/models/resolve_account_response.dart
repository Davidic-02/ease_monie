import 'package:json_annotation/json_annotation.dart';

part 'resolve_account_response.g.dart';

@JsonSerializable()
class ResolveAccountResponse {
  final String status;
  final String message;
  final AccountData data;

  ResolveAccountResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResolveAccountResponse.fromJson(Map<String, dynamic> json) =>
      _$ResolveAccountResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ResolveAccountResponseToJson(this);
}

@JsonSerializable()
class AccountData {
  @JsonKey(name: "account_number")
  final String accountNumber;

  @JsonKey(name: "account_name")
  final String accountName;

  AccountData({
    required this.accountNumber,
    required this.accountName,
  });

  factory AccountData.fromJson(Map<String, dynamic> json) =>
      _$AccountDataFromJson(json);
  Map<String, dynamic> toJson() => _$AccountDataToJson(this);
}
