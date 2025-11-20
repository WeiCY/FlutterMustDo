class NewsModel {
  final String title;
  final String author;
  final String niceDate;
  final String? content;
  final String? imageUrl;

  NewsModel({
    required this.title,
    required this.author,
    required this.niceDate,
    this.content,
    this.imageUrl,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] ?? '未知标题',
      content: json['content'],
      imageUrl: json['imageUrl'],
      niceDate: json['niceDate'] ?? '未知时间',
      author: (json['author'] != null && json['author'].toString().isNotEmpty)
          ? json['author']
          : (json['shareUser'] ?? '匿名'),
    );
  }
}
