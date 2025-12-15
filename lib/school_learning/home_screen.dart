import 'package:classrom/school_learning/B0_Myplace.dart';
import 'package:classrom/school_learning/B11/my_product.dart';
import 'package:classrom/school_learning/B1_Heart.dart';
import 'package:classrom/school_learning/B2_MessengerApp.dart';
import 'package:classrom/school_learning/B3_Classroom.dart';
import 'package:flutter/material.dart';

// import các bài tập
import 'package:classrom/school_learning/B4_Welcome.dart';
import 'package:classrom/school_learning/B5_Booking.dart';
import 'package:classrom/school_learning/B6_DoiMau.dart';
import 'package:classrom/school_learning/B7_DemSo.dart';
import 'package:classrom/school_learning/B8_BamGio.dart';
import 'package:classrom/school_learning/B9_login.dart';
import 'package:classrom/school_learning/B10_Register.dart';
import 'package:classrom/school_learning/B12/B12_Myproduct.dart';
import 'package:classrom/school_learning/B13/Login.dart';
import 'package:classrom/Todo_List/Features/auth/login.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tổng hợp bài Flutter")),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Danh sách bài tập",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            _item(context, "B1  – Giới thiệu ", const B0_MyPlace()),
            _item(context, "B2  – MyPlace", const B1_Heart()),
            _item(context, "B3  – Classrom", const B3_MyWidget()),
            _item(context, "B4  – Welcome", const B4_MyWidget()),
            _item(context, "B5  – Booking", const B5_Booking()),
            _item(context, "B6  – Đổi màu", const B6_DoiMau()),
            _item(context, "B7  – Đếm số", const B7_DemSo()),
            _item(context, "B9  – Login", const B9_login()),
            _item(context, "B10 – Register", const B10_Register()),
            _item(context, "B11 – api", const my_product()),
            _item(context, "B12 – B12_My_product", const B12_MyProduct()),
            _item(context, "B13 – Login_profile", const B13_login()),
          ],
        ),
      ),

      body: const Center(
        child: Text("Chọn bài bên trái để xem", style: TextStyle(fontSize: 18)),
      ),
    );
  }

  // Hàm tạo item menu
  Widget _item(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
      },
    );
  }
}
