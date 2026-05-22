import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn/bloc_event/auth/auth_bloc.dart';
import 'package:learn/bloc_event/auth/auth_event.dart';
import 'package:learn/bloc_event/auth/auth_state.dart';
import '../bloc_event/auth/verify_otp/verify_otp_bloc.dart';
import '../bloc_event/auth/verify_otp/verify_otp_event.dart';
import '../bloc_event/auth/verify_otp/verify_otp_state.dart';

import '../helper/pref_key.dart';
import '../helper/shared_pref_service.dart';

import 'home.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  final List<TextEditingController> _controllers =
  List.generate(4, (index) => TextEditingController());

  final List<FocusNode> _focusNodes =
  List.generate(4, (index) => FocusNode());

  Timer? _timer;

  int _secondsRemaining = 30;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {

    _secondsRemaining = 30;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {

        if (_secondsRemaining > 0) {

          setState(() {
            _secondsRemaining--;
          });

        } else {

          timer.cancel();

        }
      },
    );
  }

  @override
  void dispose() {

    _timer?.cancel();

    for (var controller in _controllers) {
      controller.dispose();
    }

    for (var focus in _focusNodes) {
      focus.dispose();
    }

    super.dispose();
  }

  void _onChanged(String value, int index) {

    if (value.isNotEmpty) {

      if (index < 3) {
        FocusScope.of(context).requestFocus(
          _focusNodes[index + 1],
        );
      }

    } else {

      if (index > 0) {
        FocusScope.of(context).requestFocus(
          _focusNodes[index - 1],
        );
      }
    }
  }

  String getOtp() {
    return _controllers.map((e) => e.text).join();
  }

  void clearOtp() {

    for (var controller in _controllers) {
      controller.clear();
    }

    FocusScope.of(context).requestFocus(_focusNodes[0]);
  }

  @override
  Widget build(BuildContext context) {

    return MultiBlocListener(
      listeners: [

        /// VERIFY OTP LISTENER
        BlocListener<VerifyOtpBloc, VerifyOtpState>(
          listener: (context, state) async {

            if (state is VerifyOTPSuccessState) {

              final response = state.verifyOtpResponse;

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    response.message ?? "OTP Verified",
                  ),
                ),
              );

              SharedPrefService prefs =
              SharedPrefService();

              await prefs.setBool(
                PrefKey.isLogin,
                true,
              );

              await prefs.setString(
                PrefKey.mobile,
                response.user?.mobile ?? "",
              );

              await prefs.setString(
                PrefKey.token,
                response.token ?? "",
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => HomePage(),
                ),
              );
            }

            if (state is VerifyOTPErrorState) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                ),
              );
            }
          },
        ),

        /// RESEND OTP LISTENER
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {

            if (state is LoginSuccessState) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.sendOtpResponse.message ??
                        "OTP Sent Successfully",
                  ),
                ),
              );

              clearOtp();

              startTimer();
            }

            if (state is LoginErrorState) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                ),
              );
            }
          },
        ),
      ],

      child: Scaffold(

        backgroundColor: Colors.white,

        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                /// TOP CONTAINER
                Container(
                  height: 300,
                  width: double.infinity,

                  decoration: const BoxDecoration(
                    color: Colors.black,

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                  ),

                  child: const Center(
                    child: Text(
                      "OTP Verification",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// TEXT
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  child: Text(
                    "Enter 4 Digit OTP sent to ${widget.phoneNumber}",

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                /// OTP BOXES
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: List.generate(4, (index) {

                    return Container(

                      width: 60,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 6,
                      ),

                      child: TextField(

                        controller: _controllers[index],

                        focusNode: _focusNodes[index],

                        textAlign: TextAlign.center,

                        keyboardType:
                        TextInputType.number,

                        maxLength: 1,

                        inputFormatters: [
                          FilteringTextInputFormatter
                              .digitsOnly,
                        ],

                        decoration: InputDecoration(

                          counterText: "",

                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(12),
                          ),

                          focusedBorder:
                          OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(12),

                            borderSide:
                            const BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                        ),

                        onChanged: (value) {
                          _onChanged(value, index);
                        },
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 30),

                /// TIMER / RESEND
                _secondsRemaining > 0

                    ? Text(
                  "Resend OTP in 00:${_secondsRemaining.toString().padLeft(2, '0')}",

                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                )

                    : BlocBuilder<AuthBloc,
                    AuthState>(
                  builder: (context, resendState) {

                    return TextButton(

                      onPressed:
                      resendState is LoginLoadingState

                          ? null

                          : () {

                        context
                            .read<AuthBloc>()
                            .add(

                          LoginEvent(
                            mobile:
                            widget.phoneNumber,
                            role: "user",

                          ),
                        );
                      },

                      child:
                      resendState
                      is LoginLoadingState

                          ? const SizedBox(
                        height: 20,
                        width: 20,

                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )

                          : const Text(
                        "Resend OTP",

                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                /// VERIFY BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  child: BlocBuilder<VerifyOtpBloc,
                      VerifyOtpState>(

                    builder: (context, state) {

                      return SizedBox(

                        width: double.infinity,

                        child: ElevatedButton(

                          onPressed:
                          state
                          is VerifyOTPLoadingState

                              ? null

                              : () {

                            String otp = getOtp();

                            if (otp.length != 4) {

                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(

                                const SnackBar(
                                  content: Text(
                                    "Enter Complete OTP",
                                  ),
                                ),
                              );

                              return;
                            }

                            context
                                .read<VerifyOtpBloc>()
                                .add(

                              VerifyOtpEvent(
                                mobile:
                                widget.phoneNumber,

                                otp: otp,
                              ),
                            );
                          },

                          style:
                          ElevatedButton.styleFrom(

                            backgroundColor:
                            Colors.black,

                            padding:
                            const EdgeInsets.symmetric(
                              vertical: 15,
                            ),

                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                          ),

                          child:
                          state
                          is VerifyOTPLoadingState

                              ? const SizedBox(
                            height: 22,
                            width: 22,

                            child:
                            CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )

                              : const Text(
                            "Verify OTP",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}