import 'package:ease_monie/bloc/otp/otp_bloc.dart';
import 'package:ease_monie/bloc/otp/otp_event.dart';
import 'package:ease_monie/bloc/otp/otp_state.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/components/vertical_gap.dart';
import 'package:ease_monie/screens/otp_verification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ChangePin extends HookWidget {
  const ChangePin({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneController = useTextEditingController();

    return Scaffold(
      body:
      BlocConsumer<OtpBloc, OtpState>(builder: (context, state) { return
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30), // 👈 equal left/right padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // 👈 align to left by default
            children: [
              verticalGap(context, 0.07),

              const CustomTopBar(title: 'Mobile Number'),
              verticalGap(context, 0.20),
              Center(
                child: Image.asset('assets/charging.png'),
              ),

              verticalGap(context, 0.01),

              Center(child:
              const Text(
                "Mobile Number",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),),

              verticalGap(context, 0.01),

              const Center(
                child: Text(
                  "We need to send an OTP to authenticate\n"
                      "your number to change your pin",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ),

              verticalGap(context, 0.08),

              const Text(
                "Mobile Number",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),

              verticalGap(context, 0.01),

              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "+234 -",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 1.5), // 👈 blue border
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2), // 👈 blue border when focused
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                ),
              ),

              verticalGap(context, 0.10),

              ReusableButton(text: 'Continue', onPressed: (){
                final phoneNumber = phoneController.text.trim();
                if (phoneNumber.isNotEmpty) {
                  context.read<OtpBloc>().add(SendOtpEvent(phoneNumber));
                }
              })

            ],
          ),
        );

      },
        listener: (context, state){
        if(state is OtpSent){
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return OtpVerification(verificationId: state.verificationId,);
          }));
        }
        else if (state is OtpError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }


      },



      )


    );
  }
}
