import 'package:flutter/material.dart';
import 'package:classrom/school_learning/B11/api.dart';
import 'package:classrom/school_learning/B11/model/product.dart';

class my_product extends StatefulWidget {
  const my_product({super.key});

  @override
  State<my_product> createState() => _my_productState();
}

class _my_productState extends State<my_product> {
  @override
  void initState() {
    super.initState();
    test_api.getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: MyBody());
  }

  Widget MyBody() {
    return FutureBuilder(
      future: test_api.getAllProduct(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.done)
          return MyListView(
            snap.data!,
          ); // ! LÀ HÃY TIN TƯỞNG TAO ĐI DATA CHẮC CHẮN != NULL
        else
          return CircularProgressIndicator();
      },
    );
  }

  Widget MyListView(List<Product> lsProduct) {
    return ListView(
      scrollDirection: Axis.vertical,
      children: lsProduct.map((p) => MyItem(p)).toList(),
    );
  }

  Widget MyItem(Product p) {
    return Text(p.title);
  }
}
