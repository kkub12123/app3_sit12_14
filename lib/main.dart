
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= แอปหลัก =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const MenuPage(),
    );
  }
}

// ================= หน้าเมนู =================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'เครื่องมือคำนวณ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // ===== ส่วนตกแต่งหน้าเมนู =====
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 20),

              const Text(
                'ยินดีต้อนรับ!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'เลือกเครื่องมือที่ต้องการใช้งาน',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // ===== ปุ่มที่ 1 คำนวณพื้นที่ =====
              Card(
                elevation: 3,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(18),
                  leading: const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFFE8EAF6),
                    child: Icon(
                      Icons.crop_square,
                      color: Colors.indigo,
                      size: 30,
                    ),
                  ),
                  title: const Text(
                    'คำนวณพื้นที่สี่เหลี่ยม',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: const Text(
                    'คำนวณจากความกว้างและความยาว',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.indigo,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const Calculate1Page(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              // ===== ปุ่มที่ 2 แปลงเมตรเป็นฟุต =====
              Card(
                elevation: 3,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(18),
                  leading: const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFFE0F2F1),
                    child: Icon(
                      Icons.swap_horiz,
                      color: Colors.teal,
                      size: 30,
                    ),
                  ),
                  title: const Text(
                    'แปลงเมตรเป็นฟุต',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: const Text(
                    'แปลงหน่วยความยาวจากเมตรเป็นฟุต',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.teal,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const Calculate2Page(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              const Center(
                child: Text(
                  'Calculation App',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= หน้าคำนวณพื้นที่สี่เหลี่ยม =================
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {

  // ======= ประกาศตัวแปร =======
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  // ======= ฟังก์ชันคำนวณเดิม =======
  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      area = w * l;
    });
  }

  @override
  void dispose() {
    widthController.dispose();
    lengthController.dispose();
    super.dispose();
  }

  // ======= สร้างหน้าจอและตกแต่ง =======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'คำนวณพื้นที่สี่เหลี่ยม',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 15),

              const Icon(
                Icons.crop_square,
                size: 65,
                color: Colors.indigo,
              ),

              const SizedBox(height: 10),

              const Text(
                'คำนวณพื้นที่สี่เหลี่ยม',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'กรอกความกว้างและความยาวเพื่อหาพื้นที่',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // ===== ช่องกรอกความกว้าง =====
              TextField(
                controller: widthController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'ความกว้าง (เมตร)',
                  prefixIcon: const Icon(Icons.width_normal),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // ===== ช่องกรอกความยาว =====
              TextField(
                controller: lengthController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'ความยาว (เมตร)',
                  prefixIcon: const Icon(Icons.height),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ===== ปุ่มคำนวณ =====
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: calculate,
                  icon: const Icon(Icons.calculate),
                  label: const Text(
                    'คำนวณพื้นที่',
                    style: TextStyle(fontSize: 17),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ===== กล่องแสดงผลลัพธ์ =====
              Card(
                color: Colors.white,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [

                      const Icon(
                        Icons.analytics,
                        size: 35,
                        color: Colors.indigo,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'ผลการคำนวณ',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'กว้าง $w เมตร × ยาว $l เมตร',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        '$area',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),

                      const Text(
                        'ตารางเมตร',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= หน้าแปลงเมตรเป็นฟุต =================
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {

  // ======= ประกาศตัวแปร =======
  final widthController = TextEditingController();

  double ft = 0;
  double m = 0;

  // ======= ฟังก์ชันคำนวณเดิม =======
  void calculate() {
    m = double.tryParse(widthController.text) ?? 0;

    setState(() {
      ft = m * 3.28084;
    });
  }

  @override
  void dispose() {
    widthController.dispose();
    super.dispose();
  }

  // ======= สร้างหน้าจอและตกแต่ง =======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'แปลงเมตรเป็นฟุต',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 15),

              const Icon(
                Icons.swap_horiz,
                size: 65,
                color: Colors.teal,
              ),

              const SizedBox(height: 10),

              const Text(
                'แปลงเมตรเป็นฟุต',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'กรอกจำนวนเมตรที่ต้องการแปลงหน่วย',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // ===== ช่องกรอกจำนวนเมตร =====
              TextField(
                controller: widthController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'จำนวนเมตร (m)',
                  prefixIcon: const Icon(Icons.straighten),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ===== ปุ่มแปลงค่า =====
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: calculate,
                  icon: const Icon(Icons.autorenew),
                  label: const Text(
                    'แปลงค่า',
                    style: TextStyle(fontSize: 17),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ===== กล่องแสดงผลลัพธ์ =====
              Card(
                color: Colors.white,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [

                      const Icon(
                        Icons.check_circle,
                        size: 35,
                        color: Colors.teal,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'ผลการแปลงหน่วย',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        '$m เมตร',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        '${ft.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),

                      const Text(
                        'ฟุต (ft)',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

