import 'package:flutter/material.dart';

//stl
final List<Map<String, dynamic>> hotels = [
  {
    "name": "aNhill Boutique",
    "location": "Huế · Cách bạn 0,6 km",
    "room": "1 suite riêng tư · 1 giường",
    "price": "US\$109",
    "image": "assets/images/anhh2.jpg",
    "breakfast": true,
  },
  {
    "name": "An Nam Hue Boutique",
    "location": "Huế · Cách bạn 0,6 km",
    "room": "1 suite riêng tư · 1 giường",
    "price": "US\$109",
    "image": "assets/images/IMG_1562.JPG",
    "breakfast": true,
  },
  {
    "name": "Vinpearl Hotel Huế",
    "location": "Huế · Cách bạn 1,2 km",
    "room": "Phòng Deluxe · 2 giường",
    "price": "US\$139",
    "image": "assets/images/IMG_1656.JPG",
    "breakfast": true, //false
  },
  {
    "name": "Melia Vinpearl",
    "location": "Huế · Gần trung tâm",
    "room": "Phòng đôi sang trọng",
    "price": "US\$199",
    "image": "assets/images/OIF.webp",
    "breakfast": true,
  },
  {
    "name": "Melia Vinpearl",
    "location": "Huế · Gần trung tâm",
    "room": "Phòng đôi sang trọng",
    "price": "12312121",
    "image": "assets/images/anhh2.jpg",
    "breakfast": true,
  },
];

class B5_Booking extends StatelessWidget {
  const B5_Booking({super.key});

  @override
  Widget build(BuildContext context) {
    return HotelListPage();
  }
}

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              // AppBar xanh
              Container(
                height: 95,
                color: Color(0xFF0147A6),
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
              SizedBox(height: 50),

              // Nội dung chính
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(12),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        filterButton(Icons.swap_vert, "Sắp xếp"),
                        filterButton(Icons.filter_list, "Lọc"),
                        filterButton(Icons.map_outlined, "Bản đồ"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "757 chỗ nghỉ",
                      style: TextStyle(color: Colors.black54),
                    ),
                    SizedBox(height: 10),

                    // Danh sách khách sạn
                    ...List.generate(
                      hotels.length,
                      (index) => hotelItem(context, hotels[index]),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Thanh nổi (giữa AppBar & nội dung)
          Positioned(
            top: 80,
            left: 12,
            right: 12,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.amber, width: 2),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.arrow_back_ios, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Xung quanh vị trí hiện tại",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    "23 thg 10 - 24 thg 10",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget nút bộ lọc
  Widget filterButton(IconData icon, String text) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.black),
      label: Text(
        text,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      style: TextButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 245, 245, 245),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // Widget item khách sạn
  Widget hotelItem(BuildContext context, Map<String, dynamic> hotel) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh khách sạn
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 130,
              height: 160,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hotel["breakfast"])
                    Container(
                      width: double.infinity,
                      color: Colors.green,
                      child: Text(
                        'Bao bữa sáng',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  Expanded(
                    child: Image.asset(
                      hotel["image"],
                      width: 130,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên khách sạn + yêu thích
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          hotel["name"],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.favorite_border, color: Colors.black),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < 4 ? Icons.star : Icons.star_half,
                        color: Colors.orange,
                        size: 14,
                      );
                    }),
                  ),
                  SizedBox(height: 6),
                  Text(
                    hotel["location"],
                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  ),
                  SizedBox(height: 6),
                  Text(
                    hotel["room"],
                    style: TextStyle(color: Colors.grey[800], fontSize: 13),
                  ),
                  SizedBox(height: 8),
                  Text(
                    hotel["price"],
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Đã bao gồm thuế và phí",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
