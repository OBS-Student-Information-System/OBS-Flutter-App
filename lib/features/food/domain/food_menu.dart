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
}
