import 'package:equatable/equatable.dart';

abstract class OtpEvent extends Equatable {
  const OtpEvent();
  @override
  List<Object?> get props => [];
}

class SendOtpEvent extends OtpEvent{
  final String phoneNumber;
  const SendOtpEvent(this.phoneNumber);
  @override
  List<Object?> get props => [phoneNumber];
}
class VerifyOtpEvent extends OtpEvent {
  final String verificationId;
  final String smsCode;

  const VerifyOtpEvent(this.verificationId, this.smsCode);

  @override
  List<Object?> get props => [verificationId, smsCode];
}

class ResendOtpEvent extends OtpEvent {
  final String phoneNumber;
  final int? resendToken;
  ResendOtpEvent(this.phoneNumber, {this.resendToken});
}
