import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../../../core/category/app_category.dart';
import '../../data/models/source_response.dart';
import '../../data/repo/repo.dart';
import '../../data/repo/repo_impl.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(InitialState());

  Repo _repo = RepoImpl();
  AppCategory? selectedCategory;
List<Sources> sources = [];
  Sources? source;

  void backToHome() {
    selectedCategory = null;
    source = null;

emit(BackToHomeState());
  }

  void changeCategory(AppCategory category) {
    selectedCategory = category;
    emit(ChangeCategoryState());
  }

  Future<void> getNews() async {

    emit(LoadingArticleState());
    try {
    var  articles = await _repo.getNews(source!.id!);
    emit(SuccessArticleState(articles));
    } catch (e) {
      emit(ErrorArticleState(e.toString()));

    }
  }

  Future<void> getSources() async {
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
    if (!connectivityResult.hasConnectivity) {
      getNews();
      
      emit(SuccessSourceState(sources));
changeSource(sources.length-1);
      return;
    }
    emit(LoadingSourceState());
    try {
       sources = await _repo.getSource(selectedCategory!.id);
      source = sources.first;
      emit(SuccessSourceState(sources));
      getNews();
    } catch (e) {
      emit(ErrorSourceState(e.toString()));
    }
  }

  void changeSource(index) {
      source= sources[index];
      getNews();
    }
  }

