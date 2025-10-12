import 'package:basketball_points_counter/cubits/counter_state.dart';
import 'package:bloc/bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(TeamAIncrement());

  int teamAPoints = 0;
  int teamBPoints = 0;

  void increasePoints({required String team, required int points}) {
    if (team == 'A') {
      teamAPoints += points;
      emit(TeamAIncrement());
    } else {
      teamBPoints += points;
      emit(TeamBIncrement());
    }
  }

  void restPoints() {
    teamAPoints = teamBPoints = 0;
    emit(Rest());
  }
}
