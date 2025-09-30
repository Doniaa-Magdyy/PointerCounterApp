import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pointercounterapp/cubit/counter_cubit.dart';
import 'package:pointercounterapp/screens/home_page_screen.dart';

void main() {
  runApp(PointsCounter());
}

class PointsCounter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomePage()),
    );
  }
}
