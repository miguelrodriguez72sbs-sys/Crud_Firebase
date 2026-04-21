import 'package:flutter/material.dart';
import 'package:crud_firebase/services/firebase_service.dart';

class EditNamePage extends StatefulWidget {
  const EditNamePage({super.key});

  @override
  State<EditNamePage> createState() => _EditNamePageState();
}

class _EditNamePageState extends State<EditNamePage> {
  TextEditingController nameController = TextEditingController(text: "");
  late Map arguments;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    arguments = ModalRoute.of(context)!.settings.arguments as Map;
    nameController.text = arguments['name'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit name')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Ingrese la modificacion',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                await updatePeople(arguments['uid'], nameController.text);
                Navigator.pop(context);
              },
              child: const Text("Actualizar"),
            ),
          ],
        ),
      ),
    );
  }
}
