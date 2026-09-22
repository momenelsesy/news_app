import '../../data/models/news_respone.dart';
import '../../data/models/source_response.dart';

sealed class NewsState{}

class InitialState extends NewsState{}
class LoadingSourceState extends NewsState{}
class SuccessSourceState extends NewsState{
  List<Sources> sources = [];
  SuccessSourceState(this.sources);
}
class ErrorSourceState extends NewsState{
  String errorMassage;
  ErrorSourceState(this.errorMassage);
}


class LoadingArticleState extends NewsState{}
class SuccessArticleState extends NewsState{
  List<Articles> articles = [];
  SuccessArticleState(this.articles);

}
class ErrorArticleState extends NewsState{
  String errorMassage;
  ErrorArticleState(this.errorMassage);
}

class ChangeCategoryState extends NewsState{
}
class BackToHomeState extends NewsState{}