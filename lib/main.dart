import 'package:flutter/material.dart';

void main() => runApp(app805());

class app805 extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
    MaterialApp(home: HomePage());
  }
  class HomePage extends StatefulWidget {
    @override
    State<HomePage> createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage> {
    int _idx = 0;
    var _tgbSelected = <bool>[true , false , false ];
    var _bgColor = Colors.white;

    @override
  Widget build(BuildContext context) => Scaffold(
  appBar: AppBar(title: Text('ToggleButton') ),
  body: Container(
  color: _bgColor,
  child: Center(
  child: Column(children: [
    SizedBox(height: 50),
    Text('Background Color',textScaler: TextScaler.linear(1.5),
  style: TextStyle(
  color: Colors.blue
  ),
  ),
  SizedBox(height: 10),
  toggleButton()
  ]),
  ),

  )
  );

    Widget toggleButton() => ToggleButtons(
      children: [
          Text('   White   ', textScaler: TextScaler.linear(1.5)),
          Text('   Black   ', textScaler: TextScaler.linear(1.5)),
          Text('   Light Grey   ', textScaler: TextScaler.linear(1.5)),
      ],
  isSelected: _tgbSelected,
  borderRadius: BorderRadius.circular(10),
  borderColor: Colors.cyan,
  selectedBorderColor: Colors.cyan,
  selectedColor: Colors.white,
  color: Colors.blue,
  fillColor: Colors.green,
  borderWidth: 2,
  onPressed: (index) => setState(() {
  _tgbSelected[index] = true;
  _tgbSelected[_idx] = false;
  _idx = index;
  if (_idx == 0) {
  _bgColor = Colors.white;
  } else if (_idx == 1) {
  _bgColor = Colors.black;
  }else if (_idx == 2) {
  _bgColor = Colors.black12;
  }
  })
  );
  }












