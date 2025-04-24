//
//  Generated code. Do not modify.
//  source: protos/message.proto
//
// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class ExchangeSegment extends $pb.ProtobufEnum {
  static const ExchangeSegment NONE = ExchangeSegment._(0, _omitEnumNames ? '' : 'NONE');
  static const ExchangeSegment NSECM = ExchangeSegment._(1, _omitEnumNames ? '' : 'NSECM');
  static const ExchangeSegment NSEFO = ExchangeSegment._(2, _omitEnumNames ? '' : 'NSEFO');
  static const ExchangeSegment NSECD = ExchangeSegment._(3, _omitEnumNames ? '' : 'NSECD');
  static const ExchangeSegment NSECO = ExchangeSegment._(4, _omitEnumNames ? '' : 'NSECO');
  static const ExchangeSegment BSECM = ExchangeSegment._(11, _omitEnumNames ? '' : 'BSECM');
  static const ExchangeSegment BSEFO = ExchangeSegment._(12, _omitEnumNames ? '' : 'BSEFO');
  static const ExchangeSegment BSECD = ExchangeSegment._(13, _omitEnumNames ? '' : 'BSECD');
  static const ExchangeSegment BSECO = ExchangeSegment._(14, _omitEnumNames ? '' : 'BSECO');
  static const ExchangeSegment NCDEX = ExchangeSegment._(21, _omitEnumNames ? '' : 'NCDEX');
  static const ExchangeSegment MCXFO = ExchangeSegment._(31, _omitEnumNames ? '' : 'MCXFO');

  static const $core.List<ExchangeSegment> values = <ExchangeSegment> [
    NONE,
    NSECM,
    NSEFO,
    NSECD,
    NSECO,
    BSECM,
    BSEFO,
    BSECD,
    BSECO,
    NCDEX,
    MCXFO,
  ];

  static final $core.Map<$core.int, ExchangeSegment> _byValue = $pb.ProtobufEnum.initByValue(values);
  static ExchangeSegment? valueOf($core.int value) => _byValue[value];

  const ExchangeSegment._(super.v, super.n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
