import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:college_management/screens/home/home.dart';
import 'result_detail.dart' show DetailsPage;

class Result extends StatelessWidget {
  const Result({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home:Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: AppBar(
              leading: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) {
                    return Home();
                  }));
                },
                child: const Icon(Icons.arrow_back, size: 30,),
              ),
              title: const Text(
                'Student Result',
                style: TextStyle(fontSize: 20),
              ),
              centerTitle: true,
              elevation: 0,
              backgroundColor:  const Color(0xff002c51),
            ),
          ),
          body: Scrollbar(child: _buildListView(context)),
        )
    );
  }

  ListView _buildListView(BuildContext context){
    return ListView.builder(
      itemCount: 8,
      itemBuilder: (_, index){
        return Card(
          child: ListTile(
            title: Text('Semester ${index+1}'),
            trailing: IconButton(
              icon: const Icon(Icons.arrow_forward),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailsPage(index))
                );
              },
            ),
          ),
        );

      },
    );
  }
}