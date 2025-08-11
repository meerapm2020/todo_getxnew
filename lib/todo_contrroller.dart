import 'package:get/get.dart';

class TodoController extends GetxController {
  RxList taskList = [].obs;

  void addTask(String task) {
    taskList.add({'task': task, 'isDone': false});
    print(taskList);
  }

  void toggleTask(int index) {
    taskList[index]['isDone'] = !taskList[index]['isDone'];
  }

  void deleteTask(int index) {
    taskList.removeAt(index);
  }
}
