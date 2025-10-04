import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:whatsapp_ui/calls.dart';
import 'package:whatsapp_ui/chats.dart';
import 'package:whatsapp_ui/communities.dart';
import 'package:whatsapp_ui/settings.dart';
import 'package:whatsapp_ui/updates.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index=3;
  List<Widget> screen=[const Updates(),const Calls(),const Communities(),const Chats(),const Settings()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.black12,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          currentIndex: index,
          onTap: (value) {
            setState(() {
              index=value;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates"),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "calls"),
            BottomNavigationBarItem(
                icon: Icon(Icons.people), label: "communities"),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chats"),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings), label: "settings")
          ]),
          body: screen[index],
    );
  }
}
