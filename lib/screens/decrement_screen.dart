import 'package:lesson16_flutter/controller/counter_controller.dart';
import 'package:flutter/material.dart';


class DecrementScreen extends StatefulWidget {
  const DecrementScreen({super.key,required this.counterController});

  final CounterController counterController;

  @override
  State<DecrementScreen> createState() => _DecrementScreenState();
}

class _DecrementScreenState extends State<DecrementScreen> {
  late final CounterController _counterController;
  late int _counter;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _counterController = CounterController();
    _counter = _counterController.getCounter();
  }

  void _decrementCounter() {
    _counter--;

    _counterController.setCounter(_counter);
    setState(() {});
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
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _decrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.remove),
      ),
    );
  }
}
