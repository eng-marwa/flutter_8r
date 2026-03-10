import 'package:flutter/material.dart';
import 'package:flutter_8r/logic/counter_bloc.dart';
import 'package:flutter_8r/logic/counter_events.dart';
import 'package:flutter_8r/logic/counter_states.dart';
import 'package:flutter_8r/second.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return
    // BlocListener<CounterBloc, int>(
    // listener: (context, state) {
    //   if (state == 5) {
    //     ScaffoldMessenger.of(
    //       context,
    //     ).showSnackBar(SnackBar(content: Text('Counter = 5')));
    //   }
    // },
    // child:
    Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('You have this buttons many times'),

            // BlocBuilder<CounterBloc, CounterStates>(
            //   builder: (context, state) {
            //     print('count: ${state.count}');
            //     return Text(
            //       '${state.count}',
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
            // BlocSelector<CounterBloc, CounterStates, int>(
            //   selector: (state) => state.count,
            //   builder: (context, state) {
            //     print('count: ${state}');
            //     return Text(
            //       '${state}',
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
            // BlocSelector<CounterBloc, CounterStates, bool>(
            //   selector: (state) => state.isEven,
            //   builder: (context, state) {
            //     print('isEvent: ${state}');
            //     return Text(
            //       state ? 'Even' : 'Odd',
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
            // BlocBuilder<CounterBloc, CounterStates>(
            //   builder: (context, state) {
            //     print('is Even: ${state.isEven}');
            //     return Text(
            //       state.isEven ? 'Even' : 'Odd',
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
            BlocConsumer<CounterBloc, CounterStates>(
              builder: (context, state) => Text(
                '${state.count}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              listener: (context, state) {
                if (state.count == 5) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Counter = 5')));
                } else if (state.count == 10) {
                  context.read<CounterBloc>().close();
                }
              },
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Second()),
              ),
              child: Text('Navigate to Second Page'),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: .spaceEvenly,
        children: [
          FloatingActionButton(
            heroTag: 'btnDec',
            onPressed: () => BlocProvider.of<CounterBloc>(
              context,
              listen: false,
            ).add(Decrement()),
            child: Icon(Icons.remove),
          ),
          FloatingActionButton(
            heroTag: 'btnRes',
            onPressed: () => context.read<CounterBloc>().add(Reset()),
            child: Text('Rest'),
          ),
          FloatingActionButton(
            heroTag: 'btnInc',
            onPressed: () => context.read<CounterBloc>().add(Increment()),
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
