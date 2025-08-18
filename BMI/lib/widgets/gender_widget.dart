import 'package:flutter/material.dart';

Widget genderWidget(String gender, Icon icon) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SizedBox(
        height: 200,
        //  width: MediaQuery.of(context).size.width * 0.5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon.icon, color: Colors.white),
            Text(
              gender,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
    ),
  );
}

double value = 50;

Widget Slider_edit() {
  return Container(
    margin: const EdgeInsets.all(8),
    height: 200,
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.blue,
    ),

    child: Column(
      children: [
        Text("Height", style: TextStyle(fontSize: 30)),
        Text(
          value.round().toString(),
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        Slider_Edit(),
      ],
    ),
  );
}

class Slider_Edit extends StatefulWidget {
  const Slider_Edit({super.key});

  @override
  State<Slider_Edit> createState() => _Slider_EditState();
}

class _Slider_EditState extends State<Slider_Edit> {
  @override
  Widget build(BuildContext context) {
    return Slider(
      value: value,
      min: 0,
      max: 100,
      // divisions: 10,
      label: value.round().toString(),
      onChanged: (double newValue) {
        setState(() {
          value = newValue;
        });
        // Handle slider value change
      },
    );
  }
}

Widget info_data(String text) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.all(8),
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.blue,
      ),

      child: Column(
        children: [
          Text(text, style: TextStyle(fontSize: 30)),
          Text("18", style: const TextStyle(color: Colors.white, fontSize: 18)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text("+"),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.redAccent),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text("-"),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.redAccent),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class IconButtonWidget extends StatefulWidget {
  const IconButtonWidget({super.key});

  @override
  State<IconButtonWidget> createState() => _IconButtonWidgetState();
}

class _IconButtonWidgetState extends State<IconButtonWidget> {
  @override
  Widget build(BuildContext context) {
    var value_int = 0;
    return IconButton(
      icon: Icon(Icons.add),
      onPressed: () {
        setState(() {
          value_int++;
        });
      },
      tooltip: 'Increment',
    );
  }
}
