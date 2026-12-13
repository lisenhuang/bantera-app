import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

enum _Step { audio, speech, saving }

/// Speech results arrive in bursts and can start after a model download.
/// Estimate only the current step, using the pace since the first result.
class LocalVideoProgress {
  _Step _step = _Step.audio;
  Duration? _firstResult;
  double _baseline = 0;
  double? fraction;
  Duration? remaining;

  void reset() => _start(_Step.audio);
  void saving() => _start(_Step.saving);

  void _start(_Step step) {
    _step = step;
    fraction = null;
    _firstResult = null;
    remaining = null;
  }

  void update(
    String stage,
    double position,
    double duration,
    Duration elapsed,
  ) {
    if (!duration.isFinite ||
        duration <= 0 ||
        !position.isFinite ||
        position < 0) {
      return;
    }
    final next = switch (stage) {
      'audio' => _Step.audio,
      'speech' => _Step.speech,
      _ => null,
    };
    if (next == null || next.index < _step.index) return;
    if (next != _step) _start(next);
    final value = (position / duration).clamp(0.0, 1.0);
    if (value <= (fraction ?? 0)) return;
    fraction = value;
    if (_firstResult == null) {
      _firstResult = elapsed;
      _baseline = value;
    }
    final sampled = elapsed - _firstResult!;
    if (value >= 1) {
      remaining = null;
    } else if (sampled.inSeconds >= 2 && value - _baseline >= 0.01) {
      final seconds =
          sampled.inMilliseconds * (1 - value) / (value - _baseline) / 1000;
      remaining = Duration(seconds: seconds.ceil());
    }
  }
}

class LocalVideoProgressBar extends StatelessWidget {
  const LocalVideoProgressBar({super.key, required this.progress});
  final LocalVideoProgress progress;

  String _time(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final hours = d.inHours > 0 ? '${d.inHours}:' : '';
    return '$hours${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final label = switch (progress._step) {
      _Step.audio => l.localVideoStatusExtracting,
      _Step.speech => l.localVideoStatusTranscribing,
      _Step.saving => l.localVideoStatusSaving,
    };
    final step = '${progress._step.index + 1}/${_Step.values.length}';
    final fraction = progress.fraction;
    final remaining = progress.remaining;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text('$step  ·  $label')),
            if (fraction != null) ...[
              const SizedBox(width: 8),
              Text(
                '${(fraction * 100).floor()}%',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: fraction,
          semanticsLabel: label,
          minHeight: 7,
          borderRadius: BorderRadius.circular(8),
        ),
        if (remaining != null) ...[
          const SizedBox(height: 8),
          Text(
            l.localVideoStepRemaining(_time(remaining)),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}
