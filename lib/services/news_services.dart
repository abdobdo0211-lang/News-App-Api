import 'package:dio/dio.dart';
import 'package:newss/models/article_model.dart';

class NewsServices {
  late final Dio dio;

  NewsServices(this.dio);

  Future<List<ArticleModel>> getNews() async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=df902d496243499d91014acbe5d38183',
    );
    Map<String, dynamic> JsonData = response.data;

    List<dynamic> articles = JsonData["articles"];

    List<ArticleModel> articlesList = [];

    for (var article in articles) {
      ArticleModel articleModel = ArticleModel(
        image: article['urlToImage'],
        title: article['title'],
        subTitle: article['description'],
      );
      articlesList.add(articleModel);
    }
    return articlesList;
  }
}
