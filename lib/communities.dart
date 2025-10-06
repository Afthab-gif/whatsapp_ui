import 'package:flutter/material.dart';

class Communities extends StatelessWidget {
  const Communities({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,leading: Icon(Icons.more_horiz),
      ),body: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [Text("Communities",style: TextStyle(color:  Colors.white,fontSize: 30,fontWeight: FontWeight.bold),)],),
    );
  }
}
