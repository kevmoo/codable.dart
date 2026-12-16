// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// Analyzed, runnable examples backing the `package:snippets` code blocks in
/// the root `README.md` and `pkgs/codable/README.md`.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:codable/codable_json.dart';
import 'package:codable/codable_object.dart';

import 'generic_response_example.dart';
import 'polymorphic_example.dart';

// #region manual_codable
class Point {
  final double x;
  final double y;
  final String? label;

  const Point({required this.x, required this.y, this.label});
}

final class PointCodable implements Codable<Point> {
  const PointCodable();

  static final KeyOptions _options = KeyOptions(['x', 'y', 'label']);

  @override
  Point decode(Decoder decoder) {
    final keyed = decoder.keyed(options: _options);
    double? x;
    double? y;
    String? label;

    while (keyed.moveNextKey()) {
      switch (keyed.selectKeyIndex(_options)) {
        case 0:
          x = keyed.readDouble();
        case 1:
          y = keyed.readDouble();
        case 2:
          label = keyed.readNullableString();
        default:
          keyed.skipValue();
      }
    }

    if (x == null) throw CodableException.missingKey('x');
    if (y == null) throw CodableException.missingKey('y');
    return Point(x: x, y: y, label: label);
  }

  @override
  void encode(Point value, Encoder encoder) {
    final keyed = encoder.keyed(length: value.label == null ? 2 : 3);
    keyed.encodeDouble('x', value.x);
    keyed.encodeDouble('y', value.y);
    // encodeNullableString omits the key when null; call encodeNull('label')
    // to write an explicit null entry instead.
    keyed.encodeNullableString('label', value.label);
  }
}
// #endregion manual_codable

// #region json_chunked
Future<User> decodeUserStream(Stream<List<int>> byteStream) {
  final completer = Completer<User>();
  final outSink = ChunkedConversionSink<User>.withCallback((decoded) {
    completer.complete(decoded.single);
  });
  final byteSink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    const UserCodable(),
  );
  byteStream.listen(
    byteSink.add,
    onError: completer.completeError,
    onDone: byteSink.close,
    cancelOnError: true,
  );
  return completer.future;
}
// #endregion json_chunked

void _runQuickstart() {
  // #region quickstart
  final inputBytes = Uint8List.fromList(
    utf8.encode('{"id": 42, "email": "ada@dart.dev"}'),
  );

  // Decode directly from UTF-8 bytes without intermediate Map allocation:
  final user = const UserCodable().decodeJsonBytes(inputBytes);

  // Encode directly back to UTF-8 bytes:
  final outputBytes = const UserCodable().encodeJsonBytes(user);
  print(utf8.decode(outputBytes)); // {"id":42,"email":"ada@dart.dev"}
  // #endregion quickstart
}

void _runJsonDecode() {
  const jsonString = '{"id": 42, "email": "ada@dart.dev"}';
  final utf8Bytes = Uint8List.fromList(utf8.encode(jsonString));
  final listBytes = Uint8List.fromList(utf8.encode('[$jsonString]'));

  // #region json_decode
  // 1. Decode directly from UTF-8 bytes (preferred fast path on VM/AOT/Wasm):
  final userFromBytes = const UserCodable().decodeJsonBytes(utf8Bytes);

  // 2. Decode from a JSON String:
  final userFromString = const UserCodable().decodeJson(jsonString);

  // 3. Decode a top-level JSON array of models:
  final users = const UserCodable().list.decodeJsonBytes(listBytes);

  // 4. Pass runtime context (`userInfo`) through to nested companions:
  final withContext = const UserCodable().decodeJsonBytes(
    utf8Bytes,
    userInfo: const {'allowLegacyIds': true},
  );
  // #endregion json_decode

  print(
    'Decoded: ${userFromBytes.email}, ${userFromString.id}, '
    'list=${users.length}, ctx=${withContext.id}',
  );
}

void _runJsonEncode() {
  const user = User(id: 42, email: 'ada@dart.dev');

  // #region json_encode
  // 1. Encode directly to a UTF-8 Uint8List:
  final utf8Bytes = const UserCodable().encodeJsonBytes(user);

  // 2. Encode to a JSON String:
  final jsonText = const UserCodable().encodeJson(user);

  // 3. Append UTF-8 bytes into an existing BytesBuilder sink:
  final builder = BytesBuilder(copy: false);
  JsonCodableEncoder.toSink(builder, user, const UserCodable());

  // 4. Encode a top-level list of models:
  final listBytes = const UserCodable().list.encodeJsonBytes([user]);
  // #endregion json_encode

  print(
    'Encoded bytes=${utf8Bytes.length}, text=$jsonText, '
    'sink=${builder.length}, listBytes=${listBytes.length}',
  );
}

