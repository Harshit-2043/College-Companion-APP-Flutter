// TODO Implement this library.
import 'package:college_management/pages/result.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final int index;
  const DetailsPage(this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50.0),
          child: AppBar(
            leading: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) {
                  return const Result();
                }));
              },
              child: const Icon(
                Icons.arrow_back,
                size: 30,
              ),
            ),
            title: const Text(
              'Result',
              style: TextStyle(fontSize: 20),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor: const Color(0xFFD4A574),
          ),
        ),
        body: Center(
          child: Text('Result Semester - $index'),
        ));
  }
}
