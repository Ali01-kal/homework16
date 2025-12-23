import 'package:lesson16_flutter/local/shared_storage.dart';

class CounterController {
  CounterController()
  :_sharedStorage = SharedStorage();
  final SharedStorage _sharedStorage;

  late int counter = getCounter();

  void increment(){
    counter++;
    setCounter(counter);
  }

  void decrement() {
    counter--;
    setCounter(counter);
  }

  int getCounter() {
    return _sharedStorage.getInt("counter");
  }

  void setCounter(int value) {
    return _sharedStorage.setInt("counter", value);
  }
}