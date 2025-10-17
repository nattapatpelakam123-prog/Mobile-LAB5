// lib/models/foodmenu.dart

// ✅ Enum ชนิดอาหาร
enum FoodType {
  tom,        // เส้น
  pingYang,   // สุขภาพ
  janDuan,    // ฟาสต์ฟูด
  aHanWang,   // สเต็ก
  noodle,     // ก๋วยเตี๋ยว
  kaprao,     // กระเพรา
  spaghetti,  // สปาเก็ตตี้
  radNa,      // ราดหน้า
}

// ✅ แปลงเป็นชื่อไทยเพื่อแสดงใน UI
String getThaiLabel(FoodType type) {
  switch (type) {
    case FoodType.tom:
      return "เส้น";
    case FoodType.pingYang:
      return "สุขภาพ";
    case FoodType.janDuan:
      return "ฟาสต์ฟูด";
    case FoodType.aHanWang:
      return "สเต็ก";
    case FoodType.noodle:
      return "ก๋วยเตี๋ยว";
    case FoodType.kaprao:
      return "กระเพรา";
    case FoodType.spaghetti:
      return "สปาเก็ตตี้";
    case FoodType.radNa:
      return "ราดหน้า";
  }
}

// ✅ Enum รูปภาพอาหาร
enum Foodpic {
  menu1(namefood: "สุกกี้ผักรวม", image: "assets/images/1.png"),
  menu2(namefood: "สลัดผัก", image: "assets/images/2.png"),
  menu3(namefood: "สเต็กหมู", image: "assets/images/3.png"),
  menu4(namefood: "สเต็กเนื้อวากิว", image: "assets/images/4.png"),
  menu5(namefood: "เบอร์เกอร์ชีส", image: "assets/images/5.png"),
  menu6(namefood: "พิซซ่าชีส", image: "assets/images/6.png"),
  menu7(namefood: "ราเมนญี่ปุ่น", image: "assets/images/7.png"),
  menu8(namefood: "ก๋วยเตี๋ยวหมูน้ำตก", image: "assets/images/8.png"),
  menu9(namefood: "ผัดกระเพราหมูสับไข่ดาว", image: "assets/images/9.png"),
  menu10(namefood: "สปาเก็ตตี้คาโบนาร่า", image: "assets/images/10.png"),
  menu11(namefood: "ราดหน้าทะเล", image: "assets/images/11.png");

  const Foodpic({required this.namefood, required this.image});
  final String namefood;
  final String image;
}

// ✅ คลาสเมนูอาหาร
class FoodMenu {
  final String name;        // ชื่อเมนู
  final FoodType type;      // ชนิดอาหาร
  final String component;   // ส่วนประกอบสำคัญ
  final int price;          // ราคา
  final Foodpic foodpic;    // รูป

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}

// ✅ ตัวอย่างข้อมูลเมนูทั้งหมด 11 เมนู
List<FoodMenu> emp = [
  FoodMenu(
    name: "สุกี้ผักรวม",
    type: FoodType.tom,
    component: "ไข่, ผัก, หมู, วุ้นเส้น",
    price: 129,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: "สลัดผัก",
    type: FoodType.pingYang,
    component: "ผักรวม, น้ำสลัด, มะเขือเทศ",
    price: 89,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: "สเต็กหมู",
    type: FoodType.aHanWang,
    component: "หมู, ผักต้ม, มะเขือเทศ",
    price: 159,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: "สเต็กเนื้อวากิว",
    type: FoodType.aHanWang,
    component: "เนื้อ, ไข่, มะเขือเทศ, ผัก",
    price: 179,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: "เบอร์เกอร์ชีส",
    type: FoodType.janDuan,
    component: "ขนมปัง, เนื้อ, ชีส, ผัก",
    price: 99,
    foodpic: Foodpic.menu5,
  ),
  FoodMenu(
    name: "พิซซ่าชีส",
    type: FoodType.janDuan,
    component: "แป้ง, ชีส, ไส้กรอก, ซอส",
    price: 149,
    foodpic: Foodpic.menu6,
  ),
  FoodMenu(
    name: "ราเมนญี่ปุ่น",
    type: FoodType.tom,
    component: "เส้นราเมน, ไข่, หมูชาชู",
    price: 129,
    foodpic: Foodpic.menu7,
  ),
  FoodMenu(
    name: "ก๋วยเตี๋ยวหมูน้ำตก",
    type: FoodType.noodle,
    component: "เส้น, หมู, ผัก, กระเทียมเจียว, น้ำตก",
    price: 50,
    foodpic: Foodpic.menu8,
  ),
  FoodMenu(
    name: "ผัดกระเพราหมูสับไข่ดาว",
    type: FoodType.kaprao,
    component: "หมูสับ, กระเพรา, พริก, ไข่ดาว",
    price: 60,
    foodpic: Foodpic.menu9,
  ),
  FoodMenu(
    name: "สปาเก็ตตี้คาโบนาร่า",
    type: FoodType.spaghetti,
    component: "เส้นสปาเก็ตตี้, ครีม, เบคอน, ชีส",
    price: 149,
    foodpic: Foodpic.menu10,
  ),
  FoodMenu(
    name: "ราดหน้าทะเล",
    type: FoodType.radNa,
    component: "เส้นใหญ่, หมึก, กุ้ง, คะน้า, น้ำราด",
    price: 70,
    foodpic: Foodpic.menu11,
  ),
];
