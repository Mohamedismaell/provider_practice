import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/controllers/name_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider<NameController>(
            create: (_) => NameController(),
          ),
        ],
        child: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    print("Build");
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // const Text('You have pushed the button this many times:'),
            // Text('', style: Theme.of(context).textTheme.headlineMedium),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Selector<NameController, String?>(
                    selector: (context, controller) => controller.name,

                    builder: (context, String? value, child) => Text(
                      // _nameController.value.text,
                      value.toString(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.grey,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<NameController>().changeName(
                        _nameController.value.text,
                      );
                    },
                    child: Text("Save Name"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
