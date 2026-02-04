import 'package:flutter/material.dart';
import 'package:levelone/page1.dart';
import 'package:levelone/page2.dart';
import 'package:levelone/page3.dart';
import 'package:levelone/page4.dart';

class Role extends StatefulWidget {
  final String name;
  final String email;
  final String country;
  final String salary;
  final String bank;
  const Role({super.key, required this.name,required this.email,required this.country,required this.salary,required this.bank});

  @override
  State<Role> createState() => _RoleState();
}

class _RoleState extends State<Role> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
       textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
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
              spacing: 16,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage("assets/images/logo (2).png"),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      height: 100,
                      width: MediaQuery.of(context).size.width - 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFBEC6A0),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(0),
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      child: Text(
                        'اهلا بك في الميزان يا ${widget.name}',
                        style: TextStyle(
                          fontFamily: 'Lemonada',
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: (){
                    Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => PageOne()),);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF6FB36F),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    padding: EdgeInsets.all(8),
                    height: 120,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'حساب تحويل العملات الي الدولار',
                          style: TextStyle(
                          fontFamily: 'ReadexPro',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                                            ),),
                        ),
                        SizedBox(width: 16,),
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage("assets/images/dolar.png"),
                        ),
                      ],
                    ),
                  ),
                ),

                InkWell(
                  onTap: (){
                    Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => PageTwo()),);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF6FB36F),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    padding: EdgeInsets.all(8),
                    height: 120,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'عرض الاقسلط و مواعيدها',
                          style: TextStyle(
                          fontFamily: 'ReadexPro',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                                            ),),
                        ),
                        SizedBox(width: 16,),
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage("assets/images/aqsat.jpg"),
                        ),
                      ],
                    ),
                  ),
                ),

                InkWell(
                  onTap: (){
                    Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => PageThree()),);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF6FB36F),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    padding: EdgeInsets.all(8),
                    height: 120,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "تنظيم المصروفات بالنسبة لدخلك الشهري",
                          style: TextStyle(
                          fontFamily: 'ReadexPro',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                                            ),),
                        ),
                        SizedBox(width: 16,),
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage("assets/images/masrouf.png"),
                        ),
                      ],
                    ),
                  ),
                ),

                InkWell(
                  onTap: (){
                    Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => PageFour(
                                name:widget.name,
                                email:widget.email,
                                country:widget.country,
                                salary:widget.salary,
                                bank:widget.bank,)),);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF6FB36F),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    padding: EdgeInsets.all(8),
                    height: 120,
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "البيانات الشخصية",
                          style: TextStyle(
                          fontFamily: 'ReadexPro',
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                                            ),),
                        ),
                        SizedBox(width: 16,),
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage("assets/images/data.jpg"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
