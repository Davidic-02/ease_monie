import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

import 'otp_event.dart';
import 'otp_state.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  OtpBloc() : super(OtpInitial()) {
    on<SendOtpEvent>(_onSendOtp);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<ResendOtpEvent>(_onResendOtp);
  }

  Future<void> _onResendOtp(ResendOtpEvent event, Emitter<OtpState> emit) async {
    emit(OtpSending());

    try {
      final Completer<void> completer = Completer<void>();

      await _auth.verifyPhoneNumber(
        phoneNumber: event.phoneNumber,
        forceResendingToken: event.resendToken,
        verificationCompleted: (PhoneAuthCredential credential) {
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          if (!emit.isDone && !completer.isCompleted) {
            emit(OtpError(e.message ?? "OTP resend failed"));
            completer.complete();
          }
        },
        codeSent: (String verificationId, int? newResendToken) {
          if (!emit.isDone && !completer.isCompleted) {
            emit(OtpSent(verificationId, resendToken: newResendToken));
            completer.complete();
          }
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
      );

      // Wait for one of the callbacks to complete
      await completer.future;

    } catch (e) {
      if (!emit.isDone) {
        emit(OtpError(e.toString()));
      }
    }
  }

  Future<void> _onSendOtp(SendOtpEvent event, Emitter<OtpState> emit) async {
    emit(OtpSending());

    try {
      final Completer<void> completer = Completer<void>();

      await _auth.verifyPhoneNumber(
        phoneNumber: event.phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {
          // Auto verification completed
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          if (!emit.isDone && !completer.isCompleted) {
            emit(OtpError(e.message ?? "OTP sending failed"));
            completer.complete();
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          if (!emit.isDone && !completer.isCompleted) {
            emit(OtpSent(verificationId, resendToken: resendToken));
            completer.complete();
          }
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          if (!completer.isCompleted) {
            completer.complete();
          }
        },
      );

      // Wait for one of the callbacks to complete
      await completer.future;

    } catch (e) {
      if (!emit.isDone) {
        emit(OtpError(e.toString()));
      }
    }
  }

  Future<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<OtpState> emit) async {
    emit(OtpVerifying());

    try {
      final credential = PhoneAuthProvider.credential(
          verificationId: event.verificationId,
          smsCode: event.smsCode
      );

      final userCredential = await _auth.signInWithCredential(credential);

      if (!emit.isDone) {
        emit(OtpVerified(userCredential.user!));
      }
    } catch (e) {
      if (!emit.isDone) {
        emit(OtpNotVerified(e.toString()));
      }
    }
  }
}