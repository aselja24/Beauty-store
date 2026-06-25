import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class MyHomeController extends StatefulWidget {
  const MyHomeController({super.key});

  @override
  State<MyHomeController> createState() => _MyHomeControllerState();
}

class _MyHomeControllerState extends State<MyHomeController> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = 'Initial name';
// Добавить прослушиватель для обновлений в реальном времени
    _nameController.addListener(_printLatestValue);
  }

  void _printLatestValue() {
    print(' Text field value: ${_nameController.text}');
  }

  @override
  void dispose() {
  // Очищаем контроллер после удаления виджета
    _nameController. dispose() ;
    super. dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextEditingController Exampler')),
      body: Padding(padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Enter your name'),
          ),
          ElevatedButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        content: Text('You entered: ${_nameController.text}'),
                      );
                    },
                );
              },
              child: const Text('Show Entered'),
          ),
        ],
      ),
      ),
    );
  }
}
