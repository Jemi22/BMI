import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BMI(),
  ));
}

class BMI extends StatefulWidget {
  const BMI({Key? key}) : super(key: key);

  @override
  State<BMI> createState() => BMIState();
}

class BMIState extends State<BMI> {
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();

  double result = 0;
  String description = "";
  bool showResult = false;

  Color resultColor = Colors.green;

  void calculateBMI() {
    if (weightController.text.isEmpty ||
        heightController.text.isEmpty) {
      setState(() {
        description = "Please enter both weight and height.";
        showResult = true;
        resultColor = Colors.red;
      });
      return;
    }

    double weight = double.parse(weightController.text);
    double height = double.parse(heightController.text) / 100;

    double bmi = weight / (height * height);

    setState(() {
      result = bmi;
      showResult = true;

      if (bmi < 18.5) {
        description = "Underweight 😕\nEat nutritious food & exercise.";
        resultColor = Colors.orange;
      } else if (bmi <= 25) {
        description = "Normal 💚\nGreat job! Maintain it.";
        resultColor = Colors.green;
      } else {
        description = "Overweight ⚠️\nReduce junk & stay active.";
        resultColor = Colors.red;
      }
    });
  }

  void clearData() {
    setState(() {
      weightController.clear();
      heightController.clear();
      showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Text(
                "FIT-IZEN",
                style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              /// Weight Card
              buildInputCard(
                  controller: weightController,
                  label: "Enter Weight (kg)",
                  icon: Icons.fitness_center),

              /// Height Card
              buildInputCard(
                  controller: heightController,
                  label: "Enter Height (cm)",
                  icon: Icons.height),

              const SizedBox(height: 20),

              /// Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: calculateBMI,
                    child: const Text("Calculate"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: clearData,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey),
                    child: const Text("Clear"),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// Result Section
              if (showResult)
                Column(
                  children: [
                    CircleAvatar(
                      radius: 70,
                      backgroundColor: resultColor,
                      child: Text(
                        result.toStringAsFixed(2),
                        style: const TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(15),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: resultColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInputCard({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            icon: Icon(icon),
            border: InputBorder.none,
            labelText: label,
          ),
        ),
      ),
    );
  }
}
