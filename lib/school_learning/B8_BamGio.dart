import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class B8_DemGio extends StatefulWidget {
  const B8_DemGio({super.key});

  @override
  State<B8_DemGio> createState() => _B8_DemGioState();
}

class _B8_DemGioState extends State<B8_DemGio> {
  final TextEditingController _controller = TextEditingController();
  Timer? countdowTimer;

  int soGiay = 0;

  //Hàm chuyển số giấy 00:00
  String formatTime(int soGiay) {
    int minutes = soGiay ~/ 60; //chia lấy phần nguyên
    int seconds = soGiay % 60; //phần dư

    final f = NumberFormat("00");
    return "${f.format(minutes)}:${f.format(seconds)}";
  }

  void Start() {
    // Nếu đang chạy thì không chạy thêm lần nữa
    if (countdowTimer != null && countdowTimer!.isActive) return;
    //isActive = Timer đang chạy
    if (soGiay <= 0) return;
    countdowTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      //Timer.periodic : hàm lặp hại
      // duration : đơn vị lặp lại
      //timer : để callback
      setState(() {
        if (soGiay > 0)
          soGiay--;
        else
          timer.cancel();
      });
    });
  }

  void Reset() {
    countdowTimer?.cancel();
    setState(() {
      soGiay = 0;
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Bộ đếm ngược thời gian'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                'Nhập số giây cần đếm',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Nhâp số giây ',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    soGiay = int.tryParse(value) ?? 0;
                  });
                },
              ),
              SizedBox(height: 10),
              Text(
                formatTime(soGiay),
                style: TextStyle(
                  fontSize: 50,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  ElevatedButton(
                    onPressed: Start,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Bắt đầu',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 252, 251, 251),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: Reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Đặt lại',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
