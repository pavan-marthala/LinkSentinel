import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:html/parser.dart' as html_parser;

import '../inspection/risk_evaluator.dart';

class RedirectHop {
  const RedirectHop({
    required this.url,
    required this.statusCode,
    this.locationHeader,
  });

  final String url;
  final int statusCode;
  final String? locationHeader;
}

class TlsSummary {
  const TlsSummary({
    required this.subject,
    required this.issuer,
    required this.startValidity,
    required this.endValidity,
  });

  final String subject;
  final String issuer;
  final DateTime startValidity;
  final DateTime endValidity;
}

class PageMetadata {
  const PageMetadata({
    this.title,
    this.description,
    this.canonicalUrl,
    this.ogTitle,
    this.ogDescription,
  });

  final String? title;
  final String? description;
  final String? canonicalUrl;
  final String? ogTitle;
  final String? ogDescription;
}

class NetworkInspectionResult {
  const NetworkInspectionResult({
    required this.initialUrl,
    required this.finalUrl,
    required this.hops,
    this.finalStatusCode,
    this.contentType,
    this.contentDisposition,
    this.isNonHtmlDownload = false,
    this.exceededRedirectLimit = false,
    this.hasRedirectLoop = false,
    this.hasTlsError = false,
    this.tlsErrorDetail,
    this.tlsSummary,
    this.metadata,
    this.errorMessage,
  });

  final String initialUrl;
  final String finalUrl;
  final List<RedirectHop> hops;
  final int? finalStatusCode;
  final String? contentType;
  final String? contentDisposition;
  final bool isNonHtmlDownload;
  final bool exceededRedirectLimit;
  final bool hasRedirectLoop;
  final bool hasTlsError;
  final String? tlsErrorDetail;
  final TlsSummary? tlsSummary;
  final PageMetadata? metadata;
  final String? errorMessage;

  NetworkRiskSignals toRiskSignals() {
    return NetworkRiskSignals(
      hasTlsError: hasTlsError,
      tlsErrorDetail: tlsErrorDetail,
      exceededRedirectLimit: exceededRedirectLimit,
      hasRedirectLoop: hasRedirectLoop,
      isNonHtmlDownload: isNonHtmlDownload,
      contentType: contentType,
    );
  }
}

/// Bounded, cookie-free, non-JS on-device HTTP/TLS/HTML inspector.
class NetworkInspector {
  NetworkInspector({
    this.maxHops = 10,
    this.timeout = const Duration(seconds: 8),
    this.maxBodyBytes = 2 * 1024 * 1024,
  });

  final int maxHops;
  final Duration timeout;
  final int maxBodyBytes;

