//!AI GENERATED CODE

import 'package:html/dom.dart';
import 'package:html/parser.dart' as html_parser;

/// Extracts readable text from HTML and collects resolved links.
String extractReadableContent(String html, Uri baseUri) {
  final document = html_parser.parse(html);
  _removeNoise(document);

  final text = _collectText(document.body);
  final links = _collectLinks(document, baseUri);

  final buffer = StringBuffer();
  if (text.isNotEmpty) {
    buffer.writeln(text);
  }
  if (links.isNotEmpty) {
    if (buffer.isNotEmpty) {
      buffer.writeln();
    }
    buffer.writeln('Links:');
    for (final link in links) {
      buffer.writeln('- $link');
    }
  }

  return buffer.toString().trim();
}

void _removeNoise(Document document) {
  document
      .querySelectorAll('script,style,noscript,template,meta,link')
      .forEach((element) => element.remove());
}

String _collectText(Node? node) {
  if (node == null) {
    return '';
  }

  final buffer = StringBuffer();
  void walk(Node current) {
    if (current is Text) {
      final cleaned = _normalizeWhitespace(current.text);
      if (cleaned.isNotEmpty) {
        buffer.write('$cleaned ');
      }
      return;
    }

    if (current is Element) {
      final isBlock = _isBlockLevel(current.localName);
      if (isBlock && buffer.isNotEmpty) {
        buffer.write('\n');
      }
      for (final child in current.nodes) {
        walk(child);
      }
      if (isBlock) {
        buffer.write('\n');
      }
    }
  }

  walk(node);

  return buffer
      .toString()
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .join('\n');
}

List<String> _collectLinks(Document document, Uri baseUri) {
  final seen = <String>{};
  final links = <String>[];

  for (final anchor in document.querySelectorAll('a[href]')) {
    final rawHref = anchor.attributes['href'];
    if (rawHref == null || rawHref.isEmpty) {
      continue;
    }

    final resolved = _resolveLink(baseUri, rawHref);
    if (resolved == null) {
      continue;
    }

    final label = _normalizeWhitespace(anchor.text);
    final entry = label.isEmpty ? resolved : '$label - $resolved';
    if (seen.add(entry)) {
      links.add(entry);
    }
  }

  return links;
}

bool _isBlockLevel(String? tag) {
  const blockTags = {
    'article',
    'aside',
    'blockquote',
    'body',
    'br',
    'div',
    'footer',
    'form',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'header',
    'hr',
    'li',
    'main',
    'nav',
    'ol',
    'p',
    'pre',
    'section',
    'table',
    'td',
    'th',
    'tr',
    'ul',
  };

  return tag != null && blockTags.contains(tag.toLowerCase());
}

String _normalizeWhitespace(String value) {
  return value.replaceAll(RegExp(r'\s+'), ' ').trim();
}

String? _resolveLink(Uri baseUri, String href) {
  try {
    return baseUri.resolve(href).toString();
  } catch (_) {
    return null;
  }
}
