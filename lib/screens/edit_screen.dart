import 'package:flutter/material.dart';
import 'package:task_day2/model/task_model.dart';
import 'package:task_day2/services/hive_service.dart';

class EditTaskDialog extends StatefulWidget {
  final TaskModel task;

  const EditTaskDialog({super.key, required this.task});

  @override
  State<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<EditTaskDialog> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  DateTime date = DateTime.now();

  @override
  void initState() {
    super.initState();

    titleController.text = widget.task.title;
    descriptionController.text = widget.task.description;

    date = widget.task.dueDate;

    dateController.text = "${date.day}/${date.month}/${date.year}";
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    super.dispose();
  }

  void pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        date = pickedDate;
        dateController.text = "${date.day}/${date.month}/${date.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Edit Task"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(labelText: "Title"),
          ),

          SizedBox(height: 10),

          TextField(
            controller: descriptionController,
            decoration: InputDecoration(labelText: "Description"),
          ),

          SizedBox(height: 10),

          TextField(
            controller: dateController,
            readOnly: true,
            onTap: pickDate,
            decoration: InputDecoration(
              labelText: "Due Date",
              suffixIcon: IconButton(
                icon: Icon(Icons.calendar_today),
                onPressed: pickDate,
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),

        ElevatedButton(
          onPressed: () {
            if (titleController.text.trim().isEmpty) {
              return;
            }

            widget.task.title = titleController.text;
            widget.task.description = descriptionController.text;
            widget.task.dueDate = date;

            HiveService.updateTask(widget.task);

            Navigator.pop(context);
          },
          child: Text("Save"),
        ),
      ],
    );
  }
}
