import 'package:flutter/material.dart';
import '../widgets/animated_bar.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('рухлива стовпчата діаграма ')),
      body: Center(
        child: Container(
          height: 300,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AnimatedBar(controller: _controller, maxHeight: 200, startColor: Colors.blue, endColor: Colors.cyan),
              AnimatedBar(controller: _controller, maxHeight: 150, startColor: Colors.purple, endColor: Colors.pink),
              AnimatedBar(controller: _controller, maxHeight: 250, startColor: Colors.orange, endColor: Colors.yellow),
              AnimatedBar(controller: _controller, maxHeight: 180, startColor: Colors.green, endColor: Colors.lightGreen),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_controller.isAnimating) {
            _controller.stop();
          } else {
            _controller.repeat(reverse: true);
          }
        },
        child: const Icon(Icons.pause),
      ),
    );
  }
}