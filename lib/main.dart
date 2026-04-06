import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart'; // ✅ tambahan
import 'basic_widget/text_widget.dart';
import 'basic_widget/image_widget.dart';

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
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() => _counter--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Counter
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 30),
            ),

            const SizedBox(height: 20),


            const SizedBox(height: 20),

            // Cupertino Button
            CupertinoButton(
              child: const Text("Klik Disini"),
              onPressed: () {},
            ),

            const SizedBox(height: 20),

            const CupertinoActivityIndicator(),
          ],
        ),
      ),

      // Floating button (opsional)
      floatingActionButton: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          onPressed: _incrementCounter,
          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          onPressed: _decrementCounter,
          child: const Icon(Icons.remove),
          ),
      ]
    ),
    );
  }
  
}