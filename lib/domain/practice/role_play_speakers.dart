import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fftea/fftea.dart';

import '../models/models.dart';

/// Estimates two voices from the original recording. Speaker identity is
/// relative to the first turn. No assumptions about gender or language.
class RolePlaySpeakers {
  static const _size = 512; // 32 ms at 16 kHz.
  static const _bands = 32;
  final _fft = FFT(_size);
  final _window = Window.hanning(_size);
  final _frame = Float64List(_size);
  final _downsampled = Float64List(_size ~/ 4);

  /// Only boundaries between whole source cues may be selected. When audio
  /// or separation is inadequate, leave the original cues editable.
  Set<int>? starts(Int16List pcm, List<Cue> cues) {
    if (cues.length < 3 || cues.first.startTimeMs < 0) return null;
    final vectors = <Float64List>[];
    for (final (i, cue) in cues.indexed) {
      if (cue.startTimeMs < 0) return null;
      final end = math.min(
        cue.endTimeMs * 16,
        i + 1 < cues.length
            ? math.min(pcm.length, cues[i + 1].startTimeMs * 16)
            : pcm.length,
      );
      final vector = _voice(pcm, cue.startTimeMs * 16, end);
      if (vector == null) return null;
      vectors.add(vector);
    }
    final roles = _cluster(vectors);
    if (roles == null) return null;
    return {
      cues.first.startTimeMs,
      for (var i = 1; i < roles.length; i++)
        if (roles[i] != roles[i - 1]) cues[i].startTimeMs,
    };
  }

  // Summarize timbre over the entire cue, rather than trusting the pitch
  // of one word (especially the rising end of a question).
  Float64List? _voice(Int16List pcm, int start, int end) {
    if (end - start < _size) return null;
    final step = math.max(240, (end - start) ~/ 200);
    var total = 0.0;
    for (int i = start; i < end; i += 4) {
      total += pcm[i] * pcm[i];
    }
    final threshold = math.max(100, total * 4 / (end - start) / 16);
    final profile = Float64List(_bands + 1);
    final pitch = <double>[];
    var frames = 0;
    for (var i = start; i + _size <= end; i += step) {
      var energy = 0.0;
      for (var j = 0; j < _size; j++) {
        final sample = pcm[i + j];
        energy += sample * sample;
        _frame[j] = sample * _window[j];
      }
      if (energy < _size * threshold) continue;
      frames++;
      final spectrum = _fft.realFft(_frame);
      for (var band = 0; band < _bands; band++) {
        var power = 1.0;
        for (var j = 0; j < 8; j++) {
          final bin = spectrum[band * 8 + j];
          power += bin.x * bin.x + bin.y * bin.y;
        }
        profile[band] += math.log(power);
      }
      final hz = _pitch(pcm, i);
      if (hz != null) pitch.add(hz);
    }
    if (frames < 5 || pitch.length < 3) return null;
    final mean = profile.reduce((a, b) => a + b) / _bands;
    for (var j = 0; j < _bands; j++) {
      profile[j] = (profile[j] - mean) / frames;
    }
    pitch.sort();
    // Use the lower and middle registers for stability across intonation.
    for (final q in [.15, .25, .4]) {
      profile[_bands] +=
          3.5 * math.log(pitch[(q * (pitch.length - 1)).round()]);
    }
    return profile;
  }

  // Normalized autocorrelation on a low-pass, 4 kHz copy of this frame.
  // Prefer the shortest strong period so harmonics don't halve the pitch.
  double? _pitch(Int16List pcm, int offset) {
    final x = _downsampled;
    for (var i = 0; i < x.length; i++) {
      final j = offset + 4 * i;
      x[i] = (pcm[j] + pcm[j + 1] + pcm[j + 2] + pcm[j + 3]) * .25;
    }
    var best = .60;
    int period = 0;
    var prev = 0.0, prev2 = 0.0;
    for (var lag = 9; lag <= 54; lag++) {
      var cross = 0.0, a = 0.0, b = 0.0;
      for (var j = lag; j < x.length; j++) {
        final left = x[j - lag], right = x[j];
        cross += left * right;
        a += left * left;
        b += right * right;
      }
      final correlation = cross / math.sqrt(a * b + 1);
      if (lag >= 11 && prev > prev2 && prev >= correlation && prev > best) {
        period = lag - 1;
        best = prev + .10;
      }
      prev2 = prev;
      prev = correlation;
    }
    return period == 0 ? null : 4000 / period;
  }

  // Two-means over the whole recording. Cluster numbers are arbitrary:
  // a change starts a turn, and consecutive fragments stay together.
  List<bool>? _cluster(List<Float64List> rows) {
    double distance(Float64List x, Float64List y) {
      var d = 0.0;
      for (var i = 0; i < x.length; i++) {
        final delta = x[i] - y[i];
        d += delta * delta;
      }
      return d;
    }

    final sorted = [...rows]..sort((a, b) => a.last.compareTo(b.last));
    final quartile = rows.length < 8 ? 0 : rows.length ~/ 4;
    var low = sorted[quartile], high = sorted[rows.length - 1 - quartile];
    final roles = List<bool>.filled(rows.length, false);
    for (var step = 0; step < 16; step++) {
      final a = Float64List(low.length), b = Float64List(high.length);
      var count = 0;
      var changed = false;
      for (var j = 0; j < rows.length; j++) {
        final row = rows[j];
        final toB = distance(row, high) < distance(row, low);
        if (roles[j] != toB) changed = true;
        roles[j] = toB;
        if (toB) count++;
        final target = toB ? b : a;
        for (var i = 0; i < row.length; i++) {
          target[i] += row[i];
        }
      }
      if (count == 0 || count == rows.length) return null;
      if (!changed) break;
      for (var i = 0; i < a.length; i++) {
        a[i] /= rows.length - count;
        b[i] /= count;
      }
      low = a;
      high = b;
    }
    var scatter = 0.0;
    for (var j = 0; j < rows.length; j++) {
      scatter += distance(rows[j], roles[j] ? high : low);
    }
    final separation = distance(low, high);
    if (separation < 6 || separation * rows.length < scatter) return null;
    return roles;
  }
}
