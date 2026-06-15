import 'package:flutter/material.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Mixer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const ColorMixerPage(),
    );
  }
}

class ColorMixerPage extends StatefulWidget {
  const ColorMixerPage({super.key});

  @override
  State<ColorMixerPage> createState() => _ColorMixerPageState();
}

class _ColorMixerPageState extends State<ColorMixerPage> {
  // The three colour channels. Each one is driven by its own Slider.
  double _red = 80;
  double _green = 160;
  double _blue = 220;

  // When true, the sliders use `divisions` so the thumb snaps to fixed steps
  // and shows a value `label`. We toggle this live during the talk.
  bool _snap = false;

  // Build the live colour from the current channel values.
  Color get _mixedColor =>
      Color.fromARGB(255, _red.round(), _green.round(), _blue.round());

  // Format the colour as a #RRGGBB hex string for the preview label.
  String get _hex {
    String two(int v) => v.toRadixString(16).padLeft(2, '0').toUpperCase();
    return '#${two(_red.round())}${two(_green.round())}${two(_blue.round())}';
  }

  // Pick black or white text depending on how bright the mixed colour is,
  // so the hex code stays readable on top of it.
  Color get _readableTextColor {
    final brightness = (_red * 0.299 + _green * 0.587 + _blue * 0.114);
    return brightness > 150 ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Mixer'),
        actions: [
          // Live toggle for the `divisions` + `label` demo.
          Row(
            children: [
              const Text('Snap'),
              Switch(
                value: _snap,
                onChanged: (value) => setState(() => _snap = value),
              ),
            ],
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // ---- Live preview box -------------------------------------
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 180,
                decoration: BoxDecoration(
                  color: _mixedColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  _hex,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: _readableTextColor,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // ---- The three Slider widgets -----------------------------
              _ChannelSlider(
                label: 'Red',
                value: _red,
                color: Colors.red,
                snap: _snap,
                onChanged: (value) => setState(() => _red = value),
              ),
              _ChannelSlider(
                label: 'Green',
                value: _green,
                color: Colors.green,
                snap: _snap,
                onChanged: (value) => setState(() => _green = value),
              ),
              _ChannelSlider(
                label: 'Blue',
                value: _blue,
                color: Colors.blue,
                snap: _snap,
                onChanged: (value) => setState(() => _blue = value),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A single labelled colour channel built around the [Slider] widget.
///
/// This is where the three presented properties live:
///   * activeColor  -> tints the filled part of the track to the channel colour
///   * min / max    -> sets the value range to 0..255 (one byte per channel)
///   * divisions    -> when snapping, locks the thumb to fixed steps and, with
///                     `label`, shows a floating value bubble while dragging
class _ChannelSlider extends StatelessWidget {
  const _ChannelSlider({
    required this.label,
    required this.value,
    required this.color,
    required this.snap,
    required this.onChanged,
  });

  final String label;
  final double value;
  final Color color;
  final bool snap;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child:
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 255,
            // No divisions = smooth dragging. 16 divisions = snap to 16 steps.
            divisions: snap ? 16 : null,
            // The bubble only appears when `divisions` is set.
            label: value.round().toString(),
            activeColor: color,
            onChanged: onChanged,
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(
            value.round().toString(),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
