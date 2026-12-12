// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'contract_bugfixes_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for EmptyMarker
// =============================================================================
extension type const _$EmptyMarkerSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyMarker
// =============================================================================
final class EmptyMarkerCodable implements KeyedCodable<EmptyMarker> {
  const EmptyMarkerCodable();

  @override
  EmptyMarker decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EmptyMarkerSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EmptyMarkerSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const EmptyMarker();
  }

  @override
  int encodedFieldCount(EmptyMarker _$instance) => 0;

  @override
  void encodeFields(EmptyMarker _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyMarker _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GridCell
// =============================================================================
extension type const _$GridCellSchema(int _value) {
  // String Name Constants
  static const String _$name$Row = 'row';
  static const String _$name$Col = 'col';
  static const String _$name$Label = 'label';

  // Key Indices for selectKeyIndex()
  static const int _$key$Row = 0;
  static const int _$key$Col = 1;
  static const int _$key$Label = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GridCellSchema._$name$Row,
    _$GridCellSchema._$name$Col,
    _$GridCellSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GridCellSchema _$none = _$GridCellSchema(0);
  static const int _$bit$Row = 1 << 0;
  static const _$GridCellSchema _$flag$Row = _$GridCellSchema(_$bit$Row);
  static const int _$bit$Col = 1 << 1;
  static const _$GridCellSchema _$flag$Col = _$GridCellSchema(_$bit$Col);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GridCellSchema _$golden = _$GridCellSchema(
    _$bit$Row | _$bit$Col,
  );

  @pragma('vm:prefer-inline')
  _$GridCellSchema operator |(_$GridCellSchema other) =>
      _$GridCellSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void _$validate() {
    if ((_value & _$golden._value) != _$golden._value) {
      _$throwMissingFields();
    }
  }

  /// Out-of-line cold diagnostic reporting
  Never _$throwMissingFields() {
    final _$missing = <String>[];
    if ((_value & _$bit$Row) == 0) {
      _$missing.add(_$name$Row);
    }
    if ((_value & _$bit$Col) == 0) {
      _$missing.add(_$name$Col);
    }
    throw CodableException(
      'Missing required fields for GridCell: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for GridCell
// =============================================================================
final class GridCellCodable implements KeyedCodable<GridCell> {
  const GridCellCodable();

  @override
  GridCell decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$GridCellSchema._$keyOptions);

    int? _$v$Row;
    int? _$v$Col;
    String _$v$Label = '';
    var _$seen = _$GridCellSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GridCellSchema._$keyOptions)) {
        case _$GridCellSchema._$key$Row:
          if ((_$seen._value & _$GridCellSchema._$bit$Row) != 0) {
            throw const CodableException('Duplicate field "row"');
          }
          _$v$Row = _$keyed.readInt();
          _$seen |= _$GridCellSchema._$flag$Row;
        case _$GridCellSchema._$key$Col:
          if ((_$seen._value & _$GridCellSchema._$bit$Col) != 0) {
            throw const CodableException('Duplicate field "col"');
          }
          _$v$Col = _$keyed.readInt();
          _$seen |= _$GridCellSchema._$flag$Col;
        case _$GridCellSchema._$key$Label:
          _$v$Label = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return GridCell(row: _$v$Row!, col: _$v$Col!, label: _$v$Label);
  }

  @override
  int encodedFieldCount(GridCell _$instance) => 3;

  @override
  void encodeFields(GridCell _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$GridCellSchema._$name$Row, _$instance.row);
    _$keyed.encodeInt(_$GridCellSchema._$name$Col, _$instance.col);
    _$keyed.encodeString(_$GridCellSchema._$name$Label, _$instance.label);
  }

  @override
  void encode(GridCell _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GridBoard
// =============================================================================
extension type const _$GridBoardSchema(int _value) {
  // String Name Constants
  static const String _$name$Cells = 'cells';
  static const String _$name$NullableRows = 'nullableRows';

  // Key Indices for selectKeyIndex()
  static const int _$key$Cells = 0;
  static const int _$key$NullableRows = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GridBoardSchema._$name$Cells,
    _$GridBoardSchema._$name$NullableRows,
  ]);
}

// =============================================================================
// 2. Companion Codable for GridBoard
// =============================================================================
final class GridBoardCodable implements KeyedCodable<GridBoard> {
  const GridBoardCodable();

  @override
  GridBoard decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$GridBoardSchema._$keyOptions);

    List<List<GridCell>> _$v$Cells = const [];
    List<List<GridCell>?> _$v$NullableRows = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GridBoardSchema._$keyOptions)) {
        case _$GridBoardSchema._$key$Cells:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<GridCell>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList(const GridCellCodable()));
            }
            _$v$Cells = _$l;
          }
        case _$GridBoardSchema._$key$NullableRows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<GridCell>?>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeNullableList(const GridCellCodable()));
            }
            _$v$NullableRows = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return GridBoard(cells: _$v$Cells, nullableRows: _$v$NullableRows);
  }

  @override
  int encodedFieldCount(GridBoard _$instance) => 2;

  @override
  void encodeFields(GridBoard _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$GridBoardSchema._$name$Cells,
      _$instance.cells,
      Encodable.fromFunction((List<GridCell> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const GridCellCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$GridBoardSchema._$name$NullableRows,
      _$instance.nullableRows,
      Encodable.fromFunction((List<GridCell>? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              const GridCellCodable().encode(_$elem1, _$u1.nestedEncoder());
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
  }

  @override
  void encode(GridBoard _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
