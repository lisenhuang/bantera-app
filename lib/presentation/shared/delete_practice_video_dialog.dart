import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'adaptive_overlays.dart';

Future<bool?> confirmDeletePracticeVideo(BuildContext context, String title) {
  final l10n = AppLocalizations.of(context)!;
  return showBanteraDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(l10n.createDeleteSavedVideoTitle),
      content: Text(l10n.createDeleteSavedVideoBody(title)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(dialog).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(dialog, true),
          child: Text(l10n.deleteLabel),
        ),
      ],
    ),
  );
}
