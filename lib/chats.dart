import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: Icon(Icons.more_horiz),
        actions:  const [
          Icon(Icons.camera_alt),
          SizedBox(
            width: 10,
          ),
          CircleAvatar(
              radius: 15, backgroundColor: Colors.green, child: Icon(Icons.add))
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {}, child: Lottie.asset("assets/s.json")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "chats",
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
                hintText: "Ask meta AI or search",
                filled: true,
                fillColor: Color.fromARGB(255, 54, 54, 54),
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(18))),
          ),
          SizedBox(
            height: 9,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(
                  height: 20,
                  width: 45,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey)),
                  child: Center(
                    child: Text(
                      "All",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Container(
                  height: 20,
                  width: 69,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey)),
                  child: Center(
                    child: Text(
                      "unread",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Container(
                  height: 20,
                  width: 80,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey)),
                  child: Center(
                    child: Text(
                      "favourites",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              ],
            ),
          ),
          ListTile(
            leading:
                CircleAvatar(backgroundImage: AssetImage("assets/image.jpeg")),
            title: Text(
              "afthab",
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Text("hi"),
            trailing: Text("11:30PM",style: TextStyle(color: Colors.white),),
          )
        ],
      ),
    );
  }
}
