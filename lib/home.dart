import 'package:flutter/material.dart';
import 'package:levelone/model.dart';
import 'package:levelone/role.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isSalaryHidden=true;
  bool isBankHidden=true;
  String? selectedCountry;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController bankController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    salaryController.dispose();
    bankController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
       textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'ميزان',
                    style: TextStyle(
                      fontFamily: 'ReemKufi',
                      color: Colors.black,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Image.asset("assets/images/login.gif", width: 200, height: 220),
                  SizedBox(height: 16),
                  Form(
                    key: formKey,
                    child: Column(
                      spacing: 8,
                      children: [
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            label: Text('الاسم'),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This Field Is Required";
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          controller: emailController,
                          decoration: InputDecoration(
                            label: Text('الايميل'),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This Field Is Required";
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          obscureText: isSalaryHidden,
                          controller: salaryController,
                          decoration: InputDecoration(
                            label: Text('الراتب الشهري'),
                            suffixIcon: IconButton(
                              onPressed: (){
                                setState(() {
                                  isSalaryHidden =! isSalaryHidden;
                                });
                              }, 
                              icon: Icon(
                                isSalaryHidden ? Icons.visibility_off : Icons.visibility,
                              )),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This Field Is Required";
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          obscureText: isBankHidden,
                          controller: bankController,
                          decoration: InputDecoration(
                            label: Text('الرصيد البنكي'),
                            suffixIcon: IconButton(
                              onPressed: (){
                                setState(() {
                                  isBankHidden =! isBankHidden;
                                });
                              }, 
                              icon: Icon(
                                isBankHidden ? Icons.visibility_off : Icons.visibility,
                              )),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "This Field Is Required";
                            }
                            return null;
                          },
                        ),
                        DropdownButtonFormField<String>(
                          initialValue: selectedCountry,
                          decoration: InputDecoration(
                            labelText: 'اختر بلدك',
                            filled: true,
                            fillColor: kPrimaryColor2,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          icon: const Icon(Icons.arrow_drop_down),
                          dropdownColor: kPrimaryColor2,
                          items: items1.map((country) {
                            return DropdownMenuItem<String>(
                              value: country,
                              child: Text(
                                country,
                                style: const TextStyle(
                                  fontFamily: kfontStyle4,
                                  fontSize: 16,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedCountry = value;
                            });
                          },
                          validator: (value) {
                            if (value == null) {
                              return 'هذا الحقل مطلوب';
                            }
                            return null;
                          },
                        ),
          
                        ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.push(
                              context,
                               MaterialPageRoute(builder: (context) => 
                               Role(
                                name:nameController.text,
                                email:emailController.text,
                                country:selectedCountry!,
                                salary:salaryController.text,
                                bank:bankController.text,
                               
                               )),);
                            }
                            
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF708871),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "تسجيل",
                            style: TextStyle(
                              fontFamily: 'ReadexPro',
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
