import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerConfig(),
      child: const MyApp(),
    ),
  );
}

class ContainerConfig extends ChangeNotifier {
  double width = 100;
  double height = 100;
  double topRightRadius = 0;

  void setWidth(double value) {
    width = value;
    notifyListeners();
  }

  void setHeight(double value) {
    height = value;
    notifyListeners();
  }

  void setTopRightRadius(double value) {
    topRightRadius = value;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ConfiguratorScreen(),
    );
  }
}

class ConfiguratorScreen extends StatelessWidget {
  const ConfiguratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Red Container Configurator'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              SizedBox(height: 20),
              PreviewContainer(), // контейнер зверху
              SizedBox(height: 30),
              SlidersSection(),  // слайдери з підписами під контейнером
            ],
          ),
        ),
      ),
    );
  }
}

class PreviewContainer extends StatelessWidget {
  const PreviewContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final config = Provider.of<ContainerConfig>(context);
    return Container(
      width: config.width,
      height: config.height,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(config.topRightRadius),
        ),
      ),
    );
  }
}

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final config = Provider.of<ContainerConfig>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Ширина
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Width'),
              Text(config.width.toStringAsFixed(0)),
            ],
          ),
          Slider(
            value: config.width,
            min: 50,
            max: 300,
            onChanged: (value) => config.setWidth(value),
            activeColor: Colors.red,
          ),
          const SizedBox(height: 10),

          // Висота
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Height'),
              Text(config.height.toStringAsFixed(0)),
            ],
          ),
          Slider(
            value: config.height,
            min: 50,
            max: 300,
            onChanged: (value) => config.setHeight(value),
            activeColor: Colors.red,
          ),
          const SizedBox(height: 10),

          // Радіус верхнього правого кута
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Top Right Radius'),
              Text(config.topRightRadius.toStringAsFixed(0)),
            ],
          ),
          Slider(
            value: config.topRightRadius,
            min: 0,
            max: 100,
            onChanged: (value) => config.setTopRightRadius(value),
            activeColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
