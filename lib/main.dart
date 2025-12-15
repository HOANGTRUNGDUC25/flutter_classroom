import 'package:classrom/Todo_List/Features/auth/login.dart';
import 'package:classrom/school_learning/B10_Register.dart';
import 'package:classrom/school_learning/B12/B12_Myproduct.dart';
import 'package:classrom/school_learning/B13/Login.dart';
import 'package:classrom/school_learning/B4_Welcome.dart';
import 'package:classrom/school_learning/B6_DoiMau.dart';
import 'package:classrom/school_learning/B7_DemSo.dart';
import 'package:classrom/school_learning/B8_BamGio.dart';
import 'package:classrom/school_learning/B9_login.dart';
import 'package:classrom/school_learning/B1_Heart.dart';
import 'package:classrom/school_learning/B2_MessengerApp.dart';
import 'package:classrom/school_learning/B3_Classroom.dart';
import 'package:classrom/school_learning/B0_Myplace.dart';
import 'package:classrom/school_learning/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:classrom/school_learning/B5_Booking.dart';
import 'package:classrom/school_learning/B11/my_product.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // false khi release
      builder: (context) => MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      //B0 : B0_MyPlace
      //B1 : B1_Heart
      //B2 : MessengerApp
      //B3 : B3_MyWidget
      //B3 : B4_MyWidget
      //B5 : B5_Booking
      //B6 : B6_DoiMau
      //B7 : B7_DemSo
      //B8 : B8_DemGio
      //B9 : B9_login
      //B10: B10_Register
      //B11: MyProduct
      //B12: B12_MyProduct
      //B13: B13_Login

      //Home: HomePage
    );
  }
}
