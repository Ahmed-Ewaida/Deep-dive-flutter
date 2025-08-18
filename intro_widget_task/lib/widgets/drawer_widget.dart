import 'package:flutter/material.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.network(
            "https://scontent.fcai20-5.fna.fbcdn.net/v/t39.30808-6/487960893_642728118536244"
            "_4268183257154626933_n.jpg?stp=dst-jpg_s960x960_tt6&_nc_cat=106&ccb=1-7&_nc_sid="
            "cc71e4&_nc_ohc=mCxK6tuDxbwQ7kNvwH_IWXb&_nc_oc=AdmzB9HWbdJbf_T80etKpI8rzNQ7DygBhWp"
            "8gSRnB2TL2CqhZzDL-Uh7jxorNHQK9ws&_nc_zt=23&_nc_ht=scontent.fcai20-5.fna&_nc_gid=wud"
            "eNnPFisfAamIv-XK3yA&oh=00_AfWK_9o6rsCSuwanNLf1zzAzsN5nVJLbEy1c9847qgudYQ&oe=68A6C7C2",
          ),
          Text("Email: ahmedewaida234@gmail.com",style: TextStyle(fontWeight: FontWeight.bold),),
          Text("Phone: 011227295392",style: TextStyle(fontWeight: FontWeight.bold),),
          Text("Address: Zagazig"),
          Text("City: Zagazig"),
          Text("State: Zagazig"),
          Text("Country: Egypt"),
          TextButton(
            onPressed: () {},
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                        "https://www.facebook.com/reel/1254144446295288/?mibextid=9drbnH&s=yWDuG2&fs=e",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
