import 'package:flutter/material.dart';

class HobbyCard extends StatelessWidget {
  final IconData icon;
  final String hobby;
  final Color color;

  const HobbyCard({
    super.key,
    required this.icon,
    required this.hobby,
    this.color = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      // decoration: Deco,
      child: Row(
        children: [
          SizedBox(width: 30),
          Icon(icon, color: Colors.white),
          SizedBox(width: 20),
          Text(hobby, style: TextStyle(color: Colors.white, fontSize: 20)),
          SizedBox(height: 90,),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child:Container(
            color: Colors.white,
            width: 450,
            height: 1000,
            child:  Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Container(
                margin: EdgeInsets.all(10),
                color: Colors.white,
                child: Text('My Hobbies', style: TextStyle(fontSize: 25,),),
              ),
          
              Container(
                color: Colors.grey,
                child: Container(
                  margin: EdgeInsets.all(40),
                  color: Colors.grey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HobbyCard(
                        icon: Icons.menu_book_rounded, 
                        hobby: "Learning"),
                      SizedBox(height: 10),
                      HobbyCard(
                        icon: Icons.sports_basketball,
                        hobby: "Basketball", 
                        color: Colors.blueGrey,
                      ),
                      SizedBox(height: 10),
                      HobbyCard(
                        icon: Icons.hiking_outlined, 
                        hobby: "Travelling",
                        color: Colors.pinkAccent,
                      ),
                      SizedBox(height: 10),
                      HobbyCard(
                          icon: Icons.run_circle_outlined,
                          hobby: "Running",
                          color: Colors.pinkAccent,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          )
        ),
      ),
    ),
  );
}
