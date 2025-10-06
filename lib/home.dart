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
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          currentIndex: index,
          onTap: (value) {
            setState(() {
              index=value;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates",backgroundColor: Colors.black),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "calls",backgroundColor: Colors.black),
            BottomNavigationBarItem(
                icon: Icon(Icons.people), label: "communities",backgroundColor: Colors.black),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chats",backgroundColor: Colors.black),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings), label: "settings",backgroundColor: Colors.black)
          ]),
          body: screen[index],
    );
  }
}
