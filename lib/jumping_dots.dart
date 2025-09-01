import 'dart:async';

import 'package:flutter/material.dart';

class JumpingDots extends StatefulWidget {
  const JumpingDots({super.key});

  @override
  State<JumpingDots> createState() => _JumpingDotsState();
}

class _JumpingDotsState extends State<JumpingDots> {
  int _dots = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        _dots = (_dots + 1) % 4;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      'Yanıtlanıyor${'.' * _dots}',
      style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
    );
  }
}