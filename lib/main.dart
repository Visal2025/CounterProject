import 'package:counter_providerprjct/counter.dart';
import 'package:counter_providerprjct/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
      @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(

    create: (context) => CounterProvider(),
      child: MaterialApp(
        home: CounterProject(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}