import 'package:flutter/material.dart';

void main() {
  runApp(const AppBarApp());
}

class AppBarApp extends StatelessWidget {
  const AppBarApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    // #1 Root Settings: Ito ang pundasyon ng app ko na kung saan makikita ang pangalan ng app at kulay.
    title: 'Flutter App!!',
    theme: ThemeData(
      colorSchemeSeed: Colors.indigo,
      useMaterial3: true,
      brightness: Brightness.light,
    ),
    darkTheme: ThemeData(
      colorSchemeSeed: Colors.blue,
      useMaterial3: true,
      brightness: Brightness.dark,
    ),
    home: const MyHomePage(title: 'Flutter Example App'),
    debugShowCheckedModeBanner: false,
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    // #2 Page template: Ito ang part ng program ko na Implements ang mga magiging Visual layout ng app ko.
    appBar: AppBar(
      // #3  Top bar: Ito ang Title bar na makikita sa Itaas ng app ko at nagbibigay ng posisyon para sa  title, actions, navigation icons, at iba pang widgets.
      title: Text(widget.title),
    ),
    body: Center(
      // #7  Center: Ito ang nagbibigay ng position ng widget sa loob ng child naka center.
      child: Container(
        // #8 Container: Ito ang lagyan ng isang child at nagdadala ng pag styling na may kasamang paglalayout sa program.
        margin: const EdgeInsets.all(10.0),
        color: Colors.amber[600],
        width: 48.0,
        height: 48.0,
        child: Column(
          // #6 Column: Ito ang ginagamit sa  pag arrange ng child nang patayo mula itataas pababa.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              // #5 Row: Ito ang gingamit sa pag arrange ng child nang pahiga mula kaliwa pakanan.
              children: [
                // ➡️ Left to right
                Icon(Icons.star),
                Text('4.5'),
                Icon(Icons.circle),
              ],
            ),
            const Text(
              'Flutter',
            ), // #4 Ito ang mag display ng single text line at dito rin pwede baguhin ang text styling.
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: _incrementCounter,
      tooltip: 'Increment',
      child: const Icon(Icons.add),
    ),
  );
}
