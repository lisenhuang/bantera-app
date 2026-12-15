import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../infrastructure/video_processing_service.dart';

/// Keep work scoped to one history screen, with only one active decoder.
class PracticeVideoCoverQueue {
  Future<void> _tail = Future.value();

  void add(Future<void> Function() read) {
    _tail = _tail.then((_) => read());
  }
}

/// Decode a small still without starting a player or taking the audio session.
class PracticeVideoCover extends StatefulWidget {
  const PracticeVideoCover({
    super.key,
    required this.path,
    required this.queue,
  });

  final String path;
  final PracticeVideoCoverQueue queue;

  @override
  State<PracticeVideoCover> createState() => _PracticeVideoCoverState();
}

class _PracticeVideoCoverState extends State<PracticeVideoCover> {
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    _load(widget.path);
  }

  @override
  void didUpdateWidget(PracticeVideoCover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.path != oldWidget.path) {
      _bytes = null;
      _load(widget.path);
    }
  }

  void _load(String path) {
    widget.queue.add(() async {
      if (!mounted || widget.path != path) return;
      try {
        Uint8List? bytes;
        try {
          bytes = await VideoProcessingService.instance.practiceVideoCover(
            path,
          );
        } on MissingPluginException {
          // Older hosts only have the time-based thumbnail plugin.
          bytes = await VideoThumbnail.thumbnailData(
            video: path,
            imageFormat: ImageFormat.JPEG,
            timeMs: 33,
            maxWidth: 192,
            quality: 80,
          );
        }
        if (bytes != null && mounted && widget.path == path) {
          setState(() => _bytes = bytes);
        }
      } on Exception {
        // A missing or unreadable file can still be removed from history.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bytes = _bytes;
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Icon(Icons.movie_outlined, color: colors.onSurfaceVariant),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 64,
        height: 50,
        child: bytes == null
            ? placeholder
            : Image.memory(
                bytes,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
