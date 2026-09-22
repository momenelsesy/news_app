import 'package:flutter/material.dart';
import 'package:news_app/modules/layout/persentation/view/widgets/article_widget.dart';

import '../../../../../core/theme/app_color.dart';
import '../../../data/models/news_respone.dart';
import '../../../service/api_service.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();

  List<Articles> articles = [];

  String error = "";

  int maxResult = 0;

  int currentPage = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              leading: IconButton(
                onPressed: () {
                  searchController.clear();
                  articles = [];
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back_ios),
              ),

              foregroundColor: AppColor.white,
              backgroundColor: AppColor.black,
              title: TextFormField(
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    _search();
                  }
                },
                controller: searchController,
                onFieldSubmitted: (value) {

                  searchController.text = value;
                  _search();
                },
                onTapUpOutside: (details) {
                  Navigator.pop(context);
                },
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    onPressed: () {

                      searchController.clear();
                      articles = [];
                      setState(() {});
                    },
                    icon: Icon(Icons.close),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
SliverToBoxAdapter(child: SizedBox(height: 20,)),
            if (articles.isEmpty && error.isNotEmpty)
              SliverToBoxAdapter(child: Text("No result found")),

            if (articles.isNotEmpty)
              SliverList.separated(
                separatorBuilder: (context, index) => SizedBox(height: 20),
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  return ArticleWidget(articles: articles[index]);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _search() async {
    error = "";
    try {
      var response = await ApiService.searchNews(
        searchQuery: searchController.text,
      );

      articles = response.articles ?? [];
    } catch (e) {
      error = e.toString();
    }
    setState(() {});
  }
}
