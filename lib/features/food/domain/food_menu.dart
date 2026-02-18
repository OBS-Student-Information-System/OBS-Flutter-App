class FoodMenu {
  final String date;
  final String mainDish;
  final String sideDish;
  final String soup;
  final String dessert;
  final int calorie;

  FoodMenu({
    required this.date,
    required this.mainDish,
    required this.sideDish,
    required this.soup,
    required this.dessert,
    required this.calorie,
  });

  // Factory for mock data
  factory FoodMenu.mock() {
    return FoodMenu(
      date: DateTime.now().toString(),
      mainDish: "Orman Kebabı",
      sideDish: "Pirinç Pilavı",
      soup: "Mercimek Çorbası",
      dessert: "Kemalpaşa",
      calorie: 850,
    );
  }

  factory FoodMenu.fromJson(Map<String, dynamic> json) {
    return FoodMenu(
      date: json['date'] as String? ?? '',
      mainDish: json['mainDish'] as String? ?? '-',
      sideDish: json['sideDish'] as String? ?? '-',
      soup: json['soup'] as String? ?? '-',
      dessert: json['dessert'] as String? ?? '-',
      calorie: json['calorie'] as int? ?? 0,
    );
  }
}
