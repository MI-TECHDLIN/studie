import 'package:flutter/material.dart';
import 'package:studie/screens/home/components/libary%20_card.dart';

class LibaryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String getstate(process_state? state) {
      '''
this is help users understand the context state,
it converts and enum to string 

''';
      if (state == process_state.ready) return 'Ready';
      if (state == process_state.processing) return 'Processing';
      if (state == process_state.failed) return 'Failed';
      return 'null';
    }

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 200,
        leading: Container(
          width: 100,
          margin: EdgeInsets.only(left: 20),
          child: Text(
            'Library',
            style: TextStyle(
              fontSize: 25,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Reusbale_libcard(state: getstate(process_state.ready)),
          Reusbale_libcard(state: getstate(process_state.processing)),
          Reusbale_libcard(state: getstate(process_state.failed)),
        ],
      ),
    );
  }
}
