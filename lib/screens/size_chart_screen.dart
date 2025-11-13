import 'package:flutter/material.dart';

class SizeChartScreen extends StatelessWidget {
  const SizeChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Size Chart'),
      ),
      backgroundColor: Colors.white, // Set a light background for the image
      body: InteractiveViewer( // Allows pinch-to-zoom
        panEnabled: false,
        boundaryMargin: const EdgeInsets.all(20),
        minScale: 0.5,
        maxScale: 4,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/images/sizechart.jpg', // Using the final, correct filename
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Text(
                    'Could not load size chart image.\nMake sure the image is in "assets/images" and the filename is correct.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
