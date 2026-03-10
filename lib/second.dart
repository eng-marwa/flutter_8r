import 'package:flutter/material.dart';
import 'package:flutter_8r/logic/counter_bloc.dart';
import 'package:flutter_8r/logic/counter_events.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Second extends StatelessWidget {
  const Second({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('You have this buttons many times'),
            // BlocBuilder<CounterBloc, int>(
            //   builder: (context, state) => Text(
            //     '$state',
            //     style: Theme.of(context).textTheme.headlineMedium,
            //   ),
            // ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: .spaceEvenly,
        children: [
          FloatingActionButton(
            heroTag: 'btnDecrement',
            onPressed: () => context.read<CounterBloc>().add(Decrement()),
            child: Text('Decrement'),
          ),
          FloatingActionButton(
            heroTag: 'btnRest',
            onPressed: () => context.read<CounterBloc>().add(Reset()),
            child: Text('Rest'),
          ),
          FloatingActionButton(
            heroTag: 'btnIncrement',
            onPressed: () => context.read<CounterBloc>().add(Increment()),
            child: Text('Increment'),
          ),
        ],
      ),
    );
  }
}
