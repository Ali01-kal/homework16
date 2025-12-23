import 'dart:developer';
import 'package:lesson16_flutter/main.dart';

class SharedStorage {
  SharedStorage. _();
  static final SharedStorage _instance = SharedStorage._();


  factory SharedStorage() {
    return _instance;
  } 

  int getInt(String key){

    log("Get int: ${sharedPreferences.getInt(key)}");
    return sharedPreferences.getInt(key) ?? 0;
  }

  void setInt(String key,int value) {
    log("'Key: ' $key, 'value:' $value");
    sharedPreferences.setInt(key, value);
  }

  bool getBool(String key) {
    return sharedPreferences.getBool(key)?? false;
  }

  void setBool(String key, bool value){
    sharedPreferences.setBool(key, value);
  }
}