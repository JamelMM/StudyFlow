import 'dart:io';

import 'package:markdown/markdown.dart' as markdown;

const _languages = {
  'de': ('Deutsch', 'Zurück zu StudyFlow', 'Impressum', 'Datenschutzerklärung'),
  'en': ('English', 'Back to StudyFlow', 'Legal notice', 'Privacy notice'),
  'es': (
    'Español',
    'Volver a StudyFlow',
    'Aviso legal',
    'Política de privacidad',
  ),
};

const _documents = {
  'impressum.html': 'impressum.md',
  'datenschutz.html': 'privacy.md',
};

String _pagePath(String language, String file) =>
    language == 'de' ? file : 'legal/$language/$file';

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('Usage: dart run tool/pwa/build_legal_pages.dart BUILD_DIR');
    exitCode = 64;
    return;
  }

  final sources = Platform.script.resolve('../../assets/legal/');
  final output = Directory(args.single).absolute.uri;
  for (final (language, copy) in _languages.entries.map(
    (entry) => (entry.key, entry.value),
  )) {
    final (_, back, legal, privacy) = copy;
    final root = language == 'de' ? './' : '../../';
    for (final file in _documents.keys) {
      final isLegalNotice = file == 'impressum.html';
      final title = isLegalNotice ? legal : privacy;
      final otherTitle = isLegalNotice ? privacy : legal;
      final otherFile = isLegalNotice ? 'datenschutz.html' : 'impressum.html';
      final source = File.fromUri(
        sources.resolve('$language/${_documents[file]}'),
      ).readAsStringSync();
      final article = markdown.markdownToHtml(
        source,
        extensionSet: markdown.ExtensionSet.gitHubFlavored,
      );
      final languages = _languages.entries
          .map((entry) {
            final code = entry.key;
            final name = entry.value.$1;
            final href = '$root${_pagePath(code, file)}';
            final current = code == language ? ' aria-current="page"' : '';
            return '<a href="$href" lang="$code" hreflang="$code"$current>$name</a>';
          })
          .join('\n      ');

      final page = File.fromUri(output.resolve(_pagePath(language, file)));
      page.createSync(recursive: true);
      page.writeAsStringSync('''<!doctype html>
<html lang="$language">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex">
  <title>$title | StudyFlow</title>
  <link rel="icon" href="${root}favicon.png">
  <style>
    :root {
      color-scheme: light dark;
      --background: #f7f9ff;
      --foreground: #17181a;
      --accent: #304c89;
      --line: #c5cbda;
      --note: #fff3b0;
    }
    @media (prefers-color-scheme: dark) {
      :root {
        --background: #17181a;
        --foreground: #e8e9eb;
        --accent: #a7bce7;
        --line: #3a3d43;
        --note: #282d38;
      }
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      color: var(--foreground);
      background: var(--background);
      font: 16px/1.65 system-ui, sans-serif;
    }
    header, main, footer {
      max-width: 760px;
      margin-inline: auto;
      padding-inline: 20px;
    }
    header { padding-block: 20px; border-bottom: 1px solid var(--line); }
    main { padding-block: 24px; overflow-wrap: anywhere; }
    footer { padding-block: 16px; border-top: 1px solid var(--line); }
    nav { display: flex; flex-wrap: wrap; gap: 8px 16px; }
    h1 { margin: 0 0 16px; line-height: 1.2; color: var(--accent); }
    h2 { margin: 24px 0 8px; line-height: 1.25; font-size: 19px; }
    p { margin: 0 0 12px; }
    blockquote {
      margin: 0 0 20px;
      padding: 10px 14px;
      background: var(--note);
      border-inline-start: 3px solid var(--accent);
    }
    blockquote p { margin: 0; }
    a { color: var(--accent); text-underline-offset: 3px; }
    a:focus-visible { outline: 2px solid currentColor; outline-offset: 3px; }
    [aria-current="page"] { font-weight: 700; }
  </style>
</head>
<body>
  <header>
    <a href="${root}index.html">$back</a>
  </header>
  <main>
    $article
  </main>
  <footer>
    <nav aria-label="StudyFlow">
      <a href="$otherFile">$otherTitle</a>
      $languages
    </nav>
  </footer>
</body>
</html>
''');
    }
  }
  stdout.writeln('Generated six StudyFlow legal pages.');
}
