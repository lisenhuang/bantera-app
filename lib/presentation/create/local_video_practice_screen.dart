import '../shared/language_code_label.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../core/auth_session_notifier.dart';
import '../../l10n/app_localizations.dart';
import '../../core/settings_notifier.dart';
import '../../core/user_profile_notifier.dart';
import '../../domain/models/models.dart';
import '../../infrastructure/local_practice_repository.dart';
import '../../infrastructure/translation_service.dart';
import '../../core/apple_system_version.dart';
import '../../infrastructure/video_processing_service.dart';
import '../practice/practice_player_screen.dart';
import '../shared/adaptive_overlays.dart';
import '../shared/locale_flag.dart';

class LocalVideoPracticeScreen extends StatefulWidget {
  const LocalVideoPracticeScreen({super.key, this.repository});

  final LocalPracticeRepository? repository;

  /// Close setup too when the learner leaves playback, preserving the
  /// original Practice route and its current exercise.
  static Future<void> openPlayer(BuildContext context, WidgetBuilder builder) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: builder));
    if (context.mounted && ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop();
    }
  }

  @override
  State<LocalVideoPracticeScreen> createState() =>
      _LocalVideoPracticeScreenState();
}

class _LocalVideoPracticeScreenState extends State<LocalVideoPracticeScreen> {
  final ImagePicker _imagePicker = ImagePicker();

  LocalPracticeRepository get _repository =>
      widget.repository ?? LocalPracticeRepository.instance;
  String? _busyVideo;
  bool _expanded = false;
  bool get _busy => _isPreparing || _busyVideo != null;

  XFile? _selectedVideo;
  int? _selectedVideoBytes;
  int? _selectedVideoDurationMs;
  List<TranscriptionLocaleOption> _supportedLocales = const [];
  TranscriptionLocaleOption? _selectedLocale;

  bool _isLoadingLocales = true;
  bool _isPreparing = false;
  String? _errorMessage;
  String? _prepareStatus;

