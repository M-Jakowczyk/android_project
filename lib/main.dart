import 'package:flutter/material.dart';
import 'package:mj_project/secondScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Moja Appka'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  bool isPressed = false;
  int quarterTurns = 0;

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
              "Hello world . . . ",
              style: TextStyle(fontSize: 22, color: Colors.blueGrey),
            ),
            Text("Text "),
            Container(
              color: Colors.amber[100],
              width: deviceSize.width * 0.5,
              height: 200,
              alignment: Alignment.center,
              child: Text("[ Container ]"),
            ),
            Container(
              color: Colors.deepOrangeAccent,
              width: deviceSize.width * 0.4,
              child: Text("tttttt"),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                RotatedBox(
                  quarterTurns: (!isPressed) ? quarterTurns+=1 : quarterTurns+=1,
                  child: Icon(
                    Icons.wallet_giftcard,
                    size: 100,
                    color: (isPressed) ? Colors.red[200] : Colors.green[200],
                  ),
                ),
                Column(
                  children: [
                    MaterialButton(
                      onPressed: () {
                        print("Tappnięto przycisk1");
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                MySecondPage(),
                          ),
                        );
                      },
                      minWidth: 0,
                      padding: EdgeInsets.zero,
                      child: Icon(
                        Icons.key_rounded,
                        size: 50,
                        color: Colors.green[200],
                      ),
                    ),
                    MaterialButton(
                      onPressed: () {
                        setState(() {
                          isPressed = !isPressed ? true : false;
                        });
                        print("Przycinięto przycisk 2");
                      },
                      padding: EdgeInsets.zero,
                      // minWidth: 0,
                      child: Icon(
                        Icons.key_rounded,
                        size: 50,
                        color: Colors.green[200],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
