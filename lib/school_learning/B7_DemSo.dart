import 'package:flutter/material.dart';

class B7_DemSo extends StatefulWidget {
  const B7_DemSo({super.key});

  @override
  State<B7_DemSo> createState() => _B7_DemSoState();
}

class _B7_DemSoState extends State<B7_DemSo> {
  int so = 7;

  void giam() {
    setState(() {
      so--;
    });
  }

  void reset() {
    setState(() {
      so = 0;
    });
  }

  void tang() {
    setState(() {
      so++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Ứng dụng đếm số'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Giá trị hiện tại', style: TextStyle(fontSize: 30)),
            Text(
              '$so',
              style: const TextStyle(fontSize: 70, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: giam,
                  child: const Text('- Giảm'),
                ),
                ElevatedButton(
                  onPressed: reset,
                  child: const Text('Đặt lại'),
                ),
                ElevatedButton(
                  onPressed: tang,
                  child: const Text('+ Tăng'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
