import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pointercounterapp/cubit/counter_cubit.dart';
import 'package:pointercounterapp/cubit/counter_state.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterCubit, CounterState>(
        builder: (context, state) {
          return Scaffold(
            // AppBar
            appBar: AppBar(
              toolbarHeight: 60,
              backgroundColor: const Color(0xFF71BBB2),

              centerTitle: true,
              title: const Text(
                'Points Counter',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: Padding(
              padding:
                  const EdgeInsets.only(top: 40.0),
              child: Column(
                children: [
                  // Teams Row
                  Expanded(
                    child: Row(
                      children: [
                        // Team A Column
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Team A',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              // Counter
                              Text(
                                '${BlocProvider.of<CounterCubit>(context).teamAPoints}', // Initial value
                                style: const TextStyle(
                                  fontSize: 190,
                                ),
                              ),
                              // Add 1 Point Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'A', buttonNumber: 1);
                                },
                                child: const Text(
                                  'Add 1 Point',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Add 2 Points Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'A', buttonNumber: 2);
                                },
                                child: const Text(
                                  'Add 2 Points',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Add 3 Points Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'A', buttonNumber: 3);
                                },
                                child: const Text(
                                  'Add 3 Points',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                        // Divider between teams
                        const SizedBox(
                          height: 400,
                          child: VerticalDivider(
                            color: Colors.grey,
                            thickness: 1,
                            width: 10,
                          ),
                        ),
                        // Team B Column
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Team B',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '${BlocProvider.of<CounterCubit>(context).teamBPoints}',
                                style: const TextStyle(
                                  fontSize: 190,
                                ),
                              ),
                              // Add 1 Point Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'B', buttonNumber: 1);
                                },
                                child: const Text(
                                  'Add 1 Point',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Add 2 Points Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'B', buttonNumber: 2);
                                },
                                child: const Text(
                                  'Add 2 Points',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Add 3 Points Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF71BBB2), // Updated color
                                  minimumSize: const Size(150, 50),
                                ),
                                onPressed: () {
                                  BlocProvider.of<CounterCubit>(context)
                                      .TeamIncrement(
                                          team: 'B', buttonNumber: 3);
                                },
                                child: const Text(
                                  'Add 3 Points',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.black),
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Reset Button in the middle bottom
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(8),
                          backgroundColor:
                              const Color(0xFF71BBB2), // Updated color
                          minimumSize: const Size(150, 50),
                        ),
                        onPressed: () {
                          BlocProvider.of<CounterCubit>(context).resetPoints();
                        },
                        child: const Text(
                          'Reset',
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        listener: (context, state) {});
  }
}
