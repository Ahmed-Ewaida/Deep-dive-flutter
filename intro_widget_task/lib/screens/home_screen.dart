import 'package:flutter/material.dart';
import 'package:intro_widget_task/widgets/drawer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  double value = 20.0;
  Color color = Color(0xffff0000);
  String text = "red";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            scaffoldKey.currentState!.openDrawer();
          },
          icon: Icon(Icons.menu, size: 35, color: color),
        ),
        centerTitle: true,
        title: Text(
          'Task 3',
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
      body: Positioned(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Center(child: Container(height: 100, width: 100, color: color)),
            Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            Center(
              child: Slider.adaptive(
                value: value,
                onChanged: (value) {
                  setState(() {
                    switch (value) {
                      case > 0 && < 80:
                        color = Color(0xffff0000);
                        text = "red";
                        break;
                      case > 80 && < 120:
                        color = Color(0xff0000ff);
                        text = "blue";
                        break;
                      case > 120 && < 200:
                        color = Color(0xff00ff00);
                        text = "green";
                        break;
                    }
                    this.value = value.toDouble();
                  });
                },
                max: 200,
                min: 0,
              ),
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        color = Color(0xffff0000);
                        text = "red";
                        value = 40;
                      });
                    },
                    child: Text("red"),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        color = Color(0xff00ff00);
                        text = "green";
                        value = 160;
                      });
                    },
                    child: Text("green"),
                  ),
                ],
              ),
            ),
            Flexible(
              child: ListView(
                padding: EdgeInsets.only(left: 10),
                children: [
                  Text(
                    "Safaa",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    "Laila",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    "Ghaith",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    "Omer",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),

            Row(
              children: [
                Flexible(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        color = Color(0xffff0000);
                        text = "red";
                        value = 40;
                      });
                    },
                    child: Container(height: 300, color: Color(0xffff0000)),
                  ),
                ),
                Flexible(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        color = Color(0xff00ff00);
                        text = "green";
                        value = 160;
                      });
                    },
                    child: Container(height: 300, color: Color(0xff00ff00)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      drawer: DrawerWidget(),
    );
  }
}
