import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/bloc/otp/otp_bloc.dart';
import 'package:ease_monie/bloc/otp/otp_event.dart';
import 'package:ease_monie/bloc/otp/otp_state.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/vertical_gap.dart';

class OtpVerification extends HookWidget {
  final String verificationId;
  const OtpVerification({super.key, required this.verificationId});

  @override
  Widget build(BuildContext context) {
    final otpController = useTextEditingController();

    return Scaffold(
      body: BlocConsumer<OtpBloc, OtpState>(
        listener: (context, state) {
          if (state is OtpVerified) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Phone verified successfully")),
            );
            Navigator.pop(context); // or navigate to ChangePinForm
          } else if (state is OtpError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalGap(context, 0.07),
                const CustomTopBar(title: 'OTP Verification'),
                verticalGap(context, 0.20),
                Center(
                  child: Image.asset('assets/charging.png'),
                ),
                verticalGap(context, 0.05),
                Text('OTP', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter 6-digit OTP",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                verticalGap(context, 0.10),
                ReusableButton(
                  text: state is OtpVerifying ? "Verifying..." : "Verify OTP",
                  onPressed: () {
                    final otp = otpController.text.trim();
                    if (otp.isNotEmpty) {
                      context
                          .read<OtpBloc>()
                          .add(VerifyOtpEvent(verificationId, otp));
                    }
                  },
                ),

                SizedBox(height: 20,),
                TextButton(
                  onPressed: () {
                    context.read<OtpBloc>().add(
                      ResendOtpEvent(
                        verificationId, // Use verification ID instead
                        resendToken: state is OtpSent ? state.resendToken : null,
                      ),
                    );
                  },
                  child: const Text("Resend OTP"),
                ),


              ],
            ),
          );
        },
      ),
    );
  }
}
