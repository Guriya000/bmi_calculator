import 'package:flutter_bloc/flutter_bloc.dart';

// BMI State
class BmiState {
  final bool isMale;
  final int height; // in cm
  final int weight;
  final int age;

  BmiState({
    required this.isMale,
    required this.height,
    required this.weight,
    required this.age,
  });

  // CopyWith for immutability
  BmiState copyWith({bool? isMale, int? height, int? weight, int? age}) {
    return BmiState(
      isMale: isMale ?? this.isMale,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}

// BMI Cubit
class BmiCubit extends Cubit<BmiState> {
  BmiCubit() : super(BmiState(isMale: true, height: 170, weight: 60, age: 20));

  /// Gender toggle
  void toggleGender(bool male) => emit(state.copyWith(isMale: male));

  /// Height update
  void changeHeight(int value) => emit(state.copyWith(height: value));

  /// Weight update
  void increaseWeight() => emit(state.copyWith(weight: state.weight + 1));
  void decreaseWeight() =>
      emit(state.copyWith(weight: state.weight > 1 ? state.weight - 1 : 1));

  /// Age update
  void increaseAge() => emit(state.copyWith(age: state.age + 1));
  void decreaseAge() =>
      emit(state.copyWith(age: state.age > 1 ? state.age - 1 : 1));

  /// ----------------------------
  /// BMI Calculation
  /// ----------------------------
  double get bmiResult {
    double heightInMeters = state.height / 100; // cm → m
    return state.weight / (heightInMeters * heightInMeters);
  }

  /// BMI Category
  String get bmiCategory {
    final bmi = bmiResult;
    if (bmi < 18.5)
      return "Underweight";
    else if (bmi < 25)
      return "Normal";
    else if (bmi < 30)
      return "Overweight";
    else
      return "Obese";
  }

  /// Health Advice based on BMI
  String get bmiAdvice {
    final bmi = bmiResult;
    if (bmi < 18.5) {
      return "You are underweight. Try to eat a balanced, nutritious diet.";
    } else if (bmi < 25) {
      return "Great! You are in the healthy BMI range.";
    } else if (bmi < 30) {
      return "You are overweight. Regular exercise and diet can help.";
    } else {
      return "Obesity detected. Consult a doctor for health advice.";
    }
  }
}
