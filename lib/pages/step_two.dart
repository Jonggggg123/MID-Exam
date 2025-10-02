import 'package:flutter/material.dart';

class StepTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('COE'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('balogo.jpeg',
                width: 500,
                height: 400,),
              const SizedBox(height: 7),
              const Text(''
                  'COE',
                  style: TextStyle(fontSize: 45)
              ),
              Text('College of Education',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30)
              ),
              Text('Mission',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red)
              ),
              Text('GRC-College of Education provides training for future professional teachers to be reliable facilitators of learning equipped with specialized skills anchored on moral and global standards. ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, color: Colors.black)
              ),
              Text('Vision',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red)
              ),
              Text('GRC-College of Education will be a distinguished tertiary institution specializing in the degree of Education through meaningful collaborations, commitment to public scholarship and integration of research, practice, and policy abreast to the challenges of globalization.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.black)
              )


            ],
          )
      ),
    );
  }
}