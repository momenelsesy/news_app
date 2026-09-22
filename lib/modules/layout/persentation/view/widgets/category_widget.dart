import 'package:flutter/material.dart';
import 'package:news_app/core/category/app_category.dart';

import '../../../../../core/theme/app_color.dart';

class CategoryWidget extends StatelessWidget {
  AppCategory category;
   CategoryWidget({super.key,this.isLeft=true, required  this.category});
  bool isLeft;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: .antiAlias,
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        textDirection: isLeft?TextDirection.ltr:.rtl,
        children: [
          Image.asset(
            category.image,
            width: 160,
            height: 180,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: .spaceEvenly,
              children: [
                Text(
                  category.title,
                  style: TextStyle(
                    color: AppColor.black,
                    fontWeight: .bold,
                    fontSize: 24,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(360),
                    color: AppColor.black.withOpacity(0.4),
                  ),
                  child: Row(
                    textDirection: isLeft?TextDirection.ltr:.rtl,

                    mainAxisSize: .min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 6),

                        child: Text(
                          'View All',
                          style: TextStyle(
                            color: AppColor.white,
                            fontWeight: FontWeight.normal,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      CircleAvatar(

                        backgroundColor: AppColor.black,
                        foregroundColor: AppColor.white,
                        child: Icon(isLeft?Icons.arrow_forward_ios:Icons.arrow_back_ios),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
