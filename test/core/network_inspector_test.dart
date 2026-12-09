import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/remote_inspection_source.dart';

void main() {
  late HttpServer server;
  late int port;

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    port = server.port;
  });

  tearDown(() async {
    await server.close(force: true);
  });

  test('traces hop-by-hop redirects and extracts HTML metadata', () async {
    server.listen((HttpRequest req) async {
      if (req.uri.path == '/short') {
        req.response.statusCode = 302;
        req.response.headers.set('location', 'http://127.0.0.1:$port/final');
        await req.response.close();
      } else if (req.uri.path == '/final') {
        req.response.statusCode = 200;
        req.response.headers.contentType = ContentType.html;
        req.response.write('''
          <!doctype html>
          <html>
            <head>
              <title>Example Destination</title>
              <meta name="description" content="Safe summary">
              <link rel="canonical" href="http://127.0.0.1:$port/final">
              <meta property="og:title" content="OG Example">
            </head>
            <body>Hello</body>
          </html>
        ''');
        await req.response.close();
      }
    });

    final source = RemoteInspectionSource();
    final result = await source.inspectDestination(
      'http://127.0.0.1:$port/short',
    );

    expect(result.hops.length, 2);
    expect(result.hops[0].statusCode, 302);
    expect(result.hops[1].statusCode, 200);
    expect(result.finalUrl, 'http://127.0.0.1:$port/final');
    expect(result.metadata?.title, 'Example Destination');
    expect(result.metadata?.description, 'Safe summary');
    expect(result.metadata?.ogTitle, 'OG Example');
    expect(result.isNonHtmlDownload, isFalse);
    expect(result.hasRedirectLoop, isFalse);
  });

  test('detects redirect loops and stops', () async {
    server.listen((HttpRequest req) async {
      req.response.statusCode = 302;
      final next = req.uri.path == '/a' ? '/b' : '/a';
      req.response.headers.set('location', 'http://127.0.0.1:$port$next');
      await req.response.close();
    });

    final source = RemoteInspectionSource();
    final result = await source.inspectDestination('http://127.0.0.1:$port/a');

    expect(result.hasRedirectLoop, isTrue);
    expect(result.hops.length, 2);
  });

  test('aborts non-HTML downloads immediately', () async {
    server.listen((HttpRequest req) async {
      req.response.statusCode = 200;
      req.response.headers.contentType = ContentType('application', 'zip');
      req.response.headers.set(
        'content-disposition',
        'attachment; filename="payload.zip"',
      );
      req.response.add([0x50, 0x4B, 0x03, 0x04]);
      await req.response.close();
    });

    final source = RemoteInspectionSource();
    final result = await source.inspectDestination(
      'http://127.0.0.1:$port/file',
    );

    expect(result.isNonHtmlDownload, isTrue);
    expect(result.contentType, 'application/zip');
    expect(result.contentDisposition, contains('payload.zip'));
    expect(result.metadata, isNull);
  });

  test('extracts page resources and JSON-LD types from HTML', () async {
    server.listen((HttpRequest req) async {
      req.response.statusCode = 200;
      req.response.headers.contentType = ContentType.html;
      req.response.write('''
        <!doctype html>
        <html>
          <head>
            <title>Resource Page</title>
            <script type="application/ld+json">{"@type": "Article"}</script>
          </head>
          <body>
            <a href="https://example.org/out">Out</a>
            <a href="https://example.org/app.apk">APK</a>
            <a href="mailto:sec@example.org">Mail</a>
            <a href="tel:+15550100">Call</a>
          </body>
        </html>
      ''');
      await req.response.close();
    });

    final source = RemoteInspectionSource();
    final result = await source.inspectDestination(
      'http://127.0.0.1:$port/res',
    );

    expect(result.resources?.outboundLinks, contains('https://example.org/out'));
    expect(
      result.resources?.downloadableFiles,
      contains('https://example.org/app.apk'),
    );
    expect(result.resources?.emails, contains('sec@example.org'));
    expect(result.resources?.phones, contains('+15550100'));
    expect(result.resources?.jsonLdTypes, contains('Article'));
  });

  test('VirusTotal lookup parses stats and handles 429', () async {
    String? requestedPath;
    server.listen((HttpRequest req) async {
      requestedPath = req.uri.path;
      if (req.headers.value('x-apikey') == 'rate-limit') {
        req.response.statusCode = 429;
        await req.response.close();
        return;
      }
      req.response.statusCode = 200;
      req.response.write('''
        {"data": {"attributes": {"last_analysis_stats": {"malicious": 2, "suspicious": 1, "harmless": 60, "undetected": 5}}}}
      ''');
      await req.response.close();
    });

    final source = RemoteInspectionSource(
      virusTotalBaseUrl: 'http://127.0.0.1:$port',
    );
    final res = await source.scanVirusTotal(
      url: 'https://www.tango.me/telugupriya04?ref_id=SdwY3o9Y',
      apiKey: 'valid-key',
    );
    expect(requestedPath, '/urls/aHR0cHM6Ly93d3cudGFuZ28ubWU');
    expect(res.malicious, 2);
    expect(res.suspicious, 1);
    expect(res.totalDetections, 3);

    final limited = await source.scanVirusTotal(
      url: 'https://example.com',
      apiKey: 'rate-limit',
    );
    expect(limited.errorMessage, contains('429'));
  });
}
