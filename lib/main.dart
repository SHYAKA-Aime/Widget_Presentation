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
  // The target temperature in Celsius. This is the value the Slider controls.
  double _temp = 22.0;

  // Lowest and highest temperatures the thermostat allows.
  static const double _minTemp = 16.0;
  static const double _maxTemp = 30.0;

  // A colour that follows the temperature: cool blue when low, warm red when
  // high. We reuse it for the background, the icon and the slider's track.
  Color get _tempColor {
    final t = (_temp - _minTemp) / (_maxTemp - _minTemp); // 0.0 .. 1.0
    if (t < 0.5) {
      // Cold -> comfortable: blue to green.
      return Color.lerp(Colors.blue, Colors.teal, t * 2)!;
    }
    // Comfortable -> hot: green to deep orange/red.
    return Color.lerp(Colors.teal, Colors.deepOrange, (t - 0.5) * 2)!;
  }

  // The icon shown above the temperature reading.
  IconData get _icon {
    if (_temp <= 19) return Icons.ac_unit; // snowflake
    if (_temp <= 25) return Icons.wb_sunny; // sun
    return Icons.local_fire_department; // flame
  }

  // A short status word describing the current setting.
  String get _status {
    if (_temp <= 19) return 'Cold';
    if (_temp <= 25) return 'Comfortable';
    return 'Hot';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The background gently follows the temperature colour.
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
                // ---- Big animated temperature read-out -----------------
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

                // ---- The Slider that drives everything -----------------
                Slider(
                  value: _temp,
                  min: _minTemp,
                  max: _maxTemp,
                  // 28 steps over a 14-degree range = snap to every 0.5°C.
                  divisions: 28,
                  // The floating bubble shown while dragging.
                  label: '${_temp.toStringAsFixed(1)}°C',
                  // Track colour follows the temperature.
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
