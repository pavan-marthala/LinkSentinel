import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/network/network_inspector.dart';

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

    final inspector = NetworkInspector();
    final result = await inspector.inspect('http://127.0.0.1:$port/short');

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

    final inspector = NetworkInspector();
    final result = await inspector.inspect('http://127.0.0.1:$port/a');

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

    final inspector = NetworkInspector();
    final result = await inspector.inspect('http://127.0.0.1:$port/file');

    expect(result.isNonHtmlDownload, isTrue);
    expect(result.contentType, 'application/zip');
    expect(result.contentDisposition, contains('payload.zip'));
    expect(result.metadata, isNull);
  });
}
