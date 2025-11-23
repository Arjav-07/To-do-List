import 'package:flutter/material.dart';
import 'package:todey_list/model/task_data.dart';
import 'package:todey_list/widgets/task_tile.dart';
import 'package:provider/provider.dart';

class TaskList extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskData, child) {
        return ListView.builder(
          itemBuilder: (context, index) {
            final task = taskData.tasks[index];
            return TaskTile(
              isChecked: task.isDone,
              taskTitle: task.name,
            CheckboxCallback: (checkboxState) {
              taskData.updateTask(task);
            },
            onLongPressCallback: () {
              taskData.deleteTask(task);
            },
          );
        },
        itemCount: taskData.taskCount
      );
      },
    );
  }
}
