import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pointercounterapp/cubit/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  // Constructor --- CounterCubit
  CounterCubit() : super(CounterAIncrementState());

  int teamAPoints = 0;
  int teamBPoints = 0;

    void TeamIncrement({required String team, required int buttonNumber}) {
    if (team == 'A') {
      teamAPoints += buttonNumber;
      //output state--emit
      emit(CounterAIncrementState());
    } else {
      teamBPoints += buttonNumber;
      //output state--emit
      emit(CounterBIncrementState());
    }
  }

  // Reset points for both teams
  void resetPoints() {
    teamAPoints = 0;
    teamBPoints = 0;
    emit(CounterResetState());
  }
}
