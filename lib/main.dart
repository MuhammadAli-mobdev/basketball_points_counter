import 'package:flutter/material.dart';

void main() {
  runApp(BasketballPointsCounter());
}

class BasketballPointsCounter extends StatefulWidget {
  const BasketballPointsCounter({super.key});

  @override
  State<BasketballPointsCounter> createState() =>
      _BasketballPointsCounterState();
}

class _BasketballPointsCounterState extends State<BasketballPointsCounter> {
  int teamAPoints = 0;
  int teamBPoints = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Basketball Points Counter')),
          backgroundColor: Colors.orange,
        ),

        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('images/basketball.jpg', fit: BoxFit.cover),
            ),

            Column(
              children: [
                Spacer(flex: 1),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          'Team A',
                          style: TextStyle(fontSize: 44, color: Colors.white),
                        ),
                        Text(
                          '$teamAPoints',
                          style: TextStyle(fontSize: 140, color: Colors.white),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamAPoints++;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 1 Point',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamAPoints += 2;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 2 Points',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamAPoints += 3;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 3 Points',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 400, width: 50, child: VerticalDivider()),
                    Column(
                      children: [
                        Text(
                          'Team B',
                          style: TextStyle(fontSize: 44, color: Colors.white),
                        ),
                        Text(
                          '$teamBPoints',
                          style: TextStyle(fontSize: 140, color: Colors.white),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamBPoints++;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 1 Point',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamBPoints += 2;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 2 Points',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              teamBPoints += 3;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(140, 45),
                          ),
                          child: Text(
                            'Add 3 Points',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(flex: 1),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamAPoints = 0;
                      teamBPoints = 0;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    fixedSize: Size(140, 45),
                  ),
                  child: Text('Reset', style: TextStyle(fontSize: 16)),
                ),
                Spacer(flex: 2),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
