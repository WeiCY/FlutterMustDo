import 'package:dio/dio.dart';
import 'news_model.dart';

class NewsListApi {
  static final dio = Dio();

  static Future<List<NewsModel>> loadNewsList() async {
    const url = 'https://www.wanandroid.com/article/list/0/json';
    final response = await dio.get(url);
    if (response.statusCode == 200) {
      final json = response.data;
      final List<dynamic> newsList = json['data']['datas'];
      return newsList.map((e) => NewsModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load news list');
    }
  }

  static Future<List<NewsModel>> loadList(int page) async {
    final url = 'https://www.wanandroid.com/article/list/$page/json';
    final response = await dio.get(url);
    if (response.statusCode == 200) {
      final json = response.data;
      final List<dynamic> newsList = json['data']['datas'];
      return newsList.map((e) => NewsModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load news list');
    }
  }

}