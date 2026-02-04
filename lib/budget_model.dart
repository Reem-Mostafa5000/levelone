class BudgetCardModel {
  final String title;
  final String centerTitle;
  final String amount;
  final double percent;
  final List<BudgetItem> items;

  BudgetCardModel({
    required this.title,
    required this.centerTitle,
    required this.amount,
    required this.percent,
    required this.items,
  });
}

class BudgetItem {
  final String text;
  final String imagePath;

  BudgetItem({required this.text, required this.imagePath});
}

final List<BudgetCardModel> budgetCards = [
  BudgetCardModel(
    title: "مصروفاتك الاساسية الثابتة",
    centerTitle: "0.50%",
    amount: "4500.0",
    percent: 0.5,
    items: [
      BudgetItem(
        text: "فواتير الكهرباء والمياه",
        imagePath: "assets/images/l1.png",
      ),
      BudgetItem(text: "مصاريف التعليم", imagePath: "assets/images/l4.png"),
      BudgetItem(text: "الرعاية الصحية", imagePath: "assets/images/l2.png"),
      BudgetItem(text: "النقل", imagePath: "assets/images/l2.png"),
      BudgetItem(text: "الاتصالات", imagePath: "assets/images/l1.png"),
    ],
  ),

  BudgetCardModel(
    title: "المصروفات الشخصيه المتغيره",
    centerTitle: "0.30%",
    amount: "2700.0",
    percent: 0.30,
    items: [
      BudgetItem(text: "التسوق", imagePath: "assets/images/l1.png"),
      BudgetItem(text: "الانشطه الترفيهيه", imagePath: "assets/images/l1.png"),
      BudgetItem(text: "الرحلات", imagePath: "assets/images/l2.png"),
      BudgetItem(text: "الهدايا", imagePath: "assets/images/l2.png"),
    ],
  ),

  BudgetCardModel(
    title: "الادخارات والاستثمارات",
    centerTitle: "0.20%",
    amount: "1800.0",
    percent: 0.20,
    items: [
      BudgetItem(text: "زيادة المدخرات", imagePath: "assets/images/l2.png"),
      BudgetItem(text: "تعجيل سداد الديون", imagePath: "assets/images/l1.png"),
      BudgetItem(text: "حالات الطوارئ", imagePath: "assets/images/l1.png"),
    ],
  ),
];
