import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import '../theme/app_colors.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final supabase = Supabase.instance.client;

  final tituloController = TextEditingController();
  final descripcionController = TextEditingController();

  String categoria = "Healthy";
  String? archivoUrl;

  Future<void> subirArchivo() async {
    final result = await FilePicker.platform.pickFiles();

    if (result != null) {
      final file = result.files.first;

      final path =
          'archivos/${DateTime.now().millisecondsSinceEpoch}_${file.name}';

      await supabase.storage
          .from('tareas-archivos')
          .uploadBinary(path, file.bytes!);

      final url = supabase.storage
          .from('tareas-archivos')
          .getPublicUrl(path);

      setState(() {
        archivoUrl = url;
      });
    }
  }

  Future<void> guardarTarea() async {
    await supabase.from('tasks').insert({
      'titulo': tituloController.text,
      'descripcion': descripcionController.text,
      'categoria': categoria,
      'fecha': DateTime.now().toIso8601String(),
      'completada': false,
      'archivo_url': archivoUrl,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: Text("Adding Task"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: tituloController,
              decoration: InputDecoration(
                hintText: "Task Title",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: descripcionController,
              decoration: InputDecoration(
                hintText: "Description",
              ),
            ),

            SizedBox(height: 20),

            DropdownButton<String>(
              value: categoria,
              items: ["Healthy", "Design", "Job", "Education", "Sport"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  categoria = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: subirArchivo,
              child: Text("Subir archivo"),
            ),

            if (archivoUrl != null)
              Text(
                "Archivo cargado ✅",
                style: TextStyle(color: Colors.green),
              ),

            Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: guardarTarea,
              child: Text("Confirm Adding"),
            )
          ],
        ),
      ),
    );
  }
}