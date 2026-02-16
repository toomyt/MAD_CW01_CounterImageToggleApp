import 'package:flutter/material.dart';

void main() {
  runApp(const CounterImageToggleApp());
}

class CounterImageToggleApp extends StatelessWidget {
  const CounterImageToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter & Image Toggle',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  int _currentStep = 1;
  bool _isDark = false;
  bool _showDog = true;

  void _incrementCounter() {
    setState(() {
      _counter += _currentStep;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter -= _currentStep;
      if (_counter < 0) _counter = 0;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _setStep(int step) {
    setState(() {
      _currentStep = step;
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  void _toggleImage() {
    setState(() {
      _showDog = !_showDog;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Counter & Image Toggle'),
          actions: [
            IconButton(
              onPressed: _toggleTheme,
              icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Counter: $_counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Current Step: $_currentStep',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStepButton(1),
                    const SizedBox(width: 8),
                    _buildStepButton(5),
                    const SizedBox(width: 8),
                    _buildStepButton(10),
                  ],
                ),
                const SizedBox(height: 16),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _counter == 0 ? null : _decrementCounter,
                      child: const Text('Decrement'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _incrementCounter,
                      child: const Text('Increment'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _counter == 0 ? null : _resetCounter,
                      child: const Text('Reset'),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 16),
                
                Text(
                  _showDog ? '🐕 Dog' : '🐱 Cat',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                    );
                  },
                  child: Image.asset(
                    _showDog ? 'assets/dog.png' : 'assets/cat.png',
                    key: ValueKey<bool>(_showDog), 
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),
                
                ElevatedButton.icon(
                  onPressed: _toggleImage,
                  icon: Icon(_showDog ? Icons.pets : Icons.pets_outlined),
                  label: Text(_showDog ? 'Show Cat' : 'Show Dog'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepButton(int step) {
    final isSelected = _currentStep == step;
    return ElevatedButton(
      onPressed: () => _setStep(step),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.blue : null,
        foregroundColor: isSelected ? Colors.white : null,
      ),
      child: Text('+$step'),
    );
  }
}