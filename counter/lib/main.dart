import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false, // Removes DEBUG banner
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  bool _isDarkMode = false;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _incrementCounterByFive() {
    setState(() {
      _counter += 5;
    });
  }

  void _toggleDarkMode() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Define colors based on dark mode
    Color backgroundColor = _isDarkMode ? Colors.grey[900]! : Colors.grey[50]!;
    Color appBarColor = _isDarkMode ? Colors.grey[800]! : Colors.grey[400]!;
    Color textColor = _isDarkMode ? Colors.white : Colors.black;
    Color buttonColor = _isDarkMode ? Colors.grey[700]! : Colors.white;
    Color boxColor = _isDarkMode ? Colors.grey[800]! : Colors.white;
    
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56.0),
        child: Container(
          decoration: BoxDecoration(
            color: appBarColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              widget.title,
              style: TextStyle(color: textColor),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Row(
                  children: [
                    Icon(
                      _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      color: textColor,
                    ),
                    Switch(
                      value: _isDarkMode,
                      onChanged: (value) => _toggleDarkMode(),
                      activeColor: Colors.deepPurple,
                      inactiveThumbColor: Colors.grey,
                      inactiveTrackColor: Colors.grey[300],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have pushed the button this many times:',
              style: TextStyle(color: textColor, fontSize: 20),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: boxColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: textColor,
                    ),
              ),
            ),
            const SizedBox(height: 40),
            Column(
              children: [
                Text(
                  'Increment By 1',
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(28),
                  color: buttonColor,
                  child: FloatingActionButton(
                    onPressed: _incrementCounter,
                    tooltip: 'Increment by 1',
                    backgroundColor: buttonColor,
                    elevation: 0,
                    child: Icon(Icons.add, color: textColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5), 
            Column(
              children: [
                const SizedBox(height: 8),
                Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(28),
                  color: buttonColor,
                  child: FloatingActionButton(
                    onPressed: _incrementCounterByFive,
                    tooltip: 'Increment by 5',
                    backgroundColor: buttonColor,
                    elevation: 0,
                    child: Text(
                      '+5',
                      style: TextStyle(color: textColor),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Increment By 5',
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