  Future<NetworkInspectionResult> inspect(String url) async {
    final client = HttpClient()
      ..connectionTimeout = timeout
      ..autoUncompress = true;

    final hops = <RedirectHop>[];
    final visited = <String>{};
    var currentUrl = url;
    TlsSummary? latestTls;

    try {
      for (var hopIndex = 0; hopIndex <= maxHops; hopIndex++) {
        final uri = Uri.tryParse(currentUrl);
        if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
          return NetworkInspectionResult(
            initialUrl: url,
            finalUrl: currentUrl,
            hops: hops,
            errorMessage: 'Blocked non-HTTP(S) redirect target: $currentUrl',
          );
        }

        if (!visited.add(currentUrl)) {
          return NetworkInspectionResult(
            initialUrl: url,
            finalUrl: currentUrl,
            hops: hops,
            hasRedirectLoop: true,
            tlsSummary: latestTls,
            errorMessage: 'Redirect loop detected at $currentUrl',
          );
        }

        final request = await client.getUrl(uri).timeout(timeout);
        request.followRedirects = false;
        request.headers.set(
          HttpHeaders.userAgentHeader,
          'LinkSentinel/1.0 (Local Inspector)',
        );
        // Never send cookies.
        request.cookies.clear();

        final response = await request.close().timeout(timeout);

        final cert = response.certificate;
        if (cert != null) {
          latestTls = TlsSummary(
            subject: cert.subject,
            issuer: cert.issuer,
            startValidity: cert.startValidity,
            endValidity: cert.endValidity,
          );
        }

        final status = response.statusCode;
        final location = response.headers.value(HttpHeaders.locationHeader);

        if (_isRedirect(status) && location != null && location.isNotEmpty) {
          await response.drain<void>().catchError((_) {});
          hops.add(
            RedirectHop(
              url: currentUrl,
              statusCode: status,
              locationHeader: location,
            ),
          );

          if (hopIndex == maxHops) {
            return NetworkInspectionResult(
              initialUrl: url,
              finalUrl: currentUrl,
              hops: hops,
              finalStatusCode: status,
              exceededRedirectLimit: true,
              tlsSummary: latestTls,
              errorMessage: 'Exceeded maximum redirect limit ($maxHops hops).',
            );
          }

          currentUrl = uri.resolve(location).toString();
          continue;
        }

        hops.add(RedirectHop(url: currentUrl, statusCode: status));

        final mime = response.headers.contentType?.mimeType.toLowerCase();
        final disposition = response.headers.value('content-disposition');
        final isHtml =
            mime == null ||
            mime == 'text/html' ||
            mime == 'application/xhtml+xml';

        if (!isHtml) {
          await response.drain<void>().catchError((_) {});
          return NetworkInspectionResult(
            initialUrl: url,
            finalUrl: currentUrl,
            hops: hops,
            finalStatusCode: status,
            contentType: mime,
            contentDisposition: disposition,
            isNonHtmlDownload: true,
            tlsSummary: latestTls,
          );
        }

        final bodyBytes = await _readBoundedBody(response);
        final htmlText = utf8.decode(bodyBytes, allowMalformed: true);
        final metadata = _extractMetadata(htmlText);

        return NetworkInspectionResult(
          initialUrl: url,
          finalUrl: currentUrl,
          hops: hops,
          finalStatusCode: status,
          contentType: mime,
          contentDisposition: disposition,
          tlsSummary: latestTls,
          metadata: metadata,
        );
      }

      return NetworkInspectionResult(
        initialUrl: url,
        finalUrl: currentUrl,
        hops: hops,
        exceededRedirectLimit: true,
        tlsSummary: latestTls,
      );
    } on HandshakeException catch (e) {
      return NetworkInspectionResult(
        initialUrl: url,
        finalUrl: currentUrl,
        hops: hops,
        hasTlsError: true,
        tlsErrorDetail: e.message,
        tlsSummary: latestTls,
        errorMessage: 'TLS handshake failed: ${e.message}',
      );
    } on TlsException catch (e) {
      return NetworkInspectionResult(
        initialUrl: url,
        finalUrl: currentUrl,
        hops: hops,
        hasTlsError: true,
        tlsErrorDetail: e.message,
        tlsSummary: latestTls,
        errorMessage: 'TLS error: ${e.message}',
      );
    } on TimeoutException {
      return NetworkInspectionResult(
        initialUrl: url,
        finalUrl: currentUrl,
        hops: hops,
        tlsSummary: latestTls,
        errorMessage: 'Connection timed out after ${timeout.inSeconds}s.',
      );
    } on SocketException catch (e) {
      return NetworkInspectionResult(
        initialUrl: url,
        finalUrl: currentUrl,
        hops: hops,
        tlsSummary: latestTls,
        errorMessage: 'Network error: ${e.message}',
      );
    } finally {
      client.close(force: true);
    }
  }

  static bool _isRedirect(int statusCode) {
    return statusCode == 301 ||
        statusCode == 302 ||
        statusCode == 303 ||
        statusCode == 307 ||
        statusCode == 308;
  }

  Future<List<int>> _readBoundedBody(HttpClientResponse response) async {
    final buffer = <int>[];
    final completer = Completer<List<int>>();
    late StreamSubscription<List<int>> sub;

    sub = response.listen(
      (chunk) {
        final remaining = maxBodyBytes - buffer.length;
        if (remaining <= 0) {
          sub.cancel();
          if (!completer.isCompleted) completer.complete(buffer);
          return;
        }
        if (chunk.length <= remaining) {
          buffer.addAll(chunk);
        } else {
          buffer.addAll(chunk.sublist(0, remaining));
          sub.cancel();
          if (!completer.isCompleted) completer.complete(buffer);
        }
      },
      onDone: () {
        if (!completer.isCompleted) completer.complete(buffer);
      },
      onError: (Object err) {
        if (!completer.isCompleted) completer.complete(buffer);
      },
      cancelOnError: true,
    );

    return completer.future.timeout(timeout, onTimeout: () {
      sub.cancel();
      return buffer;
    });
  }

  static PageMetadata _extractMetadata(String htmlText) {
    final doc = html_parser.parse(htmlText);
    String? clean(String? value) {
      final t = value?.trim();
      return (t == null || t.isEmpty) ? null : t;
    }

    final title = clean(doc.querySelector('title')?.text);
    final description = clean(
      doc.querySelector('meta[name="description"]')?.attributes['content'],
    );
    final canonical = clean(
      doc.querySelector('link[rel="canonical"]')?.attributes['href'],
    );
    final ogTitle = clean(
      doc.querySelector('meta[property="og:title"]')?.attributes['content'],
    );
    final ogDescription = clean(
      doc
          .querySelector('meta[property="og:description"]')
          ?.attributes['content'],
    );

    return PageMetadata(
      title: title,
      description: description,
      canonicalUrl: canonical,
      ogTitle: ogTitle,
      ogDescription: ogDescription,
    );
  }
}
