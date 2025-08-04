import 'package:counter_providerprjct/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterProject extends StatefulWidget {
  

  @override
  State<CounterProject> createState() => _CounterExampleState();
  
}
 
class _CounterExampleState extends State<CounterProject>{
  @override
  Widget build(BuildContext context){
    final counterprovider = Provider.of<CounterProvider>(context);
    return Scaffold(

  appBar: AppBar(
    title: Text("Counter"),centerTitle: true,
  ),
        body: Column(
      children: [
        Text(
          '${counterprovider.count}',
          style: TextStyle(fontSize: 25, color: Colors.black),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          FloatingActionButton(
            onPressed: () {
              counterprovider.increment();
            },
            child: Text("+"),
          ), 
          SizedBox(
            width: 20,
          ), 
          FloatingActionButton(
            onPressed: () {
              counterprovider.decrement();
            },
            child: Text("-"),
          ), 
        ]), 
      ],
    ),
    );
  }
  }