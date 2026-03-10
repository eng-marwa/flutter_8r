import 'package:flutter_8r/logic/counter_events.dart';
import 'package:flutter_8r/logic/counter_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// class CounterBloc extends Bloc<CounterEvents, int> {
//   CounterBloc() : super(0) {
//     on<Increment>((event, emit) => emit(state + 1));
//     on<Decrement>((event, emit) => state > 0 ? emit(state + 1) : emit(0));
//     on<Reset>((event, emit) => emit(0));
//   }
// }

class CounterBloc extends Bloc<CounterEvents, CounterStates> {
  CounterBloc() : super(CounterStates(0)) {
    on<Increment>((event, emit) => emit(CounterStates(state.count + 2)));
    on<Decrement>(
      (event, emit) => state.count > 0
          ? emit(CounterStates(state.count - 1))
          : emit(CounterStates(0)),
    );
    on<Reset>((event, emit) => emit(CounterStates(0)));
  }
}
