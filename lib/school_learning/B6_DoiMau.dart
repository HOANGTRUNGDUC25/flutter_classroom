import 'dart:math';
import 'package:flutter/material.dart';

class B6_DoiMau extends StatefulWidget {
  const B6_DoiMau({super.key});

  @override
  State<B6_DoiMau> createState() => _B6_DoiMauState();
}

class _B6_DoiMauState extends State<B6_DoiMau> {
  Color bgColor = Colors.purple;

  List<Color> listColor = [
    Colors.black,
    Colors.blue,
    Colors.purple,
    Colors.orange,
  ];

  List<String> listColorString = ["Đen", "Xanh", "Tím", "Cam"];

  void B6_DoiMau() {
    var rand = Random();
    var i = rand.nextInt(listColor.length);

    setState(() {
      bgColor = listColor[i]; // đổi màu nền
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text('Ứng dụng đổi màu nền'),
      ),
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(color: bgColor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màu Hiện tại',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Hiển thị tên màu hiện tại
            Text(
              listColorString[listColor.indexOf(bgColor)],
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                B6_DoiMau(); // gọi hàm đổi màu
              },
              child: const Text('Đổi màu'),
            ),
          ],
        ),
      ),
    );
  }
}
