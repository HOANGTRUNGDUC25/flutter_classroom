import 'package:flutter/material.dart';

class B0_MyHomePage extends StatelessWidget {
  const B0_MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Center(
          child: Text(
            "Chào các bạn!",
            style: TextStyle(color: Colors.red, fontSize: 30),
          ),
        ),
        Icon(Icons.heart_broken, size: 100, color: Colors.red),
      ],
    );
  }
}
