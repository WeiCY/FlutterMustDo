import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TodoItem {
  String item;
  bool isDone;

  TodoItem({required this.item, this.isDone = false});

  Map<String, dynamic> toMap() {
    return {
      'item': item,
      'isDone': isDone,
    };
  }

  factory TodoItem.fromMap(Map<String, dynamic> map) {
    return TodoItem(
      item: map['item'],
      isDone: map['isDone'] ?? false,
    );
  }
}

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _ToDoPageState();
}

class _ToDoPageState extends State<ToDoPage> {

  List<TodoItem> _todoItems = [];

  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTodoItems();
  }

  Future<void> _loadTodoItems() async {
    final prefs = await SharedPreferences.getInstance();
    final todoItemsJson = prefs.getString('todolist');
    if (todoItemsJson != null) {
      final List<dynamic> decodeList = jsonDecode(todoItemsJson);

      final List<TodoItem> todoItems = decodeList.map((e) => TodoItem.fromMap(e)).toList();
      setState(() {
        _todoItems = todoItems;
      });
    }  
  }

  Future<void> _saveTodoItems() async {
    final prefs = await SharedPreferences.getInstance();
    final todoItemsJson = jsonEncode(_todoItems.map((e) => e.toMap()).toList());
    await prefs.setString('todolist', todoItemsJson);
  }


  void _showAddTodoDialog(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('添加待办实现'),
        content: TextField(controller: _textEditingController,decoration: InputDecoration(hintText: '请输入待办事项'),autofocus: true,),
        actions: [
          TextButton(onPressed: _addTodoItem, child: Text('添加'))
        ],
      );
    });
  }
  void _addTodoItem() {
    if (_textEditingController.text.isNotEmpty) {
      setState(() {
        _todoItems.add(TodoItem(item: _textEditingController.text));
      });
      _textEditingController.clear();
      _saveTodoItems();
      Navigator.of(context).pop();
    }
  }

  void _showRemoveTodoDialog(int index) {
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('确认删除待办事项吗？'),
        actions: [
          TextButton(onPressed: ()=>_removeTodoItem(index), child: Text('删除')),
        ],
      );
    });
  }
  void _removeTodoItem(int index){
    setState(() {
      _todoItems.removeAt(index);
    });
    _saveTodoItems();
    Navigator.of(context).pop();

  }

  void _toggleTodoItem(int index) {
    setState(() {
      _todoItems[index].isDone = !_todoItems[index].isDone;
    });
    _saveTodoItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("待办事项升级版"),
      ),
      body: _todoItems.isEmpty ? Center(
        child: Text("暂无待办事项"),
      ) : ListView.builder(itemBuilder: (context, index) {
        return ListTile(
          leading: Checkbox(
            value: _todoItems[index].isDone,
            onChanged: (value) => _toggleTodoItem(index),
          ),
          title: Text(_todoItems[index].item, style: TextStyle(decoration: _todoItems[index].isDone ? TextDecoration.lineThrough :null),),
          trailing: IconButton(onPressed: ()=>_showRemoveTodoDialog(index), icon: Icon(Icons.delete)),
        );
      }, itemCount: _todoItems.length),

      floatingActionButton: FloatingActionButton(onPressed: _showAddTodoDialog, child: Icon(Icons.add),),
    );
  }
}
