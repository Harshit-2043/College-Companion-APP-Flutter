import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatelessWidget {
  const Loading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 202, 232, 255),
      child: const Center(
        child: SpinKitChasingDots(
          color: Color.fromARGB(255, 16, 71, 154),
          size: 50.0,
        ),
      ),
    );
  }
}