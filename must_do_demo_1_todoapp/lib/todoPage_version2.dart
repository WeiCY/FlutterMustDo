import 'package:flutter/material.dart';

class TodoItem {
  String item;
  bool isDone;

  TodoItem({required this.item, this.isDone = false});
}

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _ToDoPageState();
}

class _ToDoPageState extends State<ToDoPage> {

  final List<TodoItem> _todoItems = [];

  TextEditingController _textEditingController = TextEditingController();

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
    Navigator.of(context).pop();

  }

  void _toggleTodoItem(int index) {
    setState(() {
      _todoItems[index].isDone = !_todoItems[index].isDone;
    });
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
