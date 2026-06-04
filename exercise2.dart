import 'package:flutter/material.dart';

enum Positions { iconLeft, iconRight }

enum Types {
  primary(Colors.blue),
  secondary(Colors.green),
  disabled(Colors.grey);

  final Color color;
  const Types(this.color);
}

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Positions position;
  final Types type;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.position = Positions.iconLeft,
    this.type = Types.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: type.color,
      ),
      margin: EdgeInsets.all(10),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: position == Positions.iconLeft
              ? [
                  Icon(icon, color: Colors.black54),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(color: Colors.black54, fontSize: 25),
                  ),
                ]
              : [
                  Text(
                    label,
                    style: TextStyle(color: Colors.black54, fontSize: 25),
                  ),
                  const SizedBox(width: 8),
                  Icon(icon, color: Colors.black54),
                ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        
        body: Center(
          child: Container(
            color: Colors.white,
            width: 700,
            height: 700,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: Colors.white,
                margin: EdgeInsets.only(left: 15),
                child: Text(
                    "Custom buttoms",
                    style: TextStyle(color: Colors.black, fontSize: 40),
                    textAlign: TextAlign.left,
                  ),
              ),
              SizedBox(height: 10),
              CustomButton(
                label: "Submit", 
                icon: Icons.check),
              CustomButton(
                label: "Time",
                icon: Icons.watch_later,
                position: Positions.iconRight,
                type: Types.secondary,
              ),
              CustomButton(
                  label: "Accoun",
                  icon: Icons.account_box,
                  position: Positions.iconRight,
                  type: Types.disabled,
                ),
            ],
          ),
          )
        ),
      ),
    ),
  );
}
