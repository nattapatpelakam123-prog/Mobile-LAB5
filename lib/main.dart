import 'package:flutter/material.dart';
import 'package:mobilelab1cet175/screen/item.dart';  // ✅ ใช้แค่ Item

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // ซ่อนแถบ debug
      title: "CET App ID:175",
      theme: ThemeData(
        primarySwatch: Colors.blue,  // ธีมหลักโทนฟ้า
      ),
      home: const Item(),   // ✅ หน้าแรกเป็น Item()
    );
  }
}
