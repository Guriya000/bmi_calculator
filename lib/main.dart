import 'package:bmi_cal/bmi_cubit.dart';
import 'package:bmi_cal/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BmiCubit(),
      child: MaterialApp(
        title: 'BMI Calculator',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            primary: Color.fromARGB(255, 15, 53, 118),
            secondary: const Color.fromARGB(255, 156, 22, 67),
          ),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
