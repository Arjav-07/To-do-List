import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
   final bool isChecked;
   final String taskTitle;
   final Function onLongPressCallback;
   final ValueChanged<bool?> CheckboxCallback;

  TaskTile({required this.isChecked, required this.taskTitle, required this.CheckboxCallback, required this.onLongPressCallback});

  

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onLongPress: () {
        onLongPressCallback();
      },
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration:
              isChecked ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      trailing: Checkbox(
      activeColor: Colors.lightBlueAccent,
      value: isChecked,
      onChanged: CheckboxCallback,
      // onChanged: toggleCheckboxState;
      // },
    ),   
    );
  }
}

// (bool? checkboxState) {
//           setState(() {
//             isChecked = checkboxState ?? false;
//           });
//         },

