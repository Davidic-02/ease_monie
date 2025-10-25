import 'package:json_annotation/json_annotation.dart';

part 'resolve_account_request.g.dart';

@JsonSerializable()
class ResolveAccountRequest {
  @JsonKey(name: "account_number")
  final String accountNumber;

  @JsonKey(name: "account_bank")
  final String accountBank;

  ResolveAccountRequest({
    required this.accountNumber,
    required this.accountBank,
  });

  factory ResolveAccountRequest.fromJson(Map<String, dynamic> json) =>
      _$ResolveAccountRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ResolveAccountRequestToJson(this);
}
