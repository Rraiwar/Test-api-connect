import 'package:flutter/material.dart';
import 'dart:convert';
import "package:http/http.dart" as http;

// ✅ เพิ่ม main() - จุดเริ่มต้นของทุก Flutter app
void main() {
  runApp(const MaterialApp(
    home: BoredApp(),
    debugShowCheckedModeBanner: false,
  ));
}

// ฟังก์ชันนี้จะ "รอ" (Future) ข้อมูลจากเน็ต
Future<String> getActivityFromApi() async {
  // 1. กำหนดที่อยู่ (URL)
  final url = Uri.parse('https://bored-api.appbrewery.com/random');

// 2. ยิง Request ไปหา Server และ "รอ" คำตอบ (await)
  final response = await http.get(url);

  // 3. ตรวจสอบว่าสำเร็จไหม (Status 200 = OK)
  if (response.statusCode == 200) {
    // 4. แปลง JSON (ภาษาคอม) ให้เป็น Map (ภาษา Dart)
    var data = json.decode(response.body);
    return data['activity'];
  } else {
    throw Exception('โหลดข้อมูลไม่สำเร็จ');
  }
}

class BoredApp extends StatefulWidget {
  const BoredApp({super.key});
  @override
  State<BoredApp> createState() => _BoredAppState();

}

class _BoredAppState extends State<BoredApp> {
// สร้างตัวแปรไว้เก็บข้อความที่จะแสดงบนหน้าจอ
  String _currentActivity = "กดแก้เบื่อ !!!!";
  bool _isLoading = false; // เอาไว้เช็คว่ากำลังโหลดอยู่ไหม

  // ฟังก์ชันสำหรับกดปุ่ม
  void _updateActivity() async {
    setState(() {
      _isLoading = true;
    }); // เริ่มหมุน Loading
    try {
      String newactivity = await getActivityFromApi(); // เรียกใช้ฟังก์ชันจากขั้นตอนที่ 2
      setState(() {
        _currentActivity = newactivity; // อัปเดตข้อความใหม่
        _isLoading = false; // ปิดการหมุน Loading

      });
    } catch (e) {
      setState(() {
        _currentActivity = "เกิดข้อผิดพลาด: $e";
        _isLoading = false; // ปิดการหมุน Loading
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(('API WORK#SHOP'))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ถ้ากำลังโหลดให้โชว์วงกลมหมุนๆ ถ้าเสร็จแล้วให้โชว์ข้อความ
            _isLoading
                ? const CircularProgressIndicator()
                : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                  _currentActivity, style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _updateActivity, // เมื่อกดปุ่ม ให้รันฟังก์ชันอัปเดต
              child: const Text('Need more ide'),
            ),
          ],
        ),
      ),
    );
  }
}








