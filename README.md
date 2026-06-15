# Smart Thermostat

A small app where one **Slider** sets a target temperature (16–30°C), and the whole screen reacts as you drag.

As you move the slider, the screen shifts from cool blue to warm red, the icon changes from a snowflake to a sun to a flame, and a status word updates (Cold, Comfortable, Hot).

## Run it

```bash
flutter pub get
flutter run
```

## The three slider attributes I'm showing

- **min / max**: the slider runs from 16°C to 30°C.
- **divisions**: 28 steps, so it snaps to every 0.5°C and shows a value bubble.
- **activeColor**: the filled track follows the temperature color (blue to red).

## Screenshot
<img width="677" height="1077" alt="image" src="https://github.com/user-attachments/assets/6156f0de-dbe6-4199-9e79-091a2c449cc3" />

