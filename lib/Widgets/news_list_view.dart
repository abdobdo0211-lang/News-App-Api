import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newss/Widgets/news_tile.dart';
import 'package:newss/models/article_model.dart';
import 'package:newss/services/news_services.dart';

class NewsListView extends StatefulWidget {
  const NewsListView({super.key});

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  List<ArticleModel> articles = [];
  bool isLoading = true; // متغير للتحكم في اللودينج

  @override
  void initState() {
    super.initState();
    getGeneralNews();
  }

  Future<void> getGeneralNews() async {
    try {
      final fetchedArticles = await NewsServices(Dio()).getNews();
      setState(() {
        articles = fetchedArticles;
        isLoading = false; // الأخبار جاهزة
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // ممكن تضيف SnackBar أو رسالة خطأ هنا
      print("Error fetching news: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      // عرض اللودينج أثناء تحميل الأخبار
      return SliverFillRemaining(
        child: Center(
          child: CircularProgressIndicator(
            color: Colors.orange,
          ),
        ),
      );
    }

    // عرض الأخبار بعد التحميل
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: NewsTile(article: articles[index]),
          );
        },
        childCount: articles.length,
      ),
    );
  }
}