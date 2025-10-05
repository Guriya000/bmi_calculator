import 'package:bmi_cal/output_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bmi_cubit.dart';

class BmiInputScreen extends StatelessWidget {
  const BmiInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BmiCubit(),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.fromARGB(255, 27, 164, 228), Color(0xFFE1F5FE)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: BlocBuilder<BmiCubit, BmiState>(
              builder: (context, state) {
                final cubit = context.read<BmiCubit>();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      "BMI Calculator",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Gender Selection
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        genderCard(
                          context,
                          icon: Icons.male,
                          text: "Male",
                          selected: state.isMale,
                          onTap: () => cubit.toggleGender(true),
                        ),
                        genderCard(
                          context,
                          icon: Icons.female,
                          text: "Female",
                          selected: !state.isMale,
                          onTap: () => cubit.toggleGender(false),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // 🌈 Aesthetic Height Selector
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFfdfbfb), Color(0xFFebedee)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueGrey.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(2, 4),
                          ),
                        ],
                        border: Border.all(
                          color: Colors.blueAccent.withOpacity(0.15),
                          width: 0.8,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Title
                          const Text(
                            "Height",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F3576),
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Slider Value Display
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF42A5F5), Color(0xFF7E57C2)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(0.3),
                                  blurRadius: 6,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              "${state.height} cm",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Stylish Slider
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color.fromARGB(
                                255,
                                108,
                                173,
                                227,
                              ),
                              inactiveTrackColor: Colors.grey.shade300,
                              trackHeight: 5,
                              thumbColor: const Color.fromARGB(
                                255,
                                171,
                                20,
                                115,
                              ),
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 10,
                              ),
                              overlayColor: const Color.fromARGB(
                                255,
                                171,
                                24,
                                98,
                              ).withOpacity(0.2),
                              overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 20,
                              ),
                              valueIndicatorTextStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            child: Slider(
                              value: state.height.toDouble(),
                              min: 100,
                              max: 220,
                              divisions: 120,
                              label: "${state.height} cm",
                              onChanged: (value) {
                                cubit.changeHeight(value.toInt());
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Weight and Age
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        numberCard(
                          title: "Weight",
                          value: state.weight,
                          onAdd: cubit.increaseWeight,
                          onRemove: cubit.decreaseWeight,
                          unit: "kg",
                        ),
                        numberCard(
                          title: "Age",
                          value: state.age,
                          onAdd: cubit.increaseAge,
                          onRemove: cubit.decreaseAge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Button
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        bottom: 8,
                        right: 25,
                        left: 25,
                      ),
                      child: InkWell(
                        onTap: () {
                          final cubit = context.read<BmiCubit>();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BlocProvider.value(
                                value: cubit,
                                child: const BmiResultScreen(),
                              ),
                            ),
                          );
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
                              "Calculate Your BMI",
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // Gender Card Widget (Stylish Gradient Version)
  Widget genderCard(
    BuildContext context, {
    required IconData icon,
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  colors: [
                    Color(0xFFFF80AB), // light pink
                    Color(0xFFF50057), // dark pink
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [Colors.white, Color(0xFFF5F5F5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(18),
          border: selected
              ? Border.all(
                  color: const Color.fromARGB(255, 156, 22, 67),
                  width: 2,
                )
              : Border.all(color: Colors.grey.shade300, width: 1),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? Colors.pinkAccent.withOpacity(0.6)
                  : Colors.black12,
              blurRadius: selected ? 15 : 6,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 60,
                color: selected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: selected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget numberCard({
    required String title,
    required int value,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
    String? unit,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 140,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFfdfbfb), Color(0xFFebedee)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.blueGrey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(2, 2),
          ),
        ],
        border: Border.all(
          color: Colors.blueAccent.withOpacity(0.2),
          width: 0.8,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F3576),
            ),
          ),
          const SizedBox(height: 6),

          // Value capsule
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF42A5F5), Color(0xFF7E57C2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "$value ${unit ?? ""}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Buttons row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _circleButton(
                icon: Icons.remove,
                gradientColors: const [Color(0xFFFF5252), Color(0xFFD50000)],
                onTap: onRemove,
              ),
              const SizedBox(width: 16),
              _circleButton(
                icon: Icons.add,
                gradientColors: const [Color(0xFF69F0AE), Color(0xFF00C853)],
                onTap: onAdd,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper widget for circular gradient buttons
  Widget _circleButton({
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
