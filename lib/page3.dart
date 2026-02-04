import 'package:flutter/material.dart';
import 'package:levelone/budget_model.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class PageThree extends StatefulWidget {
  const PageThree({super.key});

  @override
  State<PageThree> createState() => _PageThreeState();
}

class _PageThreeState extends State<PageThree> {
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
                        "في هذة الصفحه يتم عرض افضل نسبة لتنظيم المصروفات من خلال مرتبك",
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

                Container(
                  padding: EdgeInsets.all(8),
                  height: 70,
                  width: 170,
                  decoration: BoxDecoration(
                    color: Color(0xFF606676),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      '9000',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 400, 
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: budgetCards.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final model = budgetCards[index];

                      return Container(
                        width: 200,
                        height: 400,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.black, width: 5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              
                              Text(
                                model.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),

                              const SizedBox(height: 16),

                             
                              CircularPercentIndicator(
                                radius: 52,
                                lineWidth: 4,
                                percent: model.percent,
                                animation: true,
                                circularStrokeCap: CircularStrokeCap.round,
                                backgroundColor: Colors.grey,
                                progressColor: Colors.green,
                                center: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      model.centerTitle,
                                      style: const TextStyle(
                                        fontFamily: 'ReemKufi',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      model.amount,
                                      style: const TextStyle(
                                        fontFamily: 'ReemKufi',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 32),

                              
                              Expanded(
                                child: ListView.builder(
                                  itemCount: model.items.length,
                                  itemBuilder: (context, itemIndex) {
                                    final item = model.items[itemIndex];
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 14,
                                            height: 14,
                                            child: Image.asset(
                                              item.imagePath,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              item.text,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
