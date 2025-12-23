import 'package:lesson16_flutter/controller/counter_controller.dart';
import 'package:flutter/material.dart';


class IncrementScreen extends StatefulWidget {
  const IncrementScreen({super.key,});

  @override
  State<IncrementScreen> createState() => _IncrementScreenState();
}

class _IncrementScreenState extends State<IncrementScreen> {
  late final CounterController _counterController;

  @override
  void initState() {
    super.initState();
    _counterController= CounterController();
  }


  void _incrementCounter() {
    _counterController.increment();
    setState(() {
      
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:',),
            Text(
              '${_counterController.counter}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            TextButton(onPressed: () => Navigator.pushNamed(context, "/decrement",arguments:_counterController ), child: Text("Decrement Screen")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
