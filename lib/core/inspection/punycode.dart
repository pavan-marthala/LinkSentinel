/// RFC 3492 Punycode decoder and Unicode script inspection helpers.
class PunycodeDecoder {
  static const int _base = 36;
  static const int _tMin = 1;
  static const int _tMax = 26;
  static const int _skew = 38;
  static const int _damp = 700;
  static const int _initialBias = 72;
  static const int _initialN = 128;
  static const String _delimiter = '-';

  /// Decodes a Punycode-encoded domain (e.g. `xn--pple-43d.com`) into Unicode.
  /// Returns the original label if decoding fails.
  static String decodeDomain(String host) {
    if (!host.toLowerCase().contains('xn--')) return host;
    return host
        .split('.')
        .map((label) {
          if (label.toLowerCase().startsWith('xn--')) {
            return _decodeLabel(label.substring(4)) ?? label;
          }
          return label;
        })
        .join('.');
  }

  /// Checks whether [unicodeHost] mixes Latin with Cyrillic or Greek characters,
  /// a common homograph spoofing indicator.
  static bool hasMixedConfusableScripts(String unicodeHost) {
    var hasLatin = false;
    var hasCyrillic = false;
    var hasGreek = false;

    for (final rune in unicodeHost.runes) {
      if ((rune >= 0x0041 && rune <= 0x005A) ||
          (rune >= 0x0061 && rune <= 0x007A)) {
        hasLatin = true;
      } else if (rune >= 0x0400 && rune <= 0x04FF) {
        hasCyrillic = true;
      } else if (rune >= 0x0370 && rune <= 0x03FF) {
        hasGreek = true;
      }
    }

    final scriptCount =
        (hasLatin ? 1 : 0) + (hasCyrillic ? 1 : 0) + (hasGreek ? 1 : 0);
    return scriptCount > 1;
  }

  /// Checks whether [unicodeHost] contains any non-ASCII characters.
  static bool containsNonAscii(String unicodeHost) {
    return unicodeHost.runes.any((r) => r > 0x7F);
  }

  static String? _decodeLabel(String input) {
    final output = <int>[];
    var n = _initialN;
    var i = 0;
    var bias = _initialBias;

    final basicEnd = input.lastIndexOf(_delimiter);
    var consumeIndex = 0;
    if (basicEnd > 0) {
      for (var j = 0; j < basicEnd; j++) {
        final code = input.codeUnitAt(j);
        if (code >= 0x80) return null;
        output.add(code);
      }
      consumeIndex = basicEnd + 1;
    }

    while (consumeIndex < input.length) {
      final oldI = i;
      var w = 1;
      for (var k = _base; ; k += _base) {
        if (consumeIndex >= input.length) return null;
        final digit = _decodeDigit(input.codeUnitAt(consumeIndex++));
        if (digit < 0) return null;
        i += digit * w;
        final t = k <= bias
            ? _tMin
            : (k >= bias + _tMax ? _tMax : k - bias);
        if (digit < t) break;
        w *= _base - t;
      }
      final len = output.length + 1;
      bias = _adapt(i - oldI, len, oldI == 0);
      n += i ~/ len;
      i %= len;
      output.insert(i, n);
      i++;
    }

    return String.fromCharCodes(output);
  }

  static int _decodeDigit(int cp) {
    if (cp >= 0x30 && cp <= 0x39) return cp - 0x30 + 26; // 0-9
    if (cp >= 0x41 && cp <= 0x5A) return cp - 0x41; // A-Z
    if (cp >= 0x61 && cp <= 0x7A) return cp - 0x61; // a-z
    return -1;
  }

  static int _adapt(int delta, int numPoints, bool firstTime) {
    var d = firstTime ? delta ~/ _damp : delta >> 1;
    d += d ~/ numPoints;
    var k = 0;
    while (d > ((_base - _tMin) * _tMax) ~/ 2) {
      d ~/= _base - _tMin;
      k += _base;
    }
    return k + (((_base - _tMin + 1) * d) ~/ (d + _skew));
  }
}
