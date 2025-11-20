import 'package:flutter/material.dart';
import 'news_api.dart';
import 'news_model.dart';

class NewsPageV2 extends StatefulWidget {
  const NewsPageV2({super.key});

  @override
  State<NewsPageV2> createState() => _NewsPageV2State();
}

class _NewsPageV2State extends State<NewsPageV2> {
  // 滚动控制器
  final ScrollController _scrollController = ScrollController();
  List<NewsModel> _newsList = [];
  int _currentPage = 0;
// 页面第一次进入时的全屏 Loading
  bool _isLoading = true;
  // 列表底部的 Loading，初始化为 false
  bool _isLoadingMore = false;
  // 是否还有更多数据
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    // 初始化加载第一页数据
    _initData();
    // 监听滚动事件
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (!_isLoadingMore && _hasMore) {
          _loadMoreData();
        }
      }
    });
  }

  Future<void> _initData() async {
    try {
      // 必须等待数据返回
      final data = await NewsListApi.loadList(0);

      // 必须接收数据并赋值
      if (mounted) { // 异步操作回来后，建议检查页面是否还存在
        setState(() {
          _newsList = data;
          _currentPage = 0;
          _isLoading = false; // 关闭全屏 Loading
          _hasMore = true; // 重置状态
          _isLoadingMore = false; // 重置状态
        });
      }
    } catch (e) {
      print("出错啦: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadMoreData() async {
    print("加载更多数据，当前页: $_currentPage");
    setState(() {
      _isLoadingMore = true;
    });

    try {
      // 请求下一页
      final data = await NewsListApi.loadList(_currentPage + 1);

      print("加载更多数据成功");

      if (mounted) {
        setState(() {
          _newsList.addAll(data); // 追加数据
          _currentPage++;
          _isLoadingMore = false;
          // 如果返回的数据为空，说明没有更多了
          _hasMore = data.isNotEmpty;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingMore = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('文章列表'),
      ),
      body: _buildContemt(),
    );
  }

  Widget _buildContemt() {
    if (_newsList.isEmpty) {
      return _isLoading
          ? const Center(child: CircularProgressIndicator()) // 第一次进来的大Loading
          : const Center(child: Text('暂无数据'));
    }
    return RefreshIndicator(onRefresh: _initData, child: ListView.builder(
      controller: _scrollController,
      itemCount: _newsList.length + (_hasMore ? 1 : 0),

      itemBuilder: (context, index) {

        // 最后一个item 是加载更多
        if (index == _newsList.length) {
          return _isLoadingMore
              ? const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(child: CircularProgressIndicator()),
          )
              : const SizedBox(height: 20); // 底部留白
        }

        final news = _newsList[index];
        return ListTile(
          title: Text(news.title),
          subtitle: Text(news.author),
        );
      },
    ));
  }
}

