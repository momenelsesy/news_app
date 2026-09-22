import 'package:flutter/material.dart';
import 'package:news_app/core/routes/app_route_name.dart';
import 'package:news_app/modules/layout/persentation/view/screens/search_screen.dart';
import 'package:news_app/modules/layout/persentation/view_model/news_state.dart';

import '../../../../../core/theme/app_color.dart';
import '../../view_model/news_cubit.dart';
import 'article_screen.dart';
import 'home_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutScreen extends StatelessWidget {
  LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit(),
      child: BlocConsumer<NewsCubit, NewsState>(
        listener: (context, state) {
          if (state is BackToHomeState) {
            Navigator.of(context).pop();
          }
        },

        builder: (context, state) {
          var cubit = BlocProvider.of<NewsCubit>(context);
          return Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              foregroundColor: AppColor.white,
              backgroundColor: AppColor.black,
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchScreen(),
                        settings: RouteSettings(name: AppRouteName.search),
                      ),
                    );
                  },
                  icon: Icon(Icons.search),
                ),
              ],
              title: Text(
                cubit.selectedCategory == null
                    ? 'Home'
                    : cubit.selectedCategory!.title,
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            drawer: Drawer(
              backgroundColor: AppColor.black,
              child: Column(
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(color: AppColor.white),
                    child: Center(
                      child: Text(
                        "News App",
                        style: TextStyle(
                          color: AppColor.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  InkWell(
                    onTap: () {
                      cubit.backToHome();
                    },
                    child: Row(
                      children: [
                        SizedBox(width: 16),
                        Icon(
                          Icons.home_outlined,
                          size: 24,
                          color: AppColor.white,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Go To Home',
                          style: TextStyle(
                            color: AppColor.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Divider(color: AppColor.white, endIndent: 20, indent: 20),
                  SizedBox(height: 24),

                  Row(
                    children: [
                      SizedBox(width: 16),
                      Icon(
                        Icons.color_lens_outlined,
                        size: 24,
                        color: AppColor.white,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Theme',
                        style: TextStyle(
                          color: AppColor.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  Row(
                    children: [
                      SizedBox(width: 16),
                      Expanded(
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColor.white, width: 1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          iconColor: AppColor.white,
                          trailing: Icon(
                            Icons.arrow_drop_down,
                            size: 30,
                            color: AppColor.white,
                          ),
                          onTap: () {},
                          title: Text(
                            'Dark',
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 24),
                    ],
                  ),
                  SizedBox(height: 24),

                  Divider(color: AppColor.white, endIndent: 20, indent: 20),
                  SizedBox(height: 24),
                  Row(
                    children: [
                      SizedBox(width: 16),
                      Icon(
                        Icons.language_outlined,
                        size: 24,
                        color: AppColor.white,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Language',
                        style: TextStyle(
                          color: AppColor.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  Row(
                    children: [
                      SizedBox(width: 16),
                      Expanded(
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColor.white, width: 1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          iconColor: AppColor.white,
                          trailing: Icon(
                            Icons.arrow_drop_down,
                            size: 30,
                            color: AppColor.white,
                          ),
                          onTap: () {},
                          title: Text(
                            'English',
                            style: TextStyle(
                              color: AppColor.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 24),
                    ],
                  ),
                ],
              ),
            ),
            body: cubit.selectedCategory == null
                ? HomeScreen(onTap: cubit.changeCategory)
                : ArticleScreen(),
          );
        },
      ),
    );
    ;
  }
}
