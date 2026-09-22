import 'package:flutter/material.dart';
import 'package:news_app/modules/splash/screens/splashScreen.dart';

import '../../modules/layout/persentation/view/screens/article_details.dart';
import '../../modules/layout/persentation/view/screens/article_screen.dart';
import '../../modules/layout/persentation/view/screens/layout_screen.dart';
import '../../modules/layout/persentation/view/screens/search_screen.dart';

abstract class AppRoute {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/layout':
        return MaterialPageRoute(builder: (_) => LayoutScreen(),settings: settings);
      case '/search':
        return MaterialPageRoute(builder: (_) => SearchScreen(),settings: settings);
      case '/article':
        return MaterialPageRoute(builder: (_) => ArticleScreen(),settings: settings);
      case '/articleDetail':
        return MaterialPageRoute(builder: (_) => ArticleDetailScreen(url: '', title: '',));
      default:
        return MaterialPageRoute(builder: (_) => Splashscreen(),settings: settings);
    }
  }

}