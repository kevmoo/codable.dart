/// Exception and diagnostic definitions for serialization errors.
library;

/// Programmatic category of a [CodableException].
enum CodableErrorKind {
  /// A required field or discriminator key was absent (or null where required).
  missingKey,

  /// An observed value had an incompatible type or structural kind.
  typeMismatch,

  /// A polymorphic discriminator tag did not match any registered subtype.
  unknownSubtype,

  /// A value had the expected structural type but violated a semantic
  /// constraint (for example, out-of-range byte, invalid enum name, or
  /// malformed Base64).
  invalidValue,

  /// A keyed object contained a duplicate key for a single-value field.
  duplicateKey,

  /// A format-level wire or syntax error (such as malformed input, unexpected
  /// trailing bytes, or nesting/alias limits).
  formatError,

  /// An uncategorized serialization or deserialization error.
  other,
}

/// Canonical serialization and deserialization exception carrying structured
/// path context.
class CodableException implements Exception {
  /// Human-readable explanation of the serialization or deserialization
  /// failure.
  final String message;

  /// Programmatic category identifying the class of failure.
  final CodableErrorKind kind;

  /// Hierarchical token path leading to the failure site (e.g.
  /// `['users', 0, 'email']`).
  final List<Object> path;

  /// Optional offending scalar or value observed at the failure site (e.g. an
  /// unparsed `String` literal, out-of-range `int`, or mismatched `Object`),
  /// allowing callers to inspect the value directly without parsing quotes out
  /// of [message].
  ///
  /// Never holds an entire multi-value document buffer.
  final Object? actualValue;

  /// Optional underlying cause (e.g. `FormatException`, `TypeError`).
  final Object? underlyingError;

  /// Creates a [CodableException] with a [message], optional [kind], token
  /// [path], offending [actualValue], and [underlyingError].
  const CodableException(
    this.message, {
    this.kind = CodableErrorKind.other,
    this.path = const [],
    this.actualValue,
    this.underlyingError,
  });

  /// Creates an exception for a missing required property.
  factory CodableException.missingKey(
    String key, {
    List<Object> path = const [],
  }) => CodableException(
    'Missing required key: "$key"',
    kind: CodableErrorKind.missingKey,
    path: [...path, key],
  );

  /// Creates an exception for a field type mismatch.
  factory CodableException.typeMismatch({
    required Type expectedType,
    required Object? actualValue,
    List<Object> path = const [],
  }) => CodableException(
    'Expected value of type $expectedType but got ${actualValue.runtimeType} '
    '($actualValue)',
    kind: CodableErrorKind.typeMismatch,
    path: path,
    actualValue: actualValue,
  );

  /// Creates an exception for an unknown polymorphic subtype tag.
  factory CodableException.unknownSubtype({
    required String discriminatorKey,
    required String subtypeValue,
    List<Object> path = const [],
  }) => CodableException(
    'Unknown polymorphic subtype "$subtypeValue" for discriminator '
    '"$discriminatorKey"',
    kind: CodableErrorKind.unknownSubtype,
    path: [...path, discriminatorKey],
    actualValue: subtypeValue,
  );

  /// Returns a copy of this exception with [path] replacing the current token
  /// path while preserving [message], [kind], [actualValue], and
  /// [underlyingError].
  ///
  /// Format-specific subclasses (such as `YamlCodableException` or
  /// `TomlCodableException`) should override this method to preserve format
  /// location metadata.
  CodableException copyWithPath(List<Object> path) => CodableException(
    message,
    kind: kind,
    path: path,
    actualValue: actualValue,
    underlyingError: underlyingError,
  );

  /// Formats the hierarchical token path as a dot/bracket navigation string
  /// (e.g. `users[0].email`).
  String get formattedPath {
    if (path.isEmpty) return '';
    final buffer = StringBuffer();
    for (var i = 0; i < path.length; i++) {
      final segment = path[i];
      if (segment is int) {
        buffer.write('[$segment]');
      } else {
        if (buffer.isNotEmpty) buffer.write('.');
        buffer.write(segment);
      }
    }
    return buffer.toString();
  }

  @override
  String toString() {
    final buffer = StringBuffer('CodableException: ');
    buffer.write(message);
    final p = formattedPath;
    if (p.isNotEmpty) {
      buffer.write(' at path $p');
    }
    if (underlyingError != null) {
      buffer.write(' (caused by: $underlyingError)');
    }
    return buffer.toString();
  }
}
