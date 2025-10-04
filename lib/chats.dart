import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
     
    return Scaffold(backgroundColor: Colors.blueAccent, appBar: AppBar(
        leading: Icon(Icons.more_horiz),
        actions: const [
          Icon(Icons.camera_alt),
          SizedBox(
            width: 10,
          ),
          CircleAvatar(
              radius: 15, backgroundColor: Colors.green, child: Icon(Icons.add))
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {}, child: Lottie.asset("assets/s.json")),);
  }
}