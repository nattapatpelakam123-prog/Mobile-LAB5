import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  final List<FoodMenu> menuList = emp;

  final Map<FoodType, Color> typeColors = {
    FoodType.tom: const Color(0xFFFFF8E1),
    FoodType.pingYang: const Color(0xFFF1F8E9),
    FoodType.janDuan: const Color(0xFFFCE4EC),
    FoodType.aHanWang: const Color(0xFFEDE7F6),
    FoodType.noodle: const Color(0xFFE3F2FD),
    FoodType.kaprao: const Color(0xFFE8F5E9),
    FoodType.spaghetti: const Color(0xFFFFFDE7),
    FoodType.radNa: const Color(0xFFFFEBEE),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("รายการเมนูอาหาร"),
        backgroundColor: const Color(0xFFE1BEE7),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: menuList.length,
        itemBuilder: (context, index) {
          final food = menuList[index];
          final bgColor = typeColors[food.type] ?? Colors.white;

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(3, 3),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    food.foodpic.image,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text("ประเภท: ${getThaiLabel(food.type)}"),
                      Text("ส่วนประกอบ: ${food.component}"),
                      Text(
                        "ราคา: ${food.price} บาท",
                        style: const TextStyle(color: Colors.deepOrange),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      // ✅ ปุ่ม + อยู่ล่างขวาสุดเสมอ
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // มนๆ แบบที่คุณส่งรูปมา
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddForm()),
          );
          setState(() {}); // รีเฟรชหน้าหลังเพิ่มเมนู
        },
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
