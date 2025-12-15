import 'package:classrom/self_learning/B2TodoList/carBody.dart';
import 'package:classrom/self_learning/B2TodoList/card_model_buttom.dart';
import 'package:classrom/self_learning/modal/items.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<DataItems> items = [];

  void _handelAddTask(String name) {
    final newItem = DataItems(id: DateTime.now().toString(), name: name);
    setState(() {
      items.add(newItem);
    });
  }

  void _handelDeleteTask(String id) {
    setState(() {
      items.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    print('rebul');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'ToDoList',
          style: TextStyle(
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: items
              .map(
                (item) => cardBody(item: item, handelDelete: _handelDeleteTask),
              )
              .toList(),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return ModalButtom(addTask: _handelAddTask);
            },
          );
        },
        shape: CircleBorder(),
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, size: 40, color: Colors.white),
      ),
    );
  }
}
