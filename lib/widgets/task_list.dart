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
            return TaskTile(
              isChecked: taskData.tasks[index].isDone,
              taskTitle: taskData.tasks[index].name,
            CheckboxCallback: (checkboxState) {
              // setState(() {
              //   Provider.of<TaskData>(context, listen: false).tasks[index].toggleDone();
              // });
            },
          );
        },
        itemCount: taskData.taskCount
      );
      },
    );
  }
}
