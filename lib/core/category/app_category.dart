class AppCategory {
  String id;
  String title;
  String image;
AppCategory({required this.id,required this.title,required this.image});

static List<AppCategory> categories =  [
  AppCategory(id: 'general', title: 'General', image: 'assets/images/earth.png'),
  AppCategory(id: 'business', title: 'Bussines', image: 'assets/images/money.png'),
  AppCategory(id: 'entertainment', title: 'Entertainment', image: 'assets/images/entertainment.png'),
  AppCategory(id: 'health', title: 'Health', image: 'assets/images/health.png'),
  AppCategory(id: 'science', title: 'Science', image: 'assets/images/science.png'),
  AppCategory(id: 'sports', title: 'Sports', image: 'assets/images/sports.png'),
  AppCategory(id: 'technology', title: 'Technology', image: 'assets/images/technology.png'),
];

}