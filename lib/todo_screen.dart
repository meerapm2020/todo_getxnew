import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_getxnew/todo_contrroller.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController taskController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final TodoController t = Get.put(TodoController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo App"),
        backgroundColor: Colors.blue,
      ),
      body: t.taskList.isEmpty
          ? Center(child: Text("No tasks added yet"))
          : ListView.builder(
              itemCount: t.taskList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                      value: t.taskList[index]['isDone'],
                      onChanged: (value) {
                        t.toggleTask(index);
                      }),
                  title: Obx(() => Text(t.taskList[index]['task'],
                      style: TextStyle(
                          decoration: t.taskList[index]['isDone']
                              ? TextDecoration.lineThrough
                              : TextDecoration.none))),
                  trailing: IconButton(
                      onPressed: () {
                        t.deleteTask(index);
                      },
                      icon: Icon(Icons.delete)),
                );
              }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        TextField(
                          controller: taskController,
                          decoration:
                              InputDecoration(border: OutlineInputBorder()),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  if (taskController.text.isNotEmpty) {
                                    t.addTask(taskController.text);
                                  }
                                },
                                child: Text("Add")),
                            SizedBox(width: 10),
                            ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("Cancel")),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              });
        },
        child: Text("+"),
      ),
    );
  }
}
