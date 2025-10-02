import 'package:currency_rate_calculator/core/constants/app_colors.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/auth_bloc.dart';
import 'package:currency_rate_calculator/features/presentation/bloc/currency_bloc.dart';
import 'package:currency_rate_calculator/features/presentation/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'injector/injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  try {
    await dotenv.load(fileName: ".env");
  } on Exception catch (e) {
    debugPrint('Error loading .env file: $e');
  }
  configurDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => getIt<AuthBloc>()),
        BlocProvider<CurrencyBloc>(create: (_) => getIt<CurrencyBloc>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Currency Rate Calculator',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.white),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
