import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 👈 brings in User class

abstract class OtpState extends Equatable {
  const OtpState();

  @override
  List<Object?> get props => [];
}
class OtpInitial extends OtpState {}
class OtpSending extends OtpState {}

class OtpSent extends OtpState {
  final String verificationId;
  final int? resendToken; // 👈 new field

  OtpSent(this.verificationId, {this.resendToken});

  @override
  List<Object?> get props => [verificationId, resendToken];
}

class OtpError extends OtpState {
  final String message;
  const OtpError(this.message);

  @override
  List<Object?> get props => [message];
}
class OtpVerifying extends OtpState {}

class OtpVerified extends OtpState {
  final User user; // from FirebaseAuth
  OtpVerified(this.user);

  @override
  List<Object?> get props => [user];
}
class OtpNotVerified extends OtpState {
  final String reason;
  const OtpNotVerified(this.reason);

  @override
  List<Object?> get props => [reason];
}

