// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:currency_rate_calculator/core/constants/app_colors.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_bloc.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_event.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_state.dart';
import 'package:currency_rate_calculator/features/presentation/screens/home_screen.dart';
import 'package:currency_rate_calculator/features/presentation/screens/login_screen.dart';
import 'package:currency_rate_calculator/features/presentation/widgets/button_widgets.dart';
import 'package:currency_rate_calculator/features/presentation/widgets/shake_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/snackbar_util.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/text_widget.dart';
import '../widgets/textfield_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool shakeEmail = false;
  bool shakePassword = false;

  final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');

  final passwordRegex = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  final uppercaseRegExp = RegExp(r'^(?=.*[A-Z])');
  final lowercaseRegExp = RegExp(r'^(?=.*[a-z])');
  final digitRegExp = RegExp(r'^(?=.*\d)');
  final specialCharRegExp = RegExp(r'^(?=.*[@$!%*?&#]).+$');

  final lengthRegExp = RegExp(r'^.{8,}$');

  String password = "";

  void triggerShake({bool emailError = false, bool passwordError = false}) {
    setState(() {
      shakeEmail = emailError;
      shakePassword = passwordError;
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.push(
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
                                CustomHeadText(text: "Register"),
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
                                      } else if (!passwordRegex.hasMatch(
                                        value,
                                      )) {
                                        triggerShake(passwordError: true);
                                        return 'Please enter valid password';
                                      }
                                      return null;
                                    },
                                    onChanged: (value) {
                                      setState(() {
                                        password = value;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(height: 5),
                                if (password != '')
                                  Container(
                                    child: Column(
                                      children: [
                                        if (!passwordRegex.hasMatch(password))
                                          validatePassword(
                                            "Atleast 8 characters",
                                            lengthRegExp.hasMatch(password),
                                          ),
                                        if (!passwordRegex.hasMatch(password))
                                          validatePassword(
                                            "Atleast one uppercase letter",
                                            uppercaseRegExp.hasMatch(password),
                                          ),
                                        if (!passwordRegex.hasMatch(password))
                                          validatePassword(
                                            "Atleast one lowercase letter",
                                            lowercaseRegExp.hasMatch(password),
                                          ),
                                        if (!passwordRegex.hasMatch(password))
                                          validatePassword(
                                            "Atleast one number",
                                            digitRegExp.hasMatch(password),
                                          ),
                                        if (!passwordRegex.hasMatch(password))
                                          validatePassword(
                                            "Atleast one special character",
                                            specialCharRegExp.hasMatch(
                                              password,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                SizedBox(height: 30),
                                SizedBox(
                                  width: size.width,
                                  child: CustomButton(
                                    text: "Register",
                                    onPressed: () {
                                      if (_formKey.currentState?.validate() ??
                                          false) {
                                        context.read<AuthBloc>().add(
                                          SignUpEvent(
                                            emailController.text.trim(),
                                            passwordController.text.trim(),
                                          ),
                                        );
                                      } else {
                                        SnackbarUtil.showSnackbbar(
                                          context,
                                          "Enter all details",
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
                          TextSpan(text: "Already have an account?  "),
                          TextSpan(
                            text: "Login",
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
                                    builder: (context) => LoginScreen(),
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

  Widget validatePassword(String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle_outline : Icons.info_outline_rounded,
          color: isValid ? AppColors.green : AppColors.red,
          size: 18,
        ),
        SizedBox(width: 5),
        Text(
          text,
          style: TextStyle(
            fontSize: 10,
            color: isValid ? AppColors.green : AppColors.red,
          ),
        ),
      ],
    );
  }
}
