// lib/screen/addform.dart

import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _component = '';
  int _price = 0;
  FoodType _foodType = FoodType.tom;
  Foodpic _foodpic = Foodpic.menu1; // ค่าเริ่มต้น

  void _save() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      emp.add(FoodMenu(
        name: _name,
        type: _foodType,
        component: _component,
        price: _price,
        foodpic: _foodpic,
      ));

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูล"),
        backgroundColor: const Color.fromARGB(255, 243, 197, 129),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // ✅ ชื่ออาหาร
                TextFormField(
                  decoration: const InputDecoration(labelText: "ชื่ออาหาร"),
                  maxLength: 20,
                  onSaved: (value) => _name = value!,
                  validator: (value) =>
                      value == null || value.isEmpty ? "กรอกชื่ออาหาร" : null,
                ),

                // ✅ ส่วนประกอบ
                TextFormField(
                  decoration: const InputDecoration(labelText: "ส่วนประกอบ"),
                  maxLength: 100,
                  onSaved: (value) => _component = value!,
                ),

                // ✅ ราคา
                TextFormField(
                  decoration: const InputDecoration(labelText: "ราคา"),
                  keyboardType: TextInputType.number,
                  onSaved: (value) => _price = int.tryParse(value!) ?? 0,
                  validator: (value) =>
                      value == null || value.isEmpty ? "กรอกราคา" : null,
                ),

                const SizedBox(height: 16),

                // ✅ Dropdown ประเภทอาหาร
                DropdownButtonFormField<FoodType>(
                  value: _foodType,
                  decoration: const InputDecoration(labelText: "ชนิดอาหาร"),
                  items: FoodType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(getThaiLabel(type)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _foodType = value!;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // ✅ Dropdown เลือกรูปอาหาร (ชื่อก่อน → รูปตามหลัง)
                DropdownButtonFormField<Foodpic>(
                  value: _foodpic,
                  decoration: const InputDecoration(labelText: "เลือกรูปอาหาร"),
                  items: Foodpic.values.map((pic) {
                    return DropdownMenuItem(
                      value: pic,
                      child: Row(
                        children: [
                          Text(pic.namefood),         // ข้อความก่อน
                          const SizedBox(width: 10),  // เว้นระยะ
                          Image.asset(                // รูปภาพตามหลัง
                            pic.image,
                            width: 30,
                            height: 30,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _foodpic = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // ✅ ปุ่มบันทึก
                ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 245, 218, 142),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("บันทึกข้อมูล"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
