import 'dart:isolate';
import 'dart:typed_data';

import '../domain/models/models.dart';
import '../domain/practice/role_play_speakers.dart';
import 'local_audio_storage.dart';

/// Use the same local recording as playback. No microphone or network access.
Future<Set<int>?> detectRolePlayTurns(String path, List<Cue> cues) async {
  // Bound memory for a full 16 kHz mono decode on mobile.
  if (cues.length < 3 ||
      cues.last.endTimeMs > const Duration(minutes: 15).inMilliseconds) {
    return null;
  }
  final pcm = await LocalAudioStorage.readVoicePcm(path);
  return Isolate.run(
    () => RolePlaySpeakers().starts(Int16List.sublistView(pcm), cues),
  );
}
