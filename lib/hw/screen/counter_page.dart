import 'package:flutter/material.dart';
import 'package:lesson16_flutter/hw/model/counter_model.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  CounterModel counterModel = CounterModel();

  @override
  void initState() {
    super.initState();
    loadCounterAsync();
 }

  void loadCounterAsync() async {
    await counterModel.loadCounter();
    setState(() {}); 
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Counter Page",
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
               'San: ${counterModel.counter}',
               style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {
              setState(() {
                counterModel.increment();
              });
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: Text("increment",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
          ],
        ),
      ),
    );
  }
}