import 'package:equatable/equatable.dart';
abstract class  PhoneAuthState{}
class PhoneAuthInitial extends PhoneAuthState{}
class PhoneAuthLoading extends PhoneAuthState{}
class PhoneAuthCodeSent extends PhoneAuthState{
  final String verificationId;
  final int? resendToken;
  PhoneAuthCodeSent(this.verificationId, this.resendToken);
}
class PhoneAuthVerified extends PhoneAuthState{}
class PhoneAuthError extends PhoneAuthState{
  final String message;
  PhoneAuthError(this.message);
}

class PinChangeInitial extends PhoneAuthState{}
class PinChangeLoading extends PhoneAuthState{}
class PinChangeSuccess extends PhoneAuthState{}
class PinChangeFailed extends PhoneAuthState{
  final String message;
  PinChangeFailed(this.message);
}
