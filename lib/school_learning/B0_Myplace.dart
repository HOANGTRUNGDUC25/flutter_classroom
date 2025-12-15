import 'package:flutter/material.dart';

class B0_MyPlace extends StatelessWidget {
  const B0_MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block3() {
    return (Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.call, color: Colors.orange),
                  Text("CALL", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.route, color: Colors.orange),
                  Text("ROUTE", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  Icon(Icons.share, color: Colors.orange),
                  Text("SHARE", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    ));
  }

  Widget block2() {
    var title = "Apple iPhone 17 Pro Cosmic Orange";
    var subTitle = "Sản xuất năm 2025";
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              Text(subTitle, style: TextStyle(color: Colors.grey)),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.orange),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var content =
        "iPhone 17 nổi bật với chip A19 mạnh mẽ, màn hình ProMotion 120Hz, camera trước và sau đều 48MP, dung lượng lưu trữ khởi điểm 256GB và pin dùng cả ngày, tất cả gói gọn trong thiết kế bền bỉ, màu sắc đa dạng cùng công nghệ Apple Intelligence tiên tiến.";
    return Padding(padding: const EdgeInsets.all(10.0), child: Text(content));
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1757708944594-3c0838f945ce?q=80&w=1332&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }
}
