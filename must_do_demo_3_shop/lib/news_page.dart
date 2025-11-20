import 'package:flutter/material.dart';
import 'news_api.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('文章列表'),
      ),
      body: FutureBuilder(
          future: NewsListApi.loadNewsList(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }  else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }  else if (snapshot.hasData) {
              final newsList = snapshot.data!;
              return ListView.builder(
                itemCount: newsList.length,
                itemBuilder: (context, index) {
                  final news = newsList[index];
                  return ListTile(
                    title: Text(news.title),
                    subtitle: Text(news.author),
                    leading: (news.imageUrl != null && news.imageUrl!.isNotEmpty)
                        ? Image.network(news.imageUrl!)
                        : null,
                    trailing: Text(news.niceDate),
                  );
                },
              );
            } else {
              return const Center(child: Text('No data available'));
            }
          },
        ),
    );
  }
}
