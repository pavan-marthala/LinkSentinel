import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:html/parser.dart' as html_parser;
import 'package:injectable/injectable.dart';

import '../model/inspection_models.dart';

@lazySingleton
class RemoteInspectionSource {
  @factoryMethod
  factory RemoteInspectionSource.create() => RemoteInspectionSource();

  RemoteInspectionSource({
    this.maxHops = 10,
    this.timeout = const Duration(seconds: 8),
    this.maxBodyBytes = 2 * 1024 * 1024,
    this.virusTotalBaseUrl = 'https://www.virustotal.com/api/v3',
  });

  final int maxHops;
  final Duration timeout;
  final int maxBodyBytes;
  final String virusTotalBaseUrl;

  Future<NetworkInspectionResult> inspectDestination(String url) async {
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
        final (metadata, resources) = _extractMetadataAndResources(
          htmlText,
          uri,
        );
        final ips = await _lookupIps(uri.host);

        return NetworkInspectionResult(
          initialUrl: url,
          finalUrl: currentUrl,
          hops: hops,
          finalStatusCode: status,
          contentType: mime,
          contentDisposition: disposition,
          tlsSummary: latestTls,
          resolvedIps: ips,
          metadata: metadata,
          resources: resources,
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

  Future<VirusTotalResult> scanVirusTotal({
    required String url,
    required String apiKey,
  }) async {
    final trimmedKey = apiKey.trim();
    if (trimmedKey.isEmpty) {
      return const VirusTotalResult(
        errorMessage: 'VirusTotal API key is not configured.',
      );
    }

    final parsed = Uri.tryParse(url.trim());
    final lookupUrl =
        (parsed != null && parsed.hasScheme && parsed.host.isNotEmpty)
        ? '${parsed.scheme}://${parsed.host}'
        : url.trim();
    final id = base64Url.encode(utf8.encode(lookupUrl)).replaceAll('=', '');
    final endpoint = Uri.parse('$virusTotalBaseUrl/urls/$id');
    final client = HttpClient()..connectionTimeout = timeout;

    try {
      final request = await client.getUrl(endpoint);
      request.headers.set('x-apikey', trimmedKey);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close();
      final body = await utf8.decodeStream(response);

      if (response.statusCode == 404) {
        return const VirusTotalResult(notFound: true);
      }
      if (response.statusCode == 429) {
        return const VirusTotalResult(
          errorMessage:
              'VirusTotal rate limit exceeded (429). Try again shortly.',
        );
      }
      if (response.statusCode != 200) {
        return VirusTotalResult(
          errorMessage: 'VirusTotal returned HTTP ${response.statusCode}.',
        );
      }

      final json = jsonDecode(body) as Map<String, dynamic>;
      final data = json['data'] as Map<String, dynamic>?;
      final attrs = data?['attributes'] as Map<String, dynamic>?;
      final stats = attrs?['last_analysis_stats'] as Map<String, dynamic>?;

      return VirusTotalResult(
        malicious: (stats?['malicious'] as num?)?.toInt() ?? 0,
        suspicious: (stats?['suspicious'] as num?)?.toInt() ?? 0,
        harmless: (stats?['harmless'] as num?)?.toInt() ?? 0,
        undetected: (stats?['undetected'] as num?)?.toInt() ?? 0,
      );
    } catch (e) {
      return VirusTotalResult(errorMessage: 'VirusTotal lookup failed: $e');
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
      onError: (_) {
        if (!completer.isCompleted) completer.complete(buffer);
      },
      cancelOnError: true,
    );

    return completer.future.timeout(
      timeout,
      onTimeout: () {
        sub.cancel();
        return buffer;
      },
    );
  }

  static Future<List<String>> _lookupIps(String host) async {
    if (host.isEmpty) return const [];
    try {
      final addrs = await InternetAddress.lookup(host)
          .timeout(const Duration(seconds: 3));
      return addrs.map((a) => a.address).toSet().toList();
    } catch (_) {
      return const [];
    }
  }

  static final Set<String> _downloadExtensions = {
    '.apk',
    '.zip',
    '.rar',
    '.7z',
    '.exe',
    '.msi',
    '.dmg',
    '.pkg',
    '.deb',
    '.rpm',
    '.pdf',
    '.tar',
    '.gz',
    '.iso',
  };

  static (PageMetadata, PageResources) _extractMetadataAndResources(
    String htmlText,
    Uri baseUri,
  ) {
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

    final outbound = <String>{};
    final downloads = <String>{};
    final emails = <String>{};
    final phones = <String>{};

    for (final anchor in doc.querySelectorAll('a[href]')) {
      final href = anchor.attributes['href']?.trim();
      if (href == null || href.isEmpty || href.startsWith('#')) continue;
      if (href.toLowerCase().startsWith('mailto:')) {
        emails.add(href.substring(7).split('?').first);
        continue;
      }
      if (href.toLowerCase().startsWith('tel:')) {
        phones.add(href.substring(4));
        continue;
      }
      final resolved = baseUri.resolve(href);
      if (resolved.scheme != 'http' && resolved.scheme != 'https') continue;
      final resolvedStr = resolved.toString();
      final lowerPath = resolved.path.toLowerCase();
      if (_downloadExtensions.any((ext) => lowerPath.endsWith(ext))) {
        if (downloads.length < 30) downloads.add(resolvedStr);
      } else {
        if (outbound.length < 50) outbound.add(resolvedStr);
      }
    }

    final jsonLdTypes = <String>{};
    for (final script in doc.querySelectorAll(
      'script[type="application/ld+json"]',
    )) {
      try {
        final decoded = jsonDecode(script.text);
        if (decoded is Map<String, dynamic> && decoded['@type'] != null) {
          jsonLdTypes.add(decoded['@type'].toString());
        } else if (decoded is List) {
          for (final item in decoded) {
            if (item is Map<String, dynamic> && item['@type'] != null) {
              jsonLdTypes.add(item['@type'].toString());
            }
          }
        }
      } catch (_) {}
    }

    return (
      PageMetadata(
        title: title,
        description: description,
        canonicalUrl: canonical,
        ogTitle: ogTitle,
        ogDescription: ogDescription,
      ),
      PageResources(
        outboundLinks: outbound.toList(),
        downloadableFiles: downloads.toList(),
        emails: emails.toList(),
        phones: phones.toList(),
        jsonLdTypes: jsonLdTypes.toList(),
      ),
    );
  }
}
