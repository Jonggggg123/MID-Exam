import 'package:flutter/material.dart';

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
