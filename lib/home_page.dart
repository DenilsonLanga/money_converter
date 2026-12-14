import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  const HomePage({ super.key });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var toggle = false;
   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(title: const Text('Home'),),
           body: Center(
            child: Column(
              children: [
                Switch(
                  value: toggle, 
                  onChanged: (ison){
                    setState(() {
                      toggle = ison;
                    });
                  })
              ],
            ),
           ),
       );
  }
}