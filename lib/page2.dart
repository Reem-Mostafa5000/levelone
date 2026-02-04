import 'package:flutter/material.dart';

class PageTwo extends StatefulWidget {
  const PageTwo({super.key});

  @override
  State<PageTwo> createState() => _PageTwoState();
}

class _PageTwoState extends State<PageTwo> {
  List<Map<String, String>> installments = [];

  final TextEditingController qestController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  @override
  void dispose() {
    qestController.dispose();
    dateController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool hasData = installments.isNotEmpty; // اذا في قسوط

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF708871),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text(
                    'اضافة القسط الشهري',
                    textAlign: TextAlign.center,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          controller: qestController,
                          decoration: InputDecoration(
                            labelText: "القسط الشهري",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: dateController,
                          decoration: InputDecoration(
                            labelText: "المعاد",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: notesController,
                          decoration: InputDecoration(
                            labelText: "ملاحظات",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("الغاء")),
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            installments.add({
                              'qest': qestController.text,
                              'date': dateController.text,
                              'notes': notesController.text,
                            });
                          });

                          
                          qestController.clear();
                          dateController.clear();
                          notesController.clear();
                          Navigator.pop(context);
                        },
                        child: const Text("اضافة"))
                  ],
                );
              },
            );
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
        appBar: AppBar(
          title: const Text(
            'ميزان',
            style: TextStyle(
              fontFamily: 'ReemKufi',
              color: Colors.black,
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundImage:
                          AssetImage("assets/images/logo (2).png"),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        height: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFBEC6A0),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'في هذة الغرفة يتم عرض او اضافة او حذف الاقساط الملتزم بها حاليا',
                          style: TextStyle(
                            fontFamily: 'Lemonada',
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                if (!hasData)
                  const Text(
                    'ليس لديك اي قسط بعد',
                    style: TextStyle(
                      color: Color(0xFFBEC6A0),
                      fontFamily: 'ReadexPro',
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                const SizedBox(height: 16),

                hasData
                    ? buildTable()
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          "assets/images/no quest.gif",
                          fit: BoxFit.cover,
                          height: 370,
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  
  Widget buildTable() {
    return DataTable(
      columns: const [
        DataColumn(label: Text("القسط الشهري")),
        DataColumn(label: Text("المعاد")),
        DataColumn(label: Text("ملاحظات")),
      ],
      rows: installments
          .map(
            (item) => DataRow(
              cells: [
                DataCell(Text(item['qest']!)),
                DataCell(Text(item['date']!)),
                DataCell(Text(item['notes']!)),
              ],
            ),
          )
          .toList(),
    );
  }
}