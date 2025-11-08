import 'package:flutter/material.dart';


class MySecondPage extends StatefulWidget {
  const MySecondPage({super.key, this.title = "SecondScreen"});

  final String title;

  @override
  State<MySecondPage> createState() => _MySecondPageState();
}

class _MySecondPageState extends State<MySecondPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size deviceSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Second world . . . ",
              style: TextStyle(fontSize: 22, color: Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }
}
