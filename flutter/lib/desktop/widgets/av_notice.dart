// AV Screen Share (Ashlar-Vellum build), changes N1 + N2 (see README-ASHLAR-VELLUM.md):
// N1: the customer-facing privacy / ITAR notice, Robert's Decision A text verbatim, shown
//     clearly and boldly on the first screen of the incoming-only window.
// N2: the AGPL-3.0 line "based on RustDesk · source & licence" and its notices dialog
//     (copyright, no-warranty, licence, where the complete source is).
// English only for now. Permanent for the AV build.
import 'package:flutter/material.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:url_launcher/url_launcher.dart';

/// Complete corresponding source of this build (AGPL-3.0 section 6). The same source is
/// also published as a zip next to each download and shipped inside the app.
const String kAvSourceUrl =
    'https://github.com/Robert-Bou-Infinite-Compute/rustdesk-av';
const String kAgplUrl = 'https://www.gnu.org/licenses/agpl-3.0.html';

/// Holder of the copyright in the Ashlar-Vellum changes (to confirm with Robert).
const String kAvCopyrightHolder = 'Ashlar-Vellum';

/// N1: Robert's Decision A notice (2026-12-01), verbatim. Do not reword without his OK:
/// it is a claim on the customer's screen.
Widget buildAvPrivacyNotice(BuildContext context) {
  final base = Theme.of(context)
      .textTheme
      .bodyMedium
      ?.copyWith(fontSize: 12, height: 1.35);
  const bold = TextStyle(fontWeight: FontWeight.bold);
  return Container(
    margin: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 4),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      border: Border.all(color: MyTheme.accent, width: 2),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text.rich(
      TextSpan(style: base, children: const [
        TextSpan(
            text: 'Your session is private.\n',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        TextSpan(
            text: 'Ashlar-Vellum uses reasonable commercial efforts to keep '
                'support sessions confidential, including '),
        TextSpan(text: 'end-to-end encryption', style: bold),
        TextSpan(text: ' of the session and '),
        TextSpan(text: 'encryption of any recording', style: bold),
        TextSpan(text: ' we make.\n'),
        TextSpan(
            text: 'Our support team works worldwide. This application is not '
                'compatible with ITAR requirements.',
            style: bold),
        TextSpan(text: ' Do not show ITAR-controlled data during a session.\n'),
        TextSpan(
            text: "(If you don't know what ITAR is, it is not something you "
                'need to worry about.)',
            style: TextStyle(fontStyle: FontStyle.italic)),
      ]),
    ),
  );
}

/// N2: the always-visible AGPL line; tapping it opens [showAvNoticesDialog].
Widget buildAvSourceLine(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 12, right: 12, top: 6),
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => showAvNoticesDialog(context),
        child: Opacity(
          opacity: 0.7,
          child: Text(
            'Ashlar-Vellum Screen Share · based on RustDesk (AGPL-3.0) · '
            'source & licence',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10, decoration: TextDecoration.underline),
          ),
        ),
      ),
    ),
  );
}

/// N2: the appropriate legal notices (AGPL-3.0 sections 0 and 5(d)).
Future<void> showAvNoticesDialog(BuildContext context) async {
  final version = await bind.mainGetVersion();
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Ashlar-Vellum Screen Share'),
      content: SingleChildScrollView(
        child: SelectableText(
          'AV Screen Share $version is Ashlar-Vellum\'s build of RustDesk.\n\n'
          'Copyright © Purslane Tech Pte. Ltd. and the RustDesk contributors. '
          'Changes copyright © $kAvCopyrightHolder.\n\n'
          'This program is free software: you can redistribute it and/or '
          'modify it under the terms of the GNU Affero General Public License, '
          'version 3, as published by the Free Software Foundation.\n\n'
          'This program is distributed in the hope that it will be useful, '
          'but WITHOUT ANY WARRANTY; without even the implied warranty of '
          'MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU '
          'Affero General Public License for more details.\n\n'
          'Complete source code: $kAvSourceUrl\n'
          'The same source is published next to each download and included '
          'inside this app.',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => launchUrl(Uri.parse(kAvSourceUrl)),
          child: const Text('Source code'),
        ),
        TextButton(
          onPressed: () => launchUrl(Uri.parse(kAgplUrl)),
          child: const Text('Licence'),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}
