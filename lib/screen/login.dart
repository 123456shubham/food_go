import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn/bloc_event/auth/auth_bloc.dart';
import 'package:learn/bloc_event/auth/auth_event.dart';
import 'package:learn/bloc_event/auth/auth_state.dart';
import 'package:learn/screen/otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController _mobileNumber = TextEditingController();

  bool _isValidNumber = false;
  bool _isAgree = false;

  @override
  void initState() {
    super.initState();

    _mobileNumber.addListener(() {
      if (_mobileNumber.text.length == 10) {
        setState(() {
          _isValidNumber = true;
        });
      } else {
        setState(() {
          _isValidNumber = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _mobileNumber.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: BlocConsumer<AuthBloc, AuthState>(

        listener: (context, state) {

          if (state is LoginSuccessState) {

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.sendOtpResponse.otp.toString())),
            );


            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OtpScreen(
                  phoneNumber: _mobileNumber.text,
                ),
              ),
            );
          }

          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },

        builder: (context, state) {

          if (state is LoginLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [

              /// Top Banner
              Container(
                height: 350,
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
                    "Welcome back 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Enter 10 Digit Mobile Number",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              /// Mobile Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _mobileNumber,
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.phone),
                    suffixIcon: Icon(
                      Icons.check_circle,
                      color: _isValidNumber
                          ? Colors.green
                          : Colors.grey,
                    ),
                    labelText: "Enter Mobile Number",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// Terms Checkbox
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: CheckboxListTile(
                  value: _isAgree,
                  activeColor: Colors.black,
                  checkColor: Colors.white,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(
                    "I agree to the Terms and Conditions",
                    style: TextStyle(fontSize: 14),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _isAgree = value!;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// Send OTP Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(

                    onPressed: (_isValidNumber && _isAgree)
                        ? () {

                      context.read<AuthBloc>().add(
                        LoginEvent(mobile: _mobileNumber.text.toString(),role: "user"),
                      );

                    }
                        : null,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: (_isValidNumber && _isAgree)
                          ? Colors.black
                          : Colors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    child: const Text(
                      "Send OTP",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}