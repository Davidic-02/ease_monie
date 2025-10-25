// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolve_account_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResolveAccountResponse _$ResolveAccountResponseFromJson(
        Map<String, dynamic> json) =>
    ResolveAccountResponse(
      status: json['status'] as String,
      message: json['message'] as String,
      data: AccountData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResolveAccountResponseToJson(
        ResolveAccountResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AccountData _$AccountDataFromJson(Map<String, dynamic> json) => AccountData(
      accountNumber: json['account_number'] as String,
      accountName: json['account_name'] as String,
    );

Map<String, dynamic> _$AccountDataToJson(AccountData instance) =>
    <String, dynamic>{
      'account_number': instance.accountNumber,
      'account_name': instance.accountName,
    };