  @override
  void initState() {
    super.initState();
    _repository.refreshForCurrentUser();
    _loadSupportedLocales();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.practiceLocalVideoTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.localVideoDescription,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ListenableBuilder(
            listenable: _repository,
            builder: (context, _) => _buildHistory(context, l10n),
          ),
          const SizedBox(height: 20),
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.localVideoStep1Title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _pickVideo,
                  icon: const Icon(Icons.video_library_outlined),
                  label: Text(
                    _selectedVideo == null
                        ? l10n.localVideoChooseFromPhotos
                        : l10n.localVideoChooseDifferent,
                  ),
                ),
                if (_selectedVideo != null) ...[
                  const SizedBox(height: 16),
                  _InfoRow(label: l10n.localVideoSelectedFileLabel, value: _selectedVideo!.name),
                  if (_selectedVideoBytes != null)
                    _InfoRow(
                      label: l10n.localVideoSizeLabel,
                      value: _formatBytes(_selectedVideoBytes!),
                    ),
                  if (_selectedVideoDurationMs != null)
                    _InfoRow(
                      label: l10n.localVideoDurationLabel,
                      value: _formatDuration(_selectedVideoDurationMs!),
                    ),
                  if (_isLongVideo) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Text(
                        l10n.localVideoLongVideoWarning,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.localVideoStep2Title,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                if (_isLoadingLocales)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: _supportedLocales.isEmpty || _busy
                        ? null
                        : _showLanguagePicker,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: colorScheme.outline.withValues(alpha: 0.3),
                        ),
                        color: colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.35,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.translate_outlined),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _selectedLocale == null
                                  ? l10n.localVideoChooseLanguagePlaceholder
                                  : _languageLabel(_selectedLocale!),
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_right),
                        ],
                      ),
                    ),
                  ),
                if (!_isLoadingLocales && _supportedLocales.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    l10n.localVideoLanguageHint,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.localVideoStep3Title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _canPractice ? _startPractice : null,
                  icon: const Icon(Icons.headphones_rounded),
                  label: Text(_isPreparing ? l10n.localVideoPreparing : l10n.mediaStartPractice),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.localVideoPracticeHint,
                  style: theme.textTheme.bodySmall,
                ),
                if (_isPreparing && _prepareStatus != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _prepareStatus!,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
              ),
              child: Text(
                _errorMessage!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.red.shade700,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildHistory(BuildContext context, AppLocalizations l10n) {
    final videos = _repository.videos;
    final dates = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    const previewCount = 2;
    return _buildSectionCard(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.history_rounded, size: 21),
              const SizedBox(width: 8),
              Expanded(
                child: Text(l10n.practiceHistoryTitle, style: theme.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_repository.isLoading)
            const LinearProgressIndicator()
          else if (_repository.errorMessage != null) ...[
            Text(l10n.quickSavedError),
            TextButton(
              onPressed: _busy ? null : () => _repository.refreshForCurrentUser(),
              child: Text(l10n.createTryAgain),
            ),
          ] else if (videos.isEmpty)
            Text(l10n.createLocalVideosEmptyHint, style: theme.textTheme.bodyMedium)
          else ...[
            for (final video in videos.take(_expanded ? videos.length : previewCount))
              ListTile(
                key: ValueKey(video.id),
                contentPadding: EdgeInsets.zero,
                leading: _busyVideo == video.id
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.play_circle_outline, color: theme.colorScheme.primary),
                title: Text(video.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text([
                  dates.formatCompactDate((video.lastOpenedAt ?? video.createdAt).toLocal()),
                  _formatDuration(video.durationMs),
                  video.spokenLanguage,
                ].join(' · ')),
                onTap: _busy ? null : () => _historyAction(video, delete: false),
                trailing: IconButton(
                  tooltip: l10n.deleteLabel,
                  onPressed: _busy ? null : () => _historyAction(video, delete: true),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ),
            if (videos.length > previewCount)
              TextButton.icon(
                icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                label: Text(_expanded ? l10n.mediaHide : '${l10n.more} (${videos.length - previewCount})'),
                onPressed: () => setState(() => _expanded = !_expanded),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _historyAction(LocalPracticeVideoSummary video, {required bool delete}) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    if (delete) {
      final confirmed = await showBanteraDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(l10n.createDeleteSavedVideoTitle),
          content: Text(l10n.createDeleteSavedVideoBody(video.title)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Theme.of(dialog).colorScheme.error),
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(l10n.deleteLabel),
            ),
          ],
        ),
      );
      if (!mounted || confirmed != true || _busy) return;
    }

    setState(() => _busyVideo = video.id);
    try {
      if (delete) {
        await _repository.deleteVideo(video.id);
      } else {
        final saved = await _repository.openVideo(video.id);
        if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
        await _playVideo(saved);
      }
    } catch (error) {
      if (!mounted) return;
      final message = error is LocalPracticeRepositoryException
          ? error.message
          : l10n.quickSavedError;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      await _repository.refreshForCurrentUser();
    } finally {
      if (mounted) setState(() => _busyVideo = null);
    }
  }

  Future<void> _playVideo(LocalPracticeVideo video) {
    final mediaItem = video.toMediaItem(creator: _currentCreator());
    return LocalVideoPracticeScreen.openPlayer(
      context,
      (_) => PracticePlayerScreen(mediaItem: mediaItem),
    );
  }

  bool get _canPractice =>
      !_busy &&
      !_isLoadingLocales &&
      _selectedVideo != null &&
      _selectedLocale != null;
  bool get _isLongVideo => (_selectedVideoDurationMs ?? 0) > 180000;

  Widget _buildSectionCard(BuildContext context, {required Widget child}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: colorScheme.surface,
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.12)),
      ),
      child: child,
    );
  }

  Future<void> _loadSupportedLocales() async {
    setState(() {
      _isLoadingLocales = true;
      _errorMessage = null;
    });

    try {
      final locales = await VideoProcessingService.instance
          .fetchSupportedLocales();
      final selected = _preferredLocale(locales);
      if (!mounted) {
        return;
      }

      setState(() {
        _supportedLocales = locales;
        _selectedLocale = selected;
        _isLoadingLocales = false;
      });
    } on VideoProcessingException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoadingLocales = false;
        _errorMessage = error.message;
      });
    }
  }

  Future<void> _pickVideo() async {
    _clearError();
    final picked = await _imagePicker.pickVideo(source: ImageSource.gallery);
    if (picked == null || !mounted) {
      return;
    }

    final bytes = await File(picked.path).length();
    final durationMs = await _loadVideoDurationMs(picked.path);
    setState(() {
      _selectedVideo = picked;
      _selectedVideoBytes = bytes;
      _selectedVideoDurationMs = durationMs;
    });
  }

  Future<void> _startPractice() async {
    final selectedVideo = _selectedVideo;
    final selectedLocale = _selectedLocale;
    if (selectedVideo == null || selectedLocale == null) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    _clearError();
    setState(() {
      _isPreparing = true;
      _prepareStatus = _isLongVideo
          ? l10n.localVideoStatusLongVideo
          : l10n.localVideoStatusTranscribing;
    });

    try {
      final localPracticeId = _repository.createDraftId();
      final prepared = await VideoProcessingService.instance
          .prepareVideoForUpload(
            inputFile: File(selectedVideo.path),
            localeIdentifier: selectedLocale.identifier,
          );
      if (!mounted) {
        return;
      }

      final translatedCueTexts = await _prepareTranslationIfNeeded(
        prepared,
        localPracticeId: localPracticeId,
        l10n: l10n,
      );
      if (!mounted) {
        return;
      }

      setState(() {
        _prepareStatus = l10n.localVideoStatusSaving;
      });

      final savedVideo = await _repository.savePreparedSession(
            id: localPracticeId,
            title: _displayTitle(selectedVideo.name),
            prepared: prepared,
            translatedCueTexts: translatedCueTexts,
            translatedLanguage: translatedCueTexts.isEmpty
                ? null
                : UserProfileNotifier.instance.translationLanguage,
          );
      if (!mounted) {
        return;
      }

      await _playVideo(savedVideo);
    } on VideoProcessingException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = error.message;
      });
    } on LocalPracticeRepositoryException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = error.message;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPreparing = false;
          _prepareStatus = null;
        });
      }
    }
  }

  User _currentCreator() {
    final profile = UserProfileNotifier.instance;
    final session = AuthSessionNotifier.instance.session;

    return User(
      id: session?.cacheKey ?? 'local-user',
      displayName: profile.displayName,
      avatarUrl: profile.avatarUrl ?? '',
      firstLanguage: '',
      learningLanguage: '',
      level: '',
    );
  }

  Future<Map<String, String>> _prepareTranslationIfNeeded(
    PreparedVideoUpload prepared, {
    required String localPracticeId,
    required AppLocalizations l10n,
  }) async {
    if (!supportsBuiltInTranslation) return const {};
    final translationLanguage = UserProfileNotifier.instance.translationLanguage
        ?.trim();
    if (translationLanguage == null || translationLanguage.isEmpty) {
      return const {};
    }

    final cues = prepared.transcriptCues
        .map(
          (cue) => Cue(
            id: '$localPracticeId-cue-${cue.index}',
            startTimeMs: cue.startMs,
            endTimeMs: cue.endMs,
            originalText: cue.text,
            translatedText: '',
          ),
        )
        .toList();

    if (cues.isEmpty) {
      return const {};
    }

    if (mounted) {
      setState(() {
        _prepareStatus = _isLongVideo
            ? l10n.localVideoStatusTranslationLong
            : l10n.localVideoStatusTranslation;
      });
    }

    try {
      Future<Map<String, String>> translateOnce() {
        return TranslationService.instance.translateCues(
          sourceLocaleIdentifier: prepared.transcriptLanguage,
          targetLocaleIdentifier: translationLanguage,
          cues: cues,
        );
      }

      try {
        return await translateOnce();
      } on TranslationException catch (error) {
        if (error.code == 'translation_assets_not_installed') {
          await TranslationService.instance.prepareTranslationAssets(
            sourceLocaleIdentifier: prepared.transcriptLanguage,
            targetLocaleIdentifier: translationLanguage,
          );
          return await translateOnce();
        }
        rethrow;
      }
    } on TranslationException {
      return const {};
    }
  }

  Future<int?> _loadVideoDurationMs(String path) async {
    final controller = VideoPlayerController.file(File(path));
    try {
      await controller.initialize();
      return controller.value.duration.inMilliseconds;
    } catch (_) {
      return null;
    } finally {
      await controller.dispose();
    }
  }

  Future<void> _showLanguagePicker() async {
    final selected = await showModalBottomSheet<TranscriptionLocaleOption>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) {
        return _LanguagePickerSheet(
          locales: _supportedLocales,
          selected: _selectedLocale,
        );
      },
    );

    if (selected == null || !mounted) {
      return;
    }

    SettingsNotifier.instance.setLastTranscriptionLocale(selected.identifier);
    setState(() {
      _selectedLocale = selected;
    });
  }

  void _clearError() {
    if (_errorMessage == null) {
      return;
    }

    setState(() {
      _errorMessage = null;
    });
  }

  TranscriptionLocaleOption? _preferredLocale(
    List<TranscriptionLocaleOption> locales,
  ) {
    final savedIdentifier = SettingsNotifier.instance.lastTranscriptionLocale
        ?.toLowerCase();
    if (savedIdentifier != null && savedIdentifier.isNotEmpty) {
      for (final locale in locales) {
        if (locale.identifier.toLowerCase() == savedIdentifier) {
          return locale;
        }
      }

      final savedLanguage = savedIdentifier.split('-').first;
      for (final locale in locales) {
        final localeLanguage = locale.identifier.toLowerCase().split('-').first;
        if (localeLanguage == savedLanguage) {
          return locale;
        }
      }
    }

    return _bestMatchingLocale(locales);
  }

  TranscriptionLocaleOption? _bestMatchingLocale(
    List<TranscriptionLocaleOption> locales,
  ) {
    if (locales.isEmpty) {
      return null;
    }

    final systemTag = WidgetsBinding.instance.platformDispatcher.locale
        .toLanguageTag()
        .toLowerCase();
    final exact = locales.where(
      (locale) => locale.identifier.toLowerCase() == systemTag,
    );
    if (exact.isNotEmpty) {
      return exact.first;
    }

    final systemLanguage = systemTag.split('-').first;
    for (final locale in locales) {
      final localeLanguage = locale.identifier.toLowerCase().split('-').first;
      if (localeLanguage == systemLanguage) {
        return locale;
      }
    }

    return locales.firstWhere(
      (locale) => locale.identifier.toLowerCase().startsWith('en'),
      orElse: () => locales.first,
    );
  }

  static String _displayTitle(String fileName) {
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex <= 0) {
      return fileName;
    }
    return fileName.substring(0, dotIndex);
  }

  static String _formatBytes(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '$bytes B';
  }

  static String _formatDuration(int milliseconds) {
    final totalSeconds = milliseconds ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  static String _languageLabel(TranscriptionLocaleOption locale) {
    return '${locale.effectiveFlagEmoji} ${locale.displayName} (${languageCodeLabel(locale.identifier)})';
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _LanguagePickerSheet extends StatefulWidget {
  const _LanguagePickerSheet({required this.locales, required this.selected});

  final List<TranscriptionLocaleOption> locales;
  final TranscriptionLocaleOption? selected;

  @override
  State<_LanguagePickerSheet> createState() => _LanguagePickerSheetState();
}

class _LanguagePickerSheetState extends State<_LanguagePickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = widget.locales.where((locale) {
      final haystack = '${locale.displayName} ${locale.identifier}'
          .toLowerCase();
      return haystack.contains(_query.toLowerCase());
    }).toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: SizedBox(
          height: 520,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.localVideoPickerTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: AppLocalizations.of(context)!.practiceSearchLanguagesHint,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: results.length,
                  separatorBuilder: (_, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final locale = results[index];
                    final selected =
                        locale.identifier == widget.selected?.identifier;
                    return ListTile(
                      leading: selected
                          ? const Icon(Icons.check, size: 18)
                          : const SizedBox(width: 18),
                      title: Text(
                        _LocalVideoPracticeScreenState._languageLabel(locale),
                      ),
                      subtitle: Text(languageCodeLabel(locale.identifier)),
                      trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: locale.isInstalled
                                    ? Colors.green.withValues(alpha: 0.08)
                                    : Colors.orange.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (!locale.isInstalled) ...[
                                    Icon(Icons.download_rounded,
                                        size: 13,
                                        color: Colors.orange.shade700),
                                    const SizedBox(width: 4),
                                  ],
                                  Text(
                                    locale.isInstalled
                                        ? AppLocalizations.of(context)!.practiceTranslationInstalled
                                        : AppLocalizations.of(context)!.practiceTranslationDownload,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: locale.isInstalled
                                              ? Colors.green.shade700
                                              : Colors.orange.shade700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                      onTap: () => Navigator.of(context).pop(locale),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
