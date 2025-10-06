import 'package:flutter/material.dart';

class Calls extends StatelessWidget {
  const Calls({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: Icon(Icons.more_horiz),
        actions: [
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.green,
            child: Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "calls",
            style: TextStyle(
                color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
          ),
          TextField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey,
                ),
                hintText: "search",
                filled: true,
                fillColor: const Color.fromARGB(255, 75, 74, 74),
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(18))),
          ),
          SizedBox(
            height: 9,
          ),
          Text(
            "recent",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ListTile(
              leading: CircleAvatar(
                  backgroundImage: AssetImage("assets/image.jpeg")),
              title: Text(
                "afthab",
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Row(
                children: [
                  Icon(Icons.call),
                  Text(
                    "missed",
                    style: TextStyle(color: Colors.white),
                  )
                ],
              ),trailing: Text("11:30",style: TextStyle(color: Colors.white),),)
        ],
      ),
    );
  }
}
