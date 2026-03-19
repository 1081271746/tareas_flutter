
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../theme/app_colors.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onChanged;

  const TaskItem({
    required this.task,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Checkbox(
            value: task.completada,
            activeColor: AppColors.primary,
            onChanged: (_) => onChanged(),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.titulo),
                if (task.archivoUrl != null)
                  Text(
                    "📎 Archivo adjunto",
                    style: TextStyle(color: Colors.blue, fontSize: 12),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}