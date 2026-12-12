import 'dart:math' as math;
import 'dart:typed_data';

import 'package:app/domain/models/models.dart';
import 'package:app/domain/practice/role_play_speakers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const times = [0, 500, 1300, 2300, 2700, 3300, 4000, 5000];
  final cues = [
    for (var i = 0; i < times.length - 1; i++)
      Cue(
        id: '$i',
        startTimeMs: times[i],
        endTimeMs: times[i + 1],
        originalText: 'Fragment $i',
        translatedText: '',
      ),
  ];
  Int16List recording(List<int> frequencies) {
    final samples = Int16List(times.last * 16);
    for (final (i, hz) in frequencies.indexed) {
      for (var j = times[i] * 16; j < times[i + 1] * 16; j++) {
        samples[j] = (10000 * math.sin(2 * math.pi * j * hz / 16000)).round();
      }
    }
    return samples;
  }

  test('unequal fragments follow the same speaker in either pitch order', () {
    for (final (a, b) in [(110, 210), (210, 110)]) {
      final pcm = recording([a, a, b, b, b, a, b]);
      expect(RolePlaySpeakers().starts(pcm, cues), {0, 1300, 3300, 4000});
    }
  });

  test('silence, one voice and incomplete audio leave turns editable', () {
    final detector = RolePlaySpeakers();
    expect(detector.starts(recording([]), cues), isNull);
    expect(detector.starts(recording(List.filled(7, 120)), cues), isNull);
    expect(detector.starts(recording([120, 220, 120]), cues), isNull);
  });
}
