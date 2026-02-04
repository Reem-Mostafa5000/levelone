import 'package:flutter/material.dart';
import 'package:levelone/home.dart';

class PageFour extends StatefulWidget {
  final String name;
  final String email;
  final String country;
  final String salary;
  final String bank;

  const PageFour({
    super.key,
    required this.name,
    required this.email,
    required this.country,
    required this.salary,
    required this.bank,
  });

  @override
  State<PageFour> createState() => _PageFourState();
}

class _PageFourState extends State<PageFour> {
  late String name;
  late String email;
  late String country;
  late String salary;
  late String bank;

  @override
  void initState() {
    super.initState();
    name = widget.name;
    email = widget.email;
    country = widget.country;
    salary = widget.salary;
    bank = widget.bank;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /// ===== Header =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ميزان',
                      style: TextStyle(
                        fontFamily: 'ReemKufi',
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => Home()),);
                      },
                      child: const Text(
                        'تسجيل خروج',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),

                /// ===== Card =====
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 500,
                      width: MediaQuery.of(context).size.width - 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBEC6A0),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            email,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              country,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          /// ===== Salary & Bank =====
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _circleInfo(bank, 'الرصيد البنكي'),
                              _circleInfo(salary, 'الراتب الشهري'),
                            ],
                          ),

                          const SizedBox(height: 20),

                          /// ===== Edit Button =====
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                            onPressed: _editData,
                            child: const Text(
                              'تعديل',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// ===== Avatar =====
                    Positioned(
                      top: -65,
                      right: MediaQuery.of(context).size.width / 2 - 88,
                      child: CircleAvatar(
                        radius: 70,
                        backgroundColor: const Color(0xFFBEC6A0),
                        child: CircleAvatar(
                          radius: 55,
                          child: ClipOval(
                            child: Image.asset(
                              "assets/images/slogan.gif",
                              width: 110,
                              height: 110,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ===== Edit Dialog =====
  void _editData() async {
    final nameCtrl = TextEditingController(text: name);
    final emailCtrl = TextEditingController(text: email);
    final salaryCtrl = TextEditingController(text: salary);
    final bankCtrl = TextEditingController(text: bank);

    final result = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('تعديل البيانات'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'الاسم'),
                ),
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: 'الإيميل'),
                ),
                TextField(
                  controller: salaryCtrl,
                  decoration:
                      const InputDecoration(labelText: 'الراتب الشهري'),
                ),
                TextField(
                  controller: bankCtrl,
                  decoration:
                      const InputDecoration(labelText: 'الرصيد البنكي'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      setState(() {
        name = nameCtrl.text;
        email = emailCtrl.text;
        salary = salaryCtrl.text;
        bank = bankCtrl.text;
      });
    }
  }

  /// ===== Circle Widget =====
  Widget _circleInfo(String value, String title) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: const Color(0xFFBEC6A0),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: Center(
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}