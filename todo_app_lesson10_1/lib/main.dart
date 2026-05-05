// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:todo_app_lesson10_1/widgets/counter.dart';
import 'package:todo_app_lesson10_1/widgets/todo-card.dart';
import 'package:todo_app_lesson10_1/database/database_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);//constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoApp(),
    );
  }
}

class TodoApp extends StatefulWidget {
  const TodoApp({Key? key}) : super(key: key);//constructor

  @override
  State<TodoApp> createState() => _TodoAppState();   //class
}

class _TodoAppState extends State<TodoApp> {
  List<Task> allTasks = [];

  final myController = TextEditingController(); //TextField

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final tasks = await DatabaseHelper.instance.getAllTasks();

    setState(() {
      allTasks = tasks;
    });
  }

  Future<void> delete(int clickedTask) async {
    final taskId = allTasks[clickedTask].id;

    if (taskId != null) {
      await DatabaseHelper.instance.deleteTask(taskId);
      await loadTasks();
    }
  }

  Future<void> deleteAll() async {
    await DatabaseHelper.instance.deleteAllTasks();
    await loadTasks();
  }

  Future<void> changeStatus(int taskIndex) async {
    final task = allTasks[taskIndex];

    task.status = !task.status;

    await DatabaseHelper.instance.updateTask(task);
    await loadTasks();
  }

  Future<void> addnewtask() async {
    if (myController.text.trim().isEmpty) {
      return;
    }

    final newTask = Task(
      title: myController.text.trim(),
      status: false,
    );

    await DatabaseHelper.instance.insertTask(newTask);

    myController.clear();

    await loadTasks();
  }

  int calculateCompletedTasks() {
    int completedTasks = 0;

    for (var item in allTasks) {
      if (item.status) {
        completedTasks++;
      }
    }

    return completedTasks;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Container(
                  padding: EdgeInsets.all(22),
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        controller: myController,
                        maxLength: 20,
                        decoration: InputDecoration(
                          hintText: "Add new Task",
                        ),
                      ),
                      SizedBox(
                        height: 22,
                      ),
                      TextButton(
                        onPressed: () async {
                          await addnewtask();
                          Navigator.pop(context);
                        },
                        child: Text(
                          "ADD",
                          style: TextStyle(fontSize: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.redAccent,
      ),
      backgroundColor: Color.fromRGBO(58, 66, 86, 0.7),
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              await deleteAll();
            },
            icon: Icon(Icons.delete_forever),
            iconSize: 37,
            color: Color.fromARGB(255, 255, 188, 214),
          ),
        ],
        elevation: 0,
        backgroundColor: Color.fromRGBO(58, 66, 86, 1),
        title: Text(
          "TO DO APP",
          style: TextStyle(
            fontSize: 33,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Counter(
              allTodos: allTasks.length,
              allCompleted: calculateCompletedTasks(),
            ),
            Container(
              margin: EdgeInsets.only(top: 22),
              height: 550,
              color: Color.fromARGB(255, 55, 63, 82),
              child: ListView.builder(
                itemCount: allTasks.length,
                itemBuilder: (BuildContext context, int index) {
                  return Todecard(
                    vartitle: allTasks[index].title,
                    doneORnot: allTasks[index].status,
                    changeStatus: changeStatus,
                    index: index,
                    delete: delete,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}