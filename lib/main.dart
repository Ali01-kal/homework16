import 'package:flutter/material.dart';
import 'package:lesson16_flutter/controller/counter_controller.dart';
import 'package:lesson16_flutter/local/shared_storage.dart';
import 'package:lesson16_flutter/screens/decrement_screen.dart';
import 'package:lesson16_flutter/screens/increment_screen.dart';
import 'package:lesson16_flutter/screens/on_boarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
late final SharedPreferences sharedPreferences;
late final SharedStorage sharedStorage;
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  sharedStorage = SharedStorage();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final SharedStorage sharedStorage = SharedStorage();
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: sharedStorage.getBool("isOnBoardingShow")? "/increment" : "/onBoarding",
      routes: {
        "/increment": (context) => const IncrementScreen(),
        "/decrement": (context) {
          final controller = 
                  ModalRoute.of(context)!.settings.arguments as CounterController;
          return DecrementScreen(
            counterController: controller,
          );
        },
        "/onBoarding": (context) => onBoarding(),
      },
    );
  }
}

