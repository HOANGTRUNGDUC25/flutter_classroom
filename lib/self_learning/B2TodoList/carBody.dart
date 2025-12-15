import 'package:confirm_dialog/confirm_dialog.dart';
import 'package:flutter/material.dart';

class cardBody extends StatelessWidget {
  cardBody({super.key, required this.item, required this.handelDelete});
  var item;
  final Function handelDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70,
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Color(0xFFDFDFDF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.name,
              style: TextStyle(
                fontSize: 20,
                color: Color(0xFF4B4B4B),
                fontWeight: FontWeight.bold,
              ),
            ),
            // Nút xóa
            InkWell(
              onTap: () async {
                if (await confirm(context)) {
                  handelDelete(item.id);
                } else
                  return;
              },
              child: Icon(
                Icons.delete_outline,
                color: Color(0xFF4B4B4B),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