void _runObjectInterop() {
  // #region object_interop
  // Decode an existing Map (for example from json_serializable,
  // MethodChannel, or Firestore):
  final rawMap = <dynamic, dynamic>{'id': 7, 'email': 'grace@dart.dev'};
  final decoded = const UserCodable().decodeObject(rawMap);

  // Encode back to a standard Dart Map<String, Object?> tree:
  final encoded = const UserCodable().encodeObject(decoded);
  // #endregion object_interop

  print('Object interop: ${decoded.email} -> $encoded');
}

void _runStdlibCodecs() {
  // #region stdlib_codecs
  // Built-in const codecs work standalone or composed with combinators:
  final timestamp = dateTimeCodable.decodeJson('"2026-08-17T12:00:00.000Z"');
  final link = uriCodable.decodeJson('"https://dart.dev"');
  final elapsed = durationCodable.decodeJson('1500000');
  final huge = bigIntCodable.decodeJson('"123456789012345678901234567890"');

  // Compose const collection and nullable combinators:
  const scheduleCodec = MapCodable(
    stringCodable,
    NullableCodable(dateTimeCodable),
  );
  final schedule = scheduleCodec.decodeJson(
    '{"launch":"2026-08-17T12:00:00.000Z","sunset":null}',
  );

  // Decode and encode dynamic JSON-compatible trees:
  final dynamicPayload = jsonValueCodable.decodeJson(
    '{"ok":true,"items":[1,null,"x"]}',
  );
  // #endregion stdlib_codecs

  print(
    'Stdlib: $timestamp, $link, ${elapsed.inMilliseconds}ms, '
    '$huge, keys=${schedule.keys.toList()}, dyn=$dynamicPayload',
  );
}

void _runErrorHandling() {
  // #region error_handling
  try {
    const UserCodable().decodeJson('{"id":"not-an-int","email":"a@b.dev"}');
  } on CodableException catch (e) {
    final label = switch (e.kind) {
      CodableErrorKind.missingKey => 'missing required key',
      CodableErrorKind.typeMismatch => 'type mismatch',
      CodableErrorKind.unknownSubtype => 'unknown subtype',
      CodableErrorKind.invalidValue => 'invalid value',
      CodableErrorKind.duplicateKey => 'duplicate key',
      CodableErrorKind.formatError => 'format error',
      CodableErrorKind.other => 'other error',
    };
    print('$label at ${e.formattedPath}: ${e.message}');
  }
  // #endregion error_handling
}

void _runPolymorphicAndGeneric() {
  const fleetJson =
      '[{"type":"car","maxSpeed":120,"doors":4},'
      '{"type":"cargo_van","maxSpeed":95,"payloadTons":3.5}]';

  // #region polymorphic_usage
  final fleet = const VehicleCodable().list.decodeJson(fleetJson);
  final outJson = const VehicleCodable().list.encodeJson(fleet);
  // #endregion polymorphic_usage

  // #region generic_usage
  const articleEnvelope = BaseResponseCodable<Article>(ArticleCodable());
  final usersEnvelope = BaseResponseCodable<List<User>>(
    const UserCodable().list,
  );
  final optionalEnvelope = BaseResponseCodable<Article?>(
    const ArticleCodable().nullable,
  );
  // #endregion generic_usage

  final articleRes = articleEnvelope.decodeJson(
    '{"status":200,"message":"OK","data":{"id":1,"title":"Codable"}}',
  );
  final usersRes = usersEnvelope.decodeJson(
    '{"status":200,"message":"OK","data":[{"id":1,"email":"ada@dart.dev"}]}',
  );
  final emptyJson = optionalEnvelope.encodeJson(
    const BaseResponse<Article?>(
      status: 204,
      message: 'No Content',
      data: null,
    ),
  );
  print(
    'Fleet=${outJson.length}B, article=${articleRes.data.title}, '
    'users=${usersRes.data.length}, empty=$emptyJson',
  );
}

Future<void> main() async {
  _runQuickstart();
  _runJsonDecode();
  _runJsonEncode();
  _runObjectInterop();
  _runStdlibCodecs();
  _runErrorHandling();
  _runPolymorphicAndGeneric();

  final point = const PointCodable().decodeJson(
    '{"x":1.5,"y":2.5,"label":"A"}',
  );
  print('Point: ${const PointCodable().encodeJson(point)}');

  final streamed = await decodeUserStream(
    Stream.fromIterable([
      utf8.encode('{"id": 9, '),
      utf8.encode('"email": "stream@dart.dev"}'),
    ]),
  );
  print('Streamed: ${streamed.email}');
}
