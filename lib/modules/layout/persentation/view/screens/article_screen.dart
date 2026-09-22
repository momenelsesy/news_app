import 'package:flutter/material.dart';
import 'package:news_app/modules/layout/persentation/view_model/news_cubit.dart';
import '../../../../../core/theme/app_color.dart';
import '../../view_model/news_state.dart';
import '../widgets/article_widget.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class ArticleScreen extends StatefulWidget {
  ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  @override
  void initState() {
    BlocProvider.of<NewsCubit>(context, listen: false).getSources();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          BlocBuilder<NewsCubit,NewsState>(
            buildWhen: (previous, current) {
              return current is LoadingSourceState||current is SuccessSourceState||current is ErrorSourceState ;
            },
            builder: (context, state) {
              var cubit = BlocProvider.of<NewsCubit>(context);
              return state is SuccessSourceState
                  ? DefaultTabController(
                      length: state.sources.length,
                      child: TabBar(
                        onTap: cubit.changeSource,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorPadding: EdgeInsets.symmetric(horizontal: 16),
                        dividerColor: Colors.transparent,
                        tabAlignment: .start,
                        isScrollable: true,
                        indicatorColor: AppColor.white,
                        labelColor: AppColor.white,
                        unselectedLabelColor: AppColor.white,
                        labelStyle: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        unselectedLabelStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                        tabs: state.sources
                            .map((e) => Tab(text: (e.name ?? "")))
                            .toList(),
                      ),
                    )
                  : state is ErrorSourceState?Text(state.errorMassage,style: TextStyle(color: AppColor.white),):Center(child: CircularProgressIndicator());
            },
          ),
          SizedBox(height: 20),
          Expanded(
            child: BlocBuilder<NewsCubit,NewsState>(
              buildWhen: (previous, current) {
                return current is LoadingArticleState||current is SuccessArticleState||current is ErrorArticleState ;
              },
              builder: (context, state) {
                return state is SuccessArticleState
                    ? ListView.separated(
                        itemBuilder: (context, index) {
                          return ArticleWidget(articles: state.articles[index]);
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 8),
                        itemCount: state.articles.length,
                      )
                    : state is ErrorArticleState? Text(state.errorMassage,style: TextStyle(color: AppColor.white),):Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
