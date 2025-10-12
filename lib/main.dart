import 'package:basketball_points_counter/cubits/counter_cubit.dart';
import 'package:basketball_points_counter/cubits/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(BasketballPointsCounter());
}

class BasketballPointsCounter extends StatelessWidget {
  const BasketballPointsCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(
                title: Center(child: Text('Basketball Points Counter')),
                backgroundColor: Colors.orange,
              ),

              body: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'images/basketball.jpg',
                      fit: BoxFit.cover,
                    ),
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
                                style: TextStyle(
                                  fontSize: 44,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '${context.read<CounterCubit>().teamAPoints}',
                                style: TextStyle(
                                  fontSize: 140,
                                  color: Colors.white,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'A',
                                    points: 1,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 1 Point',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'A',
                                    points: 2,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 2 Points',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'A',
                                    points: 3,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 3 Points',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 400,
                            width: 50,
                            child: VerticalDivider(),
                          ),
                          Column(
                            children: [
                              Text(
                                'Team B',
                                style: TextStyle(
                                  fontSize: 44,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '${context.read<CounterCubit>().teamBPoints}',
                                style: TextStyle(
                                  fontSize: 140,
                                  color: Colors.white,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'B',
                                    points: 1,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 1 Point',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'B',
                                    points: 2,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 2 Points',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<CounterCubit>().increasePoints(
                                    team: 'B',
                                    points: 3,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  fixedSize: Size(140, 45),
                                ),
                                child: Text(
                                  'Add 3 Points',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(flex: 1),
                      ElevatedButton(
                        onPressed: () {
                          context.read<CounterCubit>().restPoints();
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
            );
          },
        ),
      ),
    );
  }
}
