import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alignment Demo',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Task3_EROSIDO'), // Your last name
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        body: const SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: AlignmentDemo(),
          ),
        ),
      ),
    );
  }
}

class AlignmentDemo extends StatelessWidget {
  const AlignmentDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // === ROW EXAMPLES ===
        _sectionTitle('Row Examples'),
        _rowExample(
          mainAxis: MainAxisAlignment.start,
          crossAxis: CrossAxisAlignment.start,
          label: 'Row Start / Start',
        ),
        _rowExample(
          mainAxis: MainAxisAlignment.center,
          crossAxis: CrossAxisAlignment.center,
          label: 'Row Center / Center',
        ),
        _rowExample(
          mainAxis: MainAxisAlignment.end,
          crossAxis: CrossAxisAlignment.end,
          label: 'Row End / End',
        ),
        _rowExample(
          mainAxis: MainAxisAlignment.spaceBetween,
          crossAxis: CrossAxisAlignment.baseline,
          label: 'Row SpaceBetween / Baseline',
          textBaseline: TextBaseline.alphabetic,
        ),
        _rowExample(
          mainAxis: MainAxisAlignment.spaceAround,
          crossAxis: CrossAxisAlignment.stretch,
          label: 'Row SpaceAround / Stretch',
        ),
        _rowExample(
          mainAxis: MainAxisAlignment.spaceEvenly,
          crossAxis: CrossAxisAlignment.center,
          label: 'Row SpaceEvenly / Center',
        ),

        const SizedBox(height: 32),

        // === COLUMN EXAMPLES ===
        _sectionTitle('Column Examples'),
        _columnExample(
          mainAxis: MainAxisAlignment.start,
          crossAxis: CrossAxisAlignment.start,
          label: 'Column Start / Start',
        ),
        _columnExample(
          mainAxis: MainAxisAlignment.center,
          crossAxis: CrossAxisAlignment.center,
          label: 'Column Center / Center',
        ),
        _columnExample(
          mainAxis: MainAxisAlignment.end,
          crossAxis: CrossAxisAlignment.end,
          label: 'Column End / End',
        ),
        _columnExample(
          mainAxis: MainAxisAlignment.spaceBetween,
          crossAxis: CrossAxisAlignment.baseline,
          label: 'Column SpaceBetween / Baseline',
          textBaseline: TextBaseline.alphabetic,
        ),
        _columnExample(
          mainAxis: MainAxisAlignment.spaceAround,
          crossAxis: CrossAxisAlignment.stretch,
          label: 'Column SpaceAround / Stretch',
        ),
        _columnExample(
          mainAxis: MainAxisAlignment.spaceEvenly,
          crossAxis: CrossAxisAlignment.center,
          label: 'Column SpaceEvenly / Center',
        ),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _rowExample({
    required MainAxisAlignment mainAxis,
    required CrossAxisAlignment crossAxis,
    required String label,
    TextBaseline? textBaseline,
  }) {
    return _exampleBlock(
      label: label,
      height: 100,
      child: Row(
        mainAxisAlignment: mainAxis,
        crossAxisAlignment: crossAxis,
        textBaseline: textBaseline,
        children: const [
          _DemoBox(color: Colors.red, text: '1'),
          _DemoBox(color: Colors.green, text: '2'),
          _DemoBox(color: Colors.blue, text: '3'),
        ],
      ),
    );
  }

  Widget _columnExample({
    required MainAxisAlignment mainAxis,
    required CrossAxisAlignment crossAxis,
    required String label,
    TextBaseline? textBaseline,
  }) {
    return _exampleBlock(
      label: label,
      height: 230, // Increased to avoid overflow
      child: Column(
        mainAxisAlignment: mainAxis,
        crossAxisAlignment: crossAxis,
        textBaseline: textBaseline,
        children: const [
          _DemoBox(color: Colors.red, text: '1'),
          _DemoBox(color: Colors.green, text: '2'),
          _DemoBox(color: Colors.blue, text: '3'),
        ],
      ),
    );
  }

  Widget _exampleBlock({
    required String label,
    required double height,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(color: Colors.grey[400]!, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _DemoBox extends StatelessWidget {
  final Color color;
  final String text;

  const _DemoBox({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      // REMOVED fixed width → allows stretch!
      height: 60,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}