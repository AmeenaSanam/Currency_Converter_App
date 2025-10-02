import 'dart:developer';

import 'package:currency_rate_calculator/features/presentation/bloc/auth_event.dart';
import 'package:currency_rate_calculator/features/presentation/screens/home_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/snackbar_util.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
import '../widgets/button_widgets.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/shake_widget.dart';
import '../widgets/text_widget.dart';
import '../widgets/textfield_widgets.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool shakeEmail = false;
  bool shakePassword = false;

  void triggerShake({bool emailError = false, bool passwordError = false}) {
    setState(() {
      shakeEmail = emailError;
      shakePassword = passwordError;
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          } else if (state is AuthError) {
            triggerShake(emailError: true, passwordError: true);
            log(state.message);
            SnackbarUtil.showSnackbbar(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return Center(child: CircularProgressIndicator());
          }
          return Stack(
            clipBehavior: Clip.none,
            children: [
              ClipPath(
                clipper: CustomCurveClipper(),
                child: Container(
                  height: size.height * 0.5,
                  width: double.infinity,
                  color: AppColors.primaryColor,
                ),
              ),

              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                        top: size.height * 0.3,
                        right: 20,
                        left: 20,
                        bottom: 10,
                      ),
                      child: Card(
                        color: AppColors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 15.0,
                            right: 15.0,
                            top: 30,
                            bottom: 40,
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomHeadText(text: "Login"),
                                SizedBox(height: 40),
                                ShakeWidget(
                                  shake: shakeEmail,
                                  child: CustomTextFormField(
                                    controller: emailController,
                                    labelText: "Email",
                                    hintText: "Enter your email ID",
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        triggerShake(emailError: true);
                                        return "Please enter email ID";
                                      } else if (!emailRegex.hasMatch(value)) {
                                        triggerShake(emailError: true);
                                        return "Please enter valid email ID";
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                SizedBox(height: 10),
                                ShakeWidget(
                                  shake: shakePassword,
                                  child: CustomPasswordField(
                                    controller: passwordController,
                                    labelText: "Password",
                                    hintText: "Enter password",
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        triggerShake(passwordError: true);
                                        return "Please enter password";
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                SizedBox(height: 30),
                                SizedBox(
                                  width: size.width,
                                  child: CustomButton(
                                    text: "Login",
                                    onPressed: () {
                                      if (_formKey.currentState?.validate() ??
                                          false) {
                                        context.read<AuthBloc>().add(
                                          SignInEvent(
                                            emailController.text.trim(),
                                            passwordController.text.trim(),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Enter email ID and password",
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          height: 1.5,
                          fontSize: 12,
                          color: AppColors.darkGrey,
                        ),
                        children: [
                          TextSpan(text: "Don't have an account?  "),
                          TextSpan(
                            text: "Register",
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
