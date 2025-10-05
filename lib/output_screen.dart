import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bmi_cubit.dart';

class BmiResultScreen extends StatelessWidget {
  const BmiResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BmiCubit, BmiState>(
      builder: (context, state) {
        final cubit = context.read<BmiCubit>();

        return Scaffold(
          backgroundColor: Color.fromARGB(255, 177, 219, 238),
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            title: Text(
              "Your BMI Result",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            centerTitle: true,
            backgroundColor: Colors.transparent,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                /// BMI Value
                Text(
                  cubit.bmiResult.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),

                const SizedBox(height: 10),

                /// BMI Category
                Text(
                  cubit.bmiCategory,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: cubit.bmiCategory == "Normal"
                        ? const Color.fromARGB(255, 67, 135, 12)
                        : (cubit.bmiCategory == "Overweight"
                              ? Colors.orange
                              : Colors.red),
                  ),
                ),

                const SizedBox(height: 30),

                /// Input Details Card
                Card(
                  elevation: 7,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        _buildDetailRow(
                          "Gender",
                          state.isMale ? "Male" : "Female",
                        ),
                        Divider(color: Colors.blue.shade200),
                        _buildDetailRow("Height", "${state.height} cm"),
                        Divider(color: Colors.blue.shade200),
                        _buildDetailRow("Weight", "${state.weight} kg"),
                        Divider(color: Colors.blue.shade200),
                        _buildDetailRow("Age", "${state.age} years"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// Health Advice
                Text(
                  cubit.bmiAdvice,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const Spacer(),

                /// Recalculate Button
                Padding(
                  padding: const EdgeInsets.only(
                    top: 8,
                    bottom: 8,
                    right: 15,
                    left: 15,
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 40,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary,
                            const Color.fromARGB(255, 156, 22, 67),
                            Colors.lightGreenAccent.shade200,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Re-Calculate BMI",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Helper function for details row
  Widget _buildDetailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 15, 53, 118),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 156, 22, 67),
          ),
        ),
      ],
    );
  }
}
