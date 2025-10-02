import 'package:flutter/material.dart';

class StepThree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('COA'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('logoaccount.jpeg',
                width: 500,
                height: 400,),
              const SizedBox(height: 7),
              const Text(''
                  'COA',
                  style: TextStyle(fontSize: 45)
              ),
              Text('College of Accounting',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30)
              ),
              Text('Mission',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red)
              ),
              Text('GRC- College of Accountancy will instill in minds and hearts of future certified public accountants that there is reliance in reaching their goals and to make home for them to be nurtured, motivated, encouraged to be competent and God- fearing individuals  ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, color: Colors.black)
              ),
              Text('Vision',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red)
              ),
              Text('GRC- College of Accountancy envisions to be recognized as one of the producers of highly competent and responsive professionals in the field of Accountancy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.black)
              )

            ],
          )
      ),
    );
  }
}