import 'package:flutter/material.dart';

void main() {
  runApp(const ThermostatApp());
}

class ThermostatApp extends StatelessWidget {
  const ThermostatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Thermostat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const ThermostatPage(),
    );
  }
}

class ThermostatPage extends StatefulWidget {
  const ThermostatPage({super.key});

  @override
  State<ThermostatPage> createState() => _ThermostatPageState();
}

class _ThermostatPageState extends State<ThermostatPage> {
  double _temp = 22.0;

  static const double _minTemp = 16.0;
  static const double _maxTemp = 30.0;

  Color get _tempColor {
    final t = (_temp - _minTemp) / (_maxTemp - _minTemp);
    if (t < 0.5) {
      return Color.lerp(Colors.blue, Colors.teal, t * 2)!;
    }
    return Color.lerp(Colors.teal, Colors.deepOrange, (t - 0.5) * 2)!;
  }

  IconData get _icon {
    if (_temp <= 19) return Icons.ac_unit;
    if (_temp <= 25) return Icons.wb_sunny;
    return Icons.local_fire_department;
  }

  String get _status {
    if (_temp <= 19) return 'Cold';
    if (_temp <= 25) return 'Comfortable';
    return 'Hot';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _tempColor.withValues(alpha: 0.12),
      appBar: AppBar(
        title: const Text('Smart Thermostat'),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    color: _tempColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _tempColor.withValues(alpha: 0.4),
                        blurRadius: 30,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(_icon, color: Colors.white, size: 48),
                      const SizedBox(height: 8),
                      Text(
                        '${_temp.toStringAsFixed(1)}°C',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 48),

                Slider(
                  value: _temp,
                  min: _minTemp,
                  max: _maxTemp,
                  divisions: 28,
                  label: '${_temp.toStringAsFixed(1)}°C',
                  activeColor: _tempColor,
                  onChanged: (value) => setState(() => _temp = value),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${_minTemp.toStringAsFixed(0)}°C'),
                      Text('${_maxTemp.toStringAsFixed(0)}°C'),
                    ],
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
