import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Column ตัวเลข + ป้ายกำกับ ใช้ซ้ำ 3 ครั้ง
  Widget _stat(String number, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          number,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'app2_tit11_28',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ส่วนที่ 2: รูปโปรไฟล์ + ตัวเลข 3 ช่อง
              Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/Screenshot 2569-11-19 at 14.06.28.png'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _stat('3', 'โพสต์'),
                        _stat('4k', 'ผู้ติดตาม'),
                        _stat('189', 'กำลังติดตาม'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ส่วนที่ 3: ชื่อและแคปชัน
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'เพ็ญนภา ไชยรินทร์',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('แมวอ้อนๆหน้าตาน่ารัก'),
                  Text('🐱 🌸'),
                ],
              ),
              const SizedBox(height: 12),

              // ส่วนที่ 4: ปุ่มติดตาม (ทึบ) + ปุ่มข้อความ (มีเส้นขอบ)
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('ติดตาม'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('ข้อความ'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ส่วนที่ 5: แถบไอคอน
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.grid_on),
                  Icon(Icons.person_pin),
                ],
              ),
              const SizedBox(height: 8),

              // ส่วนที่ 6: แกลเลอรีภาพ 3 ภาพจากอินเทอร์เน็ต
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                children: [
                  Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJgqxC_AEsatUTRPXrrZRd3qM2SxOd2C7n04SlAh81dA&s=10',
                      fit: BoxFit.cover),
                  Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlkZMthRZpiJD3ztGaL7EZYngBDWgFL1J8OvQe2euSSQ&s=10',
                      fit: BoxFit.cover),
                  Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrgwOoi7wx3sH60VS7akwqOWujQ_ECAs6fkhwMR0_tsA&s=10',
                      fit: BoxFit.cover),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}