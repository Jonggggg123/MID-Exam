import 'package:app_flutter/pages/step_one.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  final List<Map<String, String>> imgList = [

    {
      'url' : 'https://jamilghar.com/wp-content/uploads/2023/04/Adobong-Manok7-1200x800.jpg',
      'description' : 'Made by Filipino ',

    },
    {
      'url' : 'https://tse1.mm.bing.net/th/id/OIP.OP1HKXimyiIY0BNX_wX8fAAAAA?rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'No. 1 Dish in philipines, you must try it',

    },
    {
      'url' : 'https://tse4.mm.bing.net/th/id/OIP.GZrfXdNWKDJEu9nK1du6KQAAAA?rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'One of the best dishes in the phillipines',

    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('',
          style: TextStyle(
            fontSize: 28,
            color: Colors.red,
          ),),
          leading: Builder(builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          ),
        ),

        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Image.network(
                  'https://tse3.mm.bing.net/th/id/OIP.xSoXdbBI5Hm4aNIdKNnfgQHaFk?w=740&h=557&rs=1&pid=ImgDetMain&o=7&rm=3',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    'Chicken house',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.numbers),
                title: const Text('Step 1'),
                onTap: () {
                  Navigator.pop(context); // Close the drawer first
                  Navigator.push( // Then navigate to the new page
                    context,
                    MaterialPageRoute(builder: (context) =>  StepOne()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.numbers),
                title: const Text('Step 2'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.numbers),
                title: const Text('Step 3'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],

          ),
        ),




        body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
                child: Text(
                  'Adobong Manok Tutorial',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 300.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  items: imgList.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              item['url']!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTracer) => Icon(Icons.error),
                            ),
                          ),

                          Container(
                            color: Colors.black.withOpacity(0.5),
                            padding: const EdgeInsets.all(8.0),
                            margin: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              item['description']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),

                          ),


                        ],


                      ),
                    );
                  }).toList(),
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
                child: Text('Taste the magic in every bite. All hail the king of Filipino cuisine. Love at first bite with Chicken Adobo. The answer to your food prayers. The taste that will have you saying, “more please!” Forget everything else, just try our Adobo chicken. Adobo chicken …',
                  style: TextStyle(fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold
                  ),

                ),
              ),
              Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
                  child: Center(child: Image.network(
                    'https://tse1.mm.bing.net/th/id/OIP.IpnJNT1Pzf3NTKOqmrmvdQHaJ4?rs=1&pid=ImgDetMain&o=7&rm=3',
                    width: 600,
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                  )
              )
            ]

        ),
      ),
    );

  }
}

class StepOne extends StatelessWidget {
  // Add const constructor for better performance
  const StepOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 1'), // Add const
        centerTitle: true,
      ),
      body: SingleChildScrollView( // <--- Wrap with SingleChildScrollView
        child: Center(
          child: Padding( // <--- Optional: Add some padding around the content
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://tse3.mm.bing.net/th/id/OIP.ps8OprfGi86ldRdo_pVUdwAAAA?r=0&pid=ImgDet&w=135&h=116&c=7&o=7&rm=3',
                  width: 600, // Consider if this width is too large for some screens
                  height: 500,
                  // Add errorBuilder and loadingBuilder for better UX
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.error, size: 50),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
                const SizedBox(height: 10),
                const Text( // Add const
                  'CCS',
                  style: TextStyle(fontSize: 45),
                ),
                const Text( // Add const
                  'College of Computer Studies',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30),
                ),
                const SizedBox(height: 20), // Add some spacing
                const Text( // Add const
                  'Mission',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red),
                ),
                const Padding( // Add const and wrap long text for better readability
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'The College of Computer Studies (CCS) develops a society for competitive IT professionals through values-based quality education guided by the principles and best practices of the IT Program in order to promote nation building.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20), // Add some spacing
                const Text( // Add const
                  'Vision',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, color: Colors.red),
                ),
                const Padding( // Add const and wrap long text
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'GRC-College of Computer Studies envisions producing quality IT professionals with values.',
                    textAlign: TextAlign.center,
                    // The original had fontSize: 30, which might be too large.
                    // Consider reducing it if it causes layout issues.
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
