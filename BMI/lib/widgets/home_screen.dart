import 'package:flutter/material.dart';
import 'package:intro_widget_task/widgets/gender_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Column(
        children: [
          Row(
          //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              genderWidget('Male', const Icon(Icons.male)),
              genderWidget('Female', const Icon(Icons.female)),
            ],
          ),
          const SizedBox(height: 10),
          Slider_edit(),
          Row(children: [
            info_data("Age",),
            info_data("Weight",)
          ],)
          
        ],
      ),
    );
  }
}
