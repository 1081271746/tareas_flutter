import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import '../widgets/task_item.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final supabase = Supabase.instance.client;

  List<Task> tareas = [];

  @override
  void initState() {
    super.initState();
    cargarTareas();
  }

  Future<void> cargarTareas() async {
    final data = await supabase.from('tasks').select();

    setState(() {
      tareas = data.map<Task>((item) {
        return Task.fromMap(item);
      }).toList();
    });
  }

  Future<void> actualizarEstado(Task tarea) async {
    final nuevoEstado = !tarea.completada;

    await supabase
        .from('tasks')
        .update({'completada': nuevoEstado})
        .eq('id', tarea.id);

    setState(() {
      tarea.completada = nuevoEstado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text("Today Tasks"),
                    SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: tareas.isEmpty
                          ? 0
                          : tareas.where((t) => t.completada).length / tareas.length,
                      color: AppColors.primary,
                      backgroundColor: AppColors.lightGreen,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: tareas.length,
                  itemBuilder: (context, index) {
                    return TaskItem(
                      task: tareas[index],
                      onChanged: () => actualizarEstado(tareas[index]),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTaskScreen()),
          );

          await cargarTareas();
        },
      ),
    );
  }
}