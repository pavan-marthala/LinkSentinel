import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/local_inspection_engine.dart';
import 'package:link_sentinel/core/features/inspector/data/model/inspection_models.dart';

void main() {
  group('PunycodeDecoder', () {
    test('decodes Punycode labels and detects mixed-script homographs', () {
      final decoded = PunycodeDecoder.decodeDomain('xn--pple-43d.com');
      expect(decoded, isNot('xn--pple-43d.com'));
      expect(PunycodeDecoder.containsNonAscii(decoded), isTrue);
      expect(PunycodeDecoder.hasMixedConfusableScripts(decoded), isTrue);
    });

    test('does not flag pure ASCII domain as mixed-script', () {
      expect(PunycodeDecoder.decodeDomain('example.com'), 'example.com');
      expect(PunycodeDecoder.hasMixedConfusableScripts('example.com'), isFalse);
    });
  });

  group('UrlParser', () {
    test('parses standard HTTPS URL components', () {
      final parsed = UrlParser.parse(
        'https://example.com:8443/path/to/page?foo=bar&empty#sec',
      );
      expect(parsed.isValid, isTrue);
      expect(parsed.scheme, 'https');
      expect(parsed.host, 'example.com');
      expect(parsed.port, 8443);
      expect(parsed.path, '/path/to/page');
      expect(parsed.fragment, 'sec');
      expect(parsed.queryParams.length, 2);
      expect(parsed.queryParams[0].key, 'foo');
      expect(parsed.queryParams[0].value, 'bar');
      expect(parsed.isIpLiteral, isFalse);
      expect(parsed.hasUserInfo, isFalse);
    });

    test('flags userinfo, IP-literal, and double encoding', () {
      final parsed = UrlParser.parse(
        'http://admin:secret@192.168.1.10/login?next=%252Fhome',
      );
      expect(parsed.isValid, isTrue);
      expect(parsed.hasUserInfo, isTrue);
      expect(parsed.userInfo, 'admin:secret');
      expect(parsed.isIpLiteral, isTrue);
      expect(parsed.isHttp, isTrue);
      expect(parsed.hasDoubleEncoding, isTrue);
    });

    test('rejects unsupported schemes and empty input gracefully', () {
      expect(UrlParser.parse('').isValid, isFalse);
      final js = UrlParser.parse('javascript:alert(1)');
      expect(js.isValid, isFalse);
    });
  });

  group('UrlCleaner & RiskEvaluator', () {
    late UrlCleaner cleaner;

    setUpAll(() {
      final clearUrls = File('assets/rulesets/clearurls.min.json')
          .readAsStringSync();
      final localRules = File('assets/rulesets/local_rules.json')
          .readAsStringSync();
      cleaner = UrlCleaner.fromJsonStrings(
        clearUrlsJson: clearUrls,
        localRulesJson: localRules,
      );
    });

    test('strips tracking parameters and preserves functional parameters', () {
      final parsed = UrlParser.parse(
        'https://example.com/article?id=42&utm_source=whatsapp&fbclid=xyz123',
      );
      final diff = cleaner.process(parsed);
      expect(diff.wasModified, isTrue);
      expect(diff.removedParams.map((p) => p.key), ['utm_source', 'fbclid']);
      expect(diff.cleanedUrl, 'https://example.com/article?id=42');
    });

    test('leaves clean URLs unmodified', () {
      final parsed = UrlParser.parse('https://dart.dev/guides');
      final diff = cleaner.process(parsed);
      expect(diff.wasModified, isFalse);
      expect(diff.cleanedUrl, 'https://dart.dev/guides');

      final risk = RiskEvaluator.evaluate(parsed: parsed, diff: diff);
      expect(risk.level, RiskLevel.low);
      expect(risk.summary, contains('does not guarantee'));
    });

    test('elevates risk for homograph, userinfo, and shorteners', () {
      final homograph = UrlParser.parse('https://xn--pple-43d.com/login');
      final hDiff = cleaner.process(homograph);
      final hRisk = RiskEvaluator.evaluate(parsed: homograph, diff: hDiff);
      expect(hRisk.level, RiskLevel.critical);

      final shortener = UrlParser.parse('https://bit.ly/3abcXYZ');
      final sDiff = cleaner.process(shortener);
      expect(sDiff.isShortener, isTrue);
      final sRisk = RiskEvaluator.evaluate(parsed: shortener, diff: sDiff);
      expect(sRisk.level, RiskLevel.medium);
    });
  });

  group('WrapperUnwrapper', () {
    test('unwraps Google, Facebook, and SafeLinks wrappers locally', () {
      final fb = WrapperUnwrapper.unwrap(
        'https://l.facebook.com/l.php?u=https%3A%2F%2Fexample.com%2Fpost%3Futm_source%3Dfb',
      );
      expect(fb.wasUnwrapped, isTrue);
      expect(fb.unwrappedUrl, 'https://example.com/post?utm_source=fb');
      expect(fb.wrapperNames, ['Meta Link Shim']);

      final google = WrapperUnwrapper.unwrap(
        'https://www.google.com/url?q=https%3A%2F%2Fdart.dev%2Fguides',
      );
      expect(google.wasUnwrapped, isTrue);
      expect(google.unwrappedUrl, 'https://dart.dev/guides');

      final safe = WrapperUnwrapper.unwrap(
        'https://nam12.safelinks.protection.outlook.com/?url=https%3A%2F%2Fexample.org%2Flogin',
      );
      expect(safe.wasUnwrapped, isTrue);
      expect(safe.unwrappedUrl, 'https://example.org/login');
    });

    test('leaves non-wrapper URLs unchanged', () {
      final plain = WrapperUnwrapper.unwrap('https://example.com/article?id=1');
      expect(plain.wasUnwrapped, isFalse);
      expect(plain.unwrappedUrl, 'https://example.com/article?id=1');
    });
  });
}
