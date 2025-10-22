import 'package:flutter/material.dart';

void main() => runApp(PointsCounter());

// ignore: must_be_immutable
class PointsCounter extends StatefulWidget {
  const PointsCounter({super.key});

  @override
  State<PointsCounter> createState() => _MyAppState();
}

class _MyAppState extends State<PointsCounter> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      home: GradientHomePage(),
    );
  }
}

// ignore: must_be_immutable
class GradientHomePage extends StatefulWidget {
  const GradientHomePage({super.key});

  @override
  State<GradientHomePage> createState() => _GradientHomePageState();
}

class _GradientHomePageState extends State<GradientHomePage> {
  int teamsApoints = 0;

  int teamsBpoints = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 166, 7, 230),
            Color.fromARGB(255, 8, 104, 214),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            'Points Counter',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      'Team A',
                      style: TextStyle(
                        color: Colors.lightBlueAccent,
                        fontSize: 50,
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      '$teamsApoints',
                      style: TextStyle(
                        color: Colors.lightBlueAccent,
                        fontSize: 120,
                      ),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsApoints++;
                        });
                      },
                      child: Text('Add 1 Point'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsApoints += 2;
                        });
                      },
                      child: Text('Add 2 Point'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsApoints += 3;
                        });
                      },
                      child: Text('Add 3 Point'),
                    ),
                  ],
                ),

                SizedBox(
                  height: 450,
                  child: VerticalDivider(
                    thickness: 3,
                    color: Colors.lightBlueAccent,
                  ),
                ),

                Column(
                  children: [
                    Text(
                      'Team B',
                      style: TextStyle(
                        color: Colors.lightBlueAccent,
                        fontSize: 50,
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      '$teamsBpoints',
                      style: TextStyle(
                        color: Colors.lightBlueAccent,
                        fontSize: 120,
                      ),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsBpoints++;
                        });
                      },
                      child: Text('Add 1 Point'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsBpoints += 2;
                        });
                      },
                      child: Text('Add 2 Point'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Color.fromARGB(218, 167, 7, 230),
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          teamsBpoints += 3;
                        });
                      },
                      child: Text('Add 3 Point'),
                    ),
                  ],
                ),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(218, 167, 7, 230),
                foregroundColor: Colors.lightBlue,
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                setState(() {
                  teamsApoints = 0;
                  teamsBpoints = 0;
                });
              },
              child: Text('Reset', style: TextStyle(fontSize: 35)),
            ),
          ],
        ),
      ),
    );
  }
}
