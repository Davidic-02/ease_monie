// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolve_account_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResolveAccountRequest _$ResolveAccountRequestFromJson(
        Map<String, dynamic> json) =>
    ResolveAccountRequest(
      accountNumber: json['account_number'] as String,
      accountBank: json['account_bank'] as String,
    );

Map<String, dynamic> _$ResolveAccountRequestToJson(
        ResolveAccountRequest instance) =>
    <String, dynamic>{
      'account_number': instance.accountNumber,
      'account_bank': instance.accountBank,
    };
