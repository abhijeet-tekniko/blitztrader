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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'message.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'message.pbenum.dart';

class IncrementalUpdateMessage extends $pb.GeneratedMessage {
  factory IncrementalUpdateMessage({
    $core.Iterable<MDEntries>? mDEntriesList,
  }) {
    final $result = create();
    if (mDEntriesList != null) {
      $result.mDEntriesList.addAll(mDEntriesList);
    }
    return $result;
  }
  IncrementalUpdateMessage._() : super();
  factory IncrementalUpdateMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IncrementalUpdateMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IncrementalUpdateMessage', createEmptyInstance: create)
    ..pc<MDEntries>(11, _omitFieldNames ? '' : 'MDEntriesList', $pb.PbFieldType.PM, protoName: 'MDEntriesList', subBuilder: MDEntries.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IncrementalUpdateMessage clone() => IncrementalUpdateMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IncrementalUpdateMessage copyWith(void Function(IncrementalUpdateMessage) updates) => super.copyWith((message) => updates(message as IncrementalUpdateMessage)) as IncrementalUpdateMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IncrementalUpdateMessage create() => IncrementalUpdateMessage._();
  IncrementalUpdateMessage createEmptyInstance() => create();
  static $pb.PbList<IncrementalUpdateMessage> createRepeated() => $pb.PbList<IncrementalUpdateMessage>();
  @$core.pragma('dart2js:noInline')
  static IncrementalUpdateMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IncrementalUpdateMessage>(create);
  static IncrementalUpdateMessage? _defaultInstance;

  @$pb.TagNumber(11)
  $pb.PbList<MDEntries> get mDEntriesList => $_getList(0);
}

class IndexData extends $pb.GeneratedMessage {
  factory IndexData({
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? indexName,
    $fixnum.Int64? timeStamp,
    $core.double? last,
    $core.double? open,
    $core.double? high,
    $core.double? low,
    $core.double? close,
    $core.double? yearlyHigh,
    $core.double? yearlyLow,
    $core.int? netChangeIndicator,
  }) {
    final $result = create();
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (indexName != null) {
      $result.indexName = indexName;
    }
    if (timeStamp != null) {
      $result.timeStamp = timeStamp;
    }
    if (last != null) {
      $result.last = last;
    }
    if (open != null) {
      $result.open = open;
    }
    if (high != null) {
      $result.high = high;
    }
    if (low != null) {
      $result.low = low;
    }
    if (close != null) {
      $result.close = close;
    }
    if (yearlyHigh != null) {
      $result.yearlyHigh = yearlyHigh;
    }
    if (yearlyLow != null) {
      $result.yearlyLow = yearlyLow;
    }
    if (netChangeIndicator != null) {
      $result.netChangeIndicator = netChangeIndicator;
    }
    return $result;
  }
  IndexData._() : super();
  factory IndexData.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IndexData.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IndexData', createEmptyInstance: create)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(11, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(12, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(13, _omitFieldNames ? '' : 'IndexName', protoName: 'IndexName')
    ..aInt64(14, _omitFieldNames ? '' : 'TimeStamp', protoName: 'TimeStamp')
    ..a<$core.double>(15, _omitFieldNames ? '' : 'Last', $pb.PbFieldType.OD, protoName: 'Last')
    ..a<$core.double>(16, _omitFieldNames ? '' : 'Open', $pb.PbFieldType.OD, protoName: 'Open')
    ..a<$core.double>(17, _omitFieldNames ? '' : 'High', $pb.PbFieldType.OD, protoName: 'High')
    ..a<$core.double>(18, _omitFieldNames ? '' : 'Low', $pb.PbFieldType.OD, protoName: 'Low')
    ..a<$core.double>(19, _omitFieldNames ? '' : 'Close', $pb.PbFieldType.OD, protoName: 'Close')
    ..a<$core.double>(20, _omitFieldNames ? '' : 'YearlyHigh', $pb.PbFieldType.OD, protoName: 'YearlyHigh')
    ..a<$core.double>(21, _omitFieldNames ? '' : 'YearlyLow', $pb.PbFieldType.OD, protoName: 'YearlyLow')
    ..a<$core.int>(22, _omitFieldNames ? '' : 'NetChangeIndicator', $pb.PbFieldType.OU3, protoName: 'NetChangeIndicator')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IndexData clone() => IndexData()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IndexData copyWith(void Function(IndexData) updates) => super.copyWith((message) => updates(message as IndexData)) as IndexData;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IndexData create() => IndexData._();
  IndexData createEmptyInstance() => create();
  static $pb.PbList<IndexData> createRepeated() => $pb.PbList<IndexData>();
  @$core.pragma('dart2js:noInline')
  static IndexData getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IndexData>(create);
  static IndexData? _defaultInstance;

  @$pb.TagNumber(10)
  $fixnum.Int64 get instrumentID => $_getI64(0);
  @$pb.TagNumber(10)
  set instrumentID($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(10)
  $core.bool hasInstrumentID() => $_has(0);
  @$pb.TagNumber(10)
  void clearInstrumentID() => $_clearField(10);

  @$pb.TagNumber(11)
  ExchangeSegment get exchangeSegment => $_getN(1);
  @$pb.TagNumber(11)
  set exchangeSegment(ExchangeSegment v) { $_setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasExchangeSegment() => $_has(1);
  @$pb.TagNumber(11)
  void clearExchangeSegment() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get exchangeInstrumentID => $_getIZ(2);
  @$pb.TagNumber(12)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(12)
  $core.bool hasExchangeInstrumentID() => $_has(2);
  @$pb.TagNumber(12)
  void clearExchangeInstrumentID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get indexName => $_getSZ(3);
  @$pb.TagNumber(13)
  set indexName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(13)
  $core.bool hasIndexName() => $_has(3);
  @$pb.TagNumber(13)
  void clearIndexName() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get timeStamp => $_getI64(4);
  @$pb.TagNumber(14)
  set timeStamp($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(14)
  $core.bool hasTimeStamp() => $_has(4);
  @$pb.TagNumber(14)
  void clearTimeStamp() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get last => $_getN(5);
  @$pb.TagNumber(15)
  set last($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(15)
  $core.bool hasLast() => $_has(5);
  @$pb.TagNumber(15)
  void clearLast() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.double get open => $_getN(6);
  @$pb.TagNumber(16)
  set open($core.double v) { $_setDouble(6, v); }
  @$pb.TagNumber(16)
  $core.bool hasOpen() => $_has(6);
  @$pb.TagNumber(16)
  void clearOpen() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.double get high => $_getN(7);
  @$pb.TagNumber(17)
  set high($core.double v) { $_setDouble(7, v); }
  @$pb.TagNumber(17)
  $core.bool hasHigh() => $_has(7);
  @$pb.TagNumber(17)
  void clearHigh() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.double get low => $_getN(8);
  @$pb.TagNumber(18)
  set low($core.double v) { $_setDouble(8, v); }
  @$pb.TagNumber(18)
  $core.bool hasLow() => $_has(8);
  @$pb.TagNumber(18)
  void clearLow() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.double get close => $_getN(9);
  @$pb.TagNumber(19)
  set close($core.double v) { $_setDouble(9, v); }
  @$pb.TagNumber(19)
  $core.bool hasClose() => $_has(9);
  @$pb.TagNumber(19)
  void clearClose() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.double get yearlyHigh => $_getN(10);
  @$pb.TagNumber(20)
  set yearlyHigh($core.double v) { $_setDouble(10, v); }
  @$pb.TagNumber(20)
  $core.bool hasYearlyHigh() => $_has(10);
  @$pb.TagNumber(20)
  void clearYearlyHigh() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.double get yearlyLow => $_getN(11);
  @$pb.TagNumber(21)
  set yearlyLow($core.double v) { $_setDouble(11, v); }
  @$pb.TagNumber(21)
  $core.bool hasYearlyLow() => $_has(11);
  @$pb.TagNumber(21)
  void clearYearlyLow() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.int get netChangeIndicator => $_getIZ(12);
  @$pb.TagNumber(22)
  set netChangeIndicator($core.int v) { $_setUnsignedInt32(12, v); }
  @$pb.TagNumber(22)
  $core.bool hasNetChangeIndicator() => $_has(12);
  @$pb.TagNumber(22)
  void clearNetChangeIndicator() => $_clearField(22);
}

class IndexDataListMessage extends $pb.GeneratedMessage {
  factory IndexDataListMessage({
    $core.Iterable<IndexData>? indexDataList,
  }) {
    final $result = create();
    if (indexDataList != null) {
      $result.indexDataList.addAll(indexDataList);
    }
    return $result;
  }
  IndexDataListMessage._() : super();
  factory IndexDataListMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IndexDataListMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IndexDataListMessage', createEmptyInstance: create)
    ..pc<IndexData>(401, _omitFieldNames ? '' : 'IndexDataList', $pb.PbFieldType.PM, protoName: 'IndexDataList', subBuilder: IndexData.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IndexDataListMessage clone() => IndexDataListMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IndexDataListMessage copyWith(void Function(IndexDataListMessage) updates) => super.copyWith((message) => updates(message as IndexDataListMessage)) as IndexDataListMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IndexDataListMessage create() => IndexDataListMessage._();
  IndexDataListMessage createEmptyInstance() => create();
  static $pb.PbList<IndexDataListMessage> createRepeated() => $pb.PbList<IndexDataListMessage>();
  @$core.pragma('dart2js:noInline')
  static IndexDataListMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IndexDataListMessage>(create);
  static IndexDataListMessage? _defaultInstance;

  @$pb.TagNumber(401)
  $pb.PbList<IndexData> get indexDataList => $_getList(0);
}

class IndexDataMessage extends $pb.GeneratedMessage {
  factory IndexDataMessage({
    IndexData? indexData,
  }) {
    final $result = create();
    if (indexData != null) {
      $result.indexData = indexData;
    }
    return $result;
  }
  IndexDataMessage._() : super();
  factory IndexDataMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory IndexDataMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'IndexDataMessage', createEmptyInstance: create)
    ..aOM<IndexData>(1, _omitFieldNames ? '' : 'IndexData', protoName: 'IndexData', subBuilder: IndexData.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  IndexDataMessage clone() => IndexDataMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  IndexDataMessage copyWith(void Function(IndexDataMessage) updates) => super.copyWith((message) => updates(message as IndexDataMessage)) as IndexDataMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IndexDataMessage create() => IndexDataMessage._();
  IndexDataMessage createEmptyInstance() => create();
  static $pb.PbList<IndexDataMessage> createRepeated() => $pb.PbList<IndexDataMessage>();
  @$core.pragma('dart2js:noInline')
  static IndexDataMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<IndexDataMessage>(create);
  static IndexDataMessage? _defaultInstance;

  @$pb.TagNumber(1)
  IndexData get indexData => $_getN(0);
  @$pb.TagNumber(1)
  set indexData(IndexData v) { $_setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasIndexData() => $_has(0);
  @$pb.TagNumber(1)
  void clearIndexData() => $_clearField(1);
  @$pb.TagNumber(1)
  IndexData ensureIndexData() => $_ensure(0);
}

class MDEntries extends $pb.GeneratedMessage {
  factory MDEntries({
    $core.int? mDUpdateAction,
    $core.int? mDEntryType,
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? instrumentName,
    $core.double? mDEntryPrice,
    $core.int? mDEntrySize,
    $core.int? mDEntryTime,
    $core.int? mDEntryPosition,
    $fixnum.Int64? oI,
  }) {
    final $result = create();
    if (mDUpdateAction != null) {
      $result.mDUpdateAction = mDUpdateAction;
    }
    if (mDEntryType != null) {
      $result.mDEntryType = mDEntryType;
    }
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (instrumentName != null) {
      $result.instrumentName = instrumentName;
    }
    if (mDEntryPrice != null) {
      $result.mDEntryPrice = mDEntryPrice;
    }
    if (mDEntrySize != null) {
      $result.mDEntrySize = mDEntrySize;
    }
    if (mDEntryTime != null) {
      $result.mDEntryTime = mDEntryTime;
    }
    if (mDEntryPosition != null) {
      $result.mDEntryPosition = mDEntryPosition;
    }
    if (oI != null) {
      $result.oI = oI;
    }
    return $result;
  }
  MDEntries._() : super();
  factory MDEntries.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MDEntries.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MDEntries', createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'MDUpdateAction', $pb.PbFieldType.O3, protoName: 'MDUpdateAction')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'MDEntryType', $pb.PbFieldType.O3, protoName: 'MDEntryType')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(4, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(6, _omitFieldNames ? '' : 'InstrumentName', protoName: 'InstrumentName')
    ..a<$core.double>(7, _omitFieldNames ? '' : 'MDEntryPrice', $pb.PbFieldType.OD, protoName: 'MDEntryPrice')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'MDEntrySize', $pb.PbFieldType.O3, protoName: 'MDEntrySize')
    ..a<$core.int>(9, _omitFieldNames ? '' : 'MDEntryTime', $pb.PbFieldType.O3, protoName: 'MDEntryTime')
    ..a<$core.int>(10, _omitFieldNames ? '' : 'MDEntryPosition', $pb.PbFieldType.O3, protoName: 'MDEntryPosition')
    ..aInt64(11, _omitFieldNames ? '' : 'OI', protoName: 'OI')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MDEntries clone() => MDEntries()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MDEntries copyWith(void Function(MDEntries) updates) => super.copyWith((message) => updates(message as MDEntries)) as MDEntries;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MDEntries create() => MDEntries._();
  MDEntries createEmptyInstance() => create();
  static $pb.PbList<MDEntries> createRepeated() => $pb.PbList<MDEntries>();
  @$core.pragma('dart2js:noInline')
  static MDEntries getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MDEntries>(create);
  static MDEntries? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get mDUpdateAction => $_getIZ(0);
  @$pb.TagNumber(1)
  set mDUpdateAction($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMDUpdateAction() => $_has(0);
  @$pb.TagNumber(1)
  void clearMDUpdateAction() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get mDEntryType => $_getIZ(1);
  @$pb.TagNumber(2)
  set mDEntryType($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMDEntryType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMDEntryType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get instrumentID => $_getI64(2);
  @$pb.TagNumber(3)
  set instrumentID($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasInstrumentID() => $_has(2);
  @$pb.TagNumber(3)
  void clearInstrumentID() => $_clearField(3);

  @$pb.TagNumber(4)
  ExchangeSegment get exchangeSegment => $_getN(3);
  @$pb.TagNumber(4)
  set exchangeSegment(ExchangeSegment v) { $_setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasExchangeSegment() => $_has(3);
  @$pb.TagNumber(4)
  void clearExchangeSegment() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get exchangeInstrumentID => $_getIZ(4);
  @$pb.TagNumber(5)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasExchangeInstrumentID() => $_has(4);
  @$pb.TagNumber(5)
  void clearExchangeInstrumentID() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get instrumentName => $_getSZ(5);
  @$pb.TagNumber(6)
  set instrumentName($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasInstrumentName() => $_has(5);
  @$pb.TagNumber(6)
  void clearInstrumentName() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get mDEntryPrice => $_getN(6);
  @$pb.TagNumber(7)
  set mDEntryPrice($core.double v) { $_setDouble(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasMDEntryPrice() => $_has(6);
  @$pb.TagNumber(7)
  void clearMDEntryPrice() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get mDEntrySize => $_getIZ(7);
  @$pb.TagNumber(8)
  set mDEntrySize($core.int v) { $_setSignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasMDEntrySize() => $_has(7);
  @$pb.TagNumber(8)
  void clearMDEntrySize() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get mDEntryTime => $_getIZ(8);
  @$pb.TagNumber(9)
  set mDEntryTime($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasMDEntryTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearMDEntryTime() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get mDEntryPosition => $_getIZ(9);
  @$pb.TagNumber(10)
  set mDEntryPosition($core.int v) { $_setSignedInt32(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasMDEntryPosition() => $_has(9);
  @$pb.TagNumber(10)
  void clearMDEntryPosition() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get oI => $_getI64(10);
  @$pb.TagNumber(11)
  set oI($fixnum.Int64 v) { $_setInt64(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasOI() => $_has(10);
  @$pb.TagNumber(11)
  void clearOI() => $_clearField(11);
}

enum MarketDataMessageBase_Subtype {
  tickDataMessage, 
  touchLineDataMessage, 
  marketDepthMessage, 
  indexDataMessage, 
  indexDataListMessage, 
  incrementalUpdateMessage, 
  tickData, 
  notSet
}

class MarketDataMessageBase extends $pb.GeneratedMessage {
  factory MarketDataMessageBase({
    $core.int? messageCode,
    $fixnum.Int64? iD,
    $core.int? messageSize,
    TickDataMessage? tickDataMessage,
    TouchLineDataMessage? touchLineDataMessage,
    MarketDepthMessage? marketDepthMessage,
    IndexDataMessage? indexDataMessage,
    IndexDataListMessage? indexDataListMessage,
    IncrementalUpdateMessage? incrementalUpdateMessage,
    TickData? tickData,
  }) {
    final $result = create();
    if (messageCode != null) {
      $result.messageCode = messageCode;
    }
    if (iD != null) {
      $result.iD = iD;
    }
    if (messageSize != null) {
      $result.messageSize = messageSize;
    }
    if (tickDataMessage != null) {
      $result.tickDataMessage = tickDataMessage;
    }
    if (touchLineDataMessage != null) {
      $result.touchLineDataMessage = touchLineDataMessage;
    }
    if (marketDepthMessage != null) {
      $result.marketDepthMessage = marketDepthMessage;
    }
    if (indexDataMessage != null) {
      $result.indexDataMessage = indexDataMessage;
    }
    if (indexDataListMessage != null) {
      $result.indexDataListMessage = indexDataListMessage;
    }
    if (incrementalUpdateMessage != null) {
      $result.incrementalUpdateMessage = incrementalUpdateMessage;
    }
    if (tickData != null) {
      $result.tickData = tickData;
    }
    return $result;
  }
  MarketDataMessageBase._() : super();
  factory MarketDataMessageBase.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MarketDataMessageBase.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, MarketDataMessageBase_Subtype> _MarketDataMessageBase_SubtypeByTag = {
    500 : MarketDataMessageBase_Subtype.tickDataMessage,
    501 : MarketDataMessageBase_Subtype.touchLineDataMessage,
    502 : MarketDataMessageBase_Subtype.marketDepthMessage,
    503 : MarketDataMessageBase_Subtype.indexDataMessage,
    504 : MarketDataMessageBase_Subtype.indexDataListMessage,
    505 : MarketDataMessageBase_Subtype.incrementalUpdateMessage,
    506 : MarketDataMessageBase_Subtype.tickData,
    0 : MarketDataMessageBase_Subtype.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarketDataMessageBase', createEmptyInstance: create)
    ..oo(0, [500, 501, 502, 503, 504, 505, 506])
    ..a<$core.int>(1, _omitFieldNames ? '' : 'MessageCode', $pb.PbFieldType.O3, protoName: 'MessageCode')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'ID', $pb.PbFieldType.OU6, protoName: 'ID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'MessageSize', $pb.PbFieldType.O3, protoName: 'MessageSize')
    ..aOM<TickDataMessage>(500, _omitFieldNames ? '' : 'TickDataMessage', protoName: 'TickDataMessage', subBuilder: TickDataMessage.create)
    ..aOM<TouchLineDataMessage>(501, _omitFieldNames ? '' : 'TouchLineDataMessage', protoName: 'TouchLineDataMessage', subBuilder: TouchLineDataMessage.create)
    ..aOM<MarketDepthMessage>(502, _omitFieldNames ? '' : 'MarketDepthMessage', protoName: 'MarketDepthMessage', subBuilder: MarketDepthMessage.create)
    ..aOM<IndexDataMessage>(503, _omitFieldNames ? '' : 'IndexDataMessage', protoName: 'IndexDataMessage', subBuilder: IndexDataMessage.create)
    ..aOM<IndexDataListMessage>(504, _omitFieldNames ? '' : 'IndexDataListMessage', protoName: 'IndexDataListMessage', subBuilder: IndexDataListMessage.create)
    ..aOM<IncrementalUpdateMessage>(505, _omitFieldNames ? '' : 'IncrementalUpdateMessage', protoName: 'IncrementalUpdateMessage', subBuilder: IncrementalUpdateMessage.create)
    ..aOM<TickData>(506, _omitFieldNames ? '' : 'TickData', protoName: 'TickData', subBuilder: TickData.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MarketDataMessageBase clone() => MarketDataMessageBase()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MarketDataMessageBase copyWith(void Function(MarketDataMessageBase) updates) => super.copyWith((message) => updates(message as MarketDataMessageBase)) as MarketDataMessageBase;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MarketDataMessageBase create() => MarketDataMessageBase._();
  MarketDataMessageBase createEmptyInstance() => create();
  static $pb.PbList<MarketDataMessageBase> createRepeated() => $pb.PbList<MarketDataMessageBase>();
  @$core.pragma('dart2js:noInline')
  static MarketDataMessageBase getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketDataMessageBase>(create);
  static MarketDataMessageBase? _defaultInstance;

  MarketDataMessageBase_Subtype whichSubtype() => _MarketDataMessageBase_SubtypeByTag[$_whichOneof(0)]!;
  void clearSubtype() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.int get messageCode => $_getIZ(0);
  @$pb.TagNumber(1)
  set messageCode($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMessageCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get iD => $_getI64(1);
  @$pb.TagNumber(2)
  set iD($fixnum.Int64 v) { $_setInt64(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasID() => $_has(1);
  @$pb.TagNumber(2)
  void clearID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get messageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set messageSize($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasMessageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessageSize() => $_clearField(3);

  @$pb.TagNumber(500)
  TickDataMessage get tickDataMessage => $_getN(3);
  @$pb.TagNumber(500)
  set tickDataMessage(TickDataMessage v) { $_setField(500, v); }
  @$pb.TagNumber(500)
  $core.bool hasTickDataMessage() => $_has(3);
  @$pb.TagNumber(500)
  void clearTickDataMessage() => $_clearField(500);
  @$pb.TagNumber(500)
  TickDataMessage ensureTickDataMessage() => $_ensure(3);

  @$pb.TagNumber(501)
  TouchLineDataMessage get touchLineDataMessage => $_getN(4);
  @$pb.TagNumber(501)
  set touchLineDataMessage(TouchLineDataMessage v) { $_setField(501, v); }
  @$pb.TagNumber(501)
  $core.bool hasTouchLineDataMessage() => $_has(4);
  @$pb.TagNumber(501)
  void clearTouchLineDataMessage() => $_clearField(501);
  @$pb.TagNumber(501)
  TouchLineDataMessage ensureTouchLineDataMessage() => $_ensure(4);

  @$pb.TagNumber(502)
  MarketDepthMessage get marketDepthMessage => $_getN(5);
  @$pb.TagNumber(502)
  set marketDepthMessage(MarketDepthMessage v) { $_setField(502, v); }
  @$pb.TagNumber(502)
  $core.bool hasMarketDepthMessage() => $_has(5);
  @$pb.TagNumber(502)
  void clearMarketDepthMessage() => $_clearField(502);
  @$pb.TagNumber(502)
  MarketDepthMessage ensureMarketDepthMessage() => $_ensure(5);

  @$pb.TagNumber(503)
  IndexDataMessage get indexDataMessage => $_getN(6);
  @$pb.TagNumber(503)
  set indexDataMessage(IndexDataMessage v) { $_setField(503, v); }
  @$pb.TagNumber(503)
  $core.bool hasIndexDataMessage() => $_has(6);
  @$pb.TagNumber(503)
  void clearIndexDataMessage() => $_clearField(503);
  @$pb.TagNumber(503)
  IndexDataMessage ensureIndexDataMessage() => $_ensure(6);

  @$pb.TagNumber(504)
  IndexDataListMessage get indexDataListMessage => $_getN(7);
  @$pb.TagNumber(504)
  set indexDataListMessage(IndexDataListMessage v) { $_setField(504, v); }
  @$pb.TagNumber(504)
  $core.bool hasIndexDataListMessage() => $_has(7);
  @$pb.TagNumber(504)
  void clearIndexDataListMessage() => $_clearField(504);
  @$pb.TagNumber(504)
  IndexDataListMessage ensureIndexDataListMessage() => $_ensure(7);

  @$pb.TagNumber(505)
  IncrementalUpdateMessage get incrementalUpdateMessage => $_getN(8);
  @$pb.TagNumber(505)
  set incrementalUpdateMessage(IncrementalUpdateMessage v) { $_setField(505, v); }
  @$pb.TagNumber(505)
  $core.bool hasIncrementalUpdateMessage() => $_has(8);
  @$pb.TagNumber(505)
  void clearIncrementalUpdateMessage() => $_clearField(505);
  @$pb.TagNumber(505)
  IncrementalUpdateMessage ensureIncrementalUpdateMessage() => $_ensure(8);

  @$pb.TagNumber(506)
  TickData get tickData => $_getN(9);
  @$pb.TagNumber(506)
  set tickData(TickData v) { $_setField(506, v); }
  @$pb.TagNumber(506)
  $core.bool hasTickData() => $_has(9);
  @$pb.TagNumber(506)
  void clearTickData() => $_clearField(506);
  @$pb.TagNumber(506)
  TickData ensureTickData() => $_ensure(9);
}

class MarketDepthMessage extends $pb.GeneratedMessage {
  factory MarketDepthMessage({
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? instrumentName,
    $fixnum.Int64? timeStamp,
    $core.double? lTP,
    $core.int? lTQ,
    $fixnum.Int64? lTT,
    $core.double? aTP,
    $fixnum.Int64? vTT,
    $fixnum.Int64? tBQ,
    $fixnum.Int64? tSQ,
    $core.double? open,
    $core.double? high,
    $core.double? low,
    $core.double? close,
    $fixnum.Int64? oI,
    $core.Iterable<PriceDepthLevel>? bestBidLevel,
    $core.Iterable<PriceDepthLevel>? bestAskLevel,
  }) {
    final $result = create();
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (instrumentName != null) {
      $result.instrumentName = instrumentName;
    }
    if (timeStamp != null) {
      $result.timeStamp = timeStamp;
    }
    if (lTP != null) {
      $result.lTP = lTP;
    }
    if (lTQ != null) {
      $result.lTQ = lTQ;
    }
    if (lTT != null) {
      $result.lTT = lTT;
    }
    if (aTP != null) {
      $result.aTP = aTP;
    }
    if (vTT != null) {
      $result.vTT = vTT;
    }
    if (tBQ != null) {
      $result.tBQ = tBQ;
    }
    if (tSQ != null) {
      $result.tSQ = tSQ;
    }
    if (open != null) {
      $result.open = open;
    }
    if (high != null) {
      $result.high = high;
    }
    if (low != null) {
      $result.low = low;
    }
    if (close != null) {
      $result.close = close;
    }
    if (oI != null) {
      $result.oI = oI;
    }
    if (bestBidLevel != null) {
      $result.bestBidLevel.addAll(bestBidLevel);
    }
    if (bestAskLevel != null) {
      $result.bestAskLevel.addAll(bestAskLevel);
    }
    return $result;
  }
  MarketDepthMessage._() : super();
  factory MarketDepthMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MarketDepthMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MarketDepthMessage', createEmptyInstance: create)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(11, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(12, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(13, _omitFieldNames ? '' : 'InstrumentName', protoName: 'InstrumentName')
    ..aInt64(14, _omitFieldNames ? '' : 'TimeStamp', protoName: 'TimeStamp')
    ..a<$core.double>(15, _omitFieldNames ? '' : 'LTP', $pb.PbFieldType.OD, protoName: 'LTP')
    ..a<$core.int>(16, _omitFieldNames ? '' : 'LTQ', $pb.PbFieldType.O3, protoName: 'LTQ')
    ..aInt64(17, _omitFieldNames ? '' : 'LTT', protoName: 'LTT')
    ..a<$core.double>(18, _omitFieldNames ? '' : 'ATP', $pb.PbFieldType.OD, protoName: 'ATP')
    ..aInt64(19, _omitFieldNames ? '' : 'VTT', protoName: 'VTT')
    ..aInt64(20, _omitFieldNames ? '' : 'TBQ', protoName: 'TBQ')
    ..aInt64(21, _omitFieldNames ? '' : 'TSQ', protoName: 'TSQ')
    ..a<$core.double>(22, _omitFieldNames ? '' : 'Open', $pb.PbFieldType.OD, protoName: 'Open')
    ..a<$core.double>(23, _omitFieldNames ? '' : 'High', $pb.PbFieldType.OD, protoName: 'High')
    ..a<$core.double>(24, _omitFieldNames ? '' : 'Low', $pb.PbFieldType.OD, protoName: 'Low')
    ..a<$core.double>(25, _omitFieldNames ? '' : 'Close', $pb.PbFieldType.OD, protoName: 'Close')
    ..aInt64(26, _omitFieldNames ? '' : 'OI', protoName: 'OI')
    ..pc<PriceDepthLevel>(27, _omitFieldNames ? '' : 'BestBidLevel', $pb.PbFieldType.PM, protoName: 'BestBidLevel', subBuilder: PriceDepthLevel.create)
    ..pc<PriceDepthLevel>(28, _omitFieldNames ? '' : 'BestAskLevel', $pb.PbFieldType.PM, protoName: 'BestAskLevel', subBuilder: PriceDepthLevel.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MarketDepthMessage clone() => MarketDepthMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MarketDepthMessage copyWith(void Function(MarketDepthMessage) updates) => super.copyWith((message) => updates(message as MarketDepthMessage)) as MarketDepthMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MarketDepthMessage create() => MarketDepthMessage._();
  MarketDepthMessage createEmptyInstance() => create();
  static $pb.PbList<MarketDepthMessage> createRepeated() => $pb.PbList<MarketDepthMessage>();
  @$core.pragma('dart2js:noInline')
  static MarketDepthMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MarketDepthMessage>(create);
  static MarketDepthMessage? _defaultInstance;

  @$pb.TagNumber(10)
  $fixnum.Int64 get instrumentID => $_getI64(0);
  @$pb.TagNumber(10)
  set instrumentID($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(10)
  $core.bool hasInstrumentID() => $_has(0);
  @$pb.TagNumber(10)
  void clearInstrumentID() => $_clearField(10);

  @$pb.TagNumber(11)
  ExchangeSegment get exchangeSegment => $_getN(1);
  @$pb.TagNumber(11)
  set exchangeSegment(ExchangeSegment v) { $_setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasExchangeSegment() => $_has(1);
  @$pb.TagNumber(11)
  void clearExchangeSegment() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get exchangeInstrumentID => $_getIZ(2);
  @$pb.TagNumber(12)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(12)
  $core.bool hasExchangeInstrumentID() => $_has(2);
  @$pb.TagNumber(12)
  void clearExchangeInstrumentID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get instrumentName => $_getSZ(3);
  @$pb.TagNumber(13)
  set instrumentName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(13)
  $core.bool hasInstrumentName() => $_has(3);
  @$pb.TagNumber(13)
  void clearInstrumentName() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get timeStamp => $_getI64(4);
  @$pb.TagNumber(14)
  set timeStamp($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(14)
  $core.bool hasTimeStamp() => $_has(4);
  @$pb.TagNumber(14)
  void clearTimeStamp() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get lTP => $_getN(5);
  @$pb.TagNumber(15)
  set lTP($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(15)
  $core.bool hasLTP() => $_has(5);
  @$pb.TagNumber(15)
  void clearLTP() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get lTQ => $_getIZ(6);
  @$pb.TagNumber(16)
  set lTQ($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(16)
  $core.bool hasLTQ() => $_has(6);
  @$pb.TagNumber(16)
  void clearLTQ() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get lTT => $_getI64(7);
  @$pb.TagNumber(17)
  set lTT($fixnum.Int64 v) { $_setInt64(7, v); }
  @$pb.TagNumber(17)
  $core.bool hasLTT() => $_has(7);
  @$pb.TagNumber(17)
  void clearLTT() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.double get aTP => $_getN(8);
  @$pb.TagNumber(18)
  set aTP($core.double v) { $_setDouble(8, v); }
  @$pb.TagNumber(18)
  $core.bool hasATP() => $_has(8);
  @$pb.TagNumber(18)
  void clearATP() => $_clearField(18);

  @$pb.TagNumber(19)
  $fixnum.Int64 get vTT => $_getI64(9);
  @$pb.TagNumber(19)
  set vTT($fixnum.Int64 v) { $_setInt64(9, v); }
  @$pb.TagNumber(19)
  $core.bool hasVTT() => $_has(9);
  @$pb.TagNumber(19)
  void clearVTT() => $_clearField(19);

  @$pb.TagNumber(20)
  $fixnum.Int64 get tBQ => $_getI64(10);
  @$pb.TagNumber(20)
  set tBQ($fixnum.Int64 v) { $_setInt64(10, v); }
  @$pb.TagNumber(20)
  $core.bool hasTBQ() => $_has(10);
  @$pb.TagNumber(20)
  void clearTBQ() => $_clearField(20);

  @$pb.TagNumber(21)
  $fixnum.Int64 get tSQ => $_getI64(11);
  @$pb.TagNumber(21)
  set tSQ($fixnum.Int64 v) { $_setInt64(11, v); }
  @$pb.TagNumber(21)
  $core.bool hasTSQ() => $_has(11);
  @$pb.TagNumber(21)
  void clearTSQ() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.double get open => $_getN(12);
  @$pb.TagNumber(22)
  set open($core.double v) { $_setDouble(12, v); }
  @$pb.TagNumber(22)
  $core.bool hasOpen() => $_has(12);
  @$pb.TagNumber(22)
  void clearOpen() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.double get high => $_getN(13);
  @$pb.TagNumber(23)
  set high($core.double v) { $_setDouble(13, v); }
  @$pb.TagNumber(23)
  $core.bool hasHigh() => $_has(13);
  @$pb.TagNumber(23)
  void clearHigh() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.double get low => $_getN(14);
  @$pb.TagNumber(24)
  set low($core.double v) { $_setDouble(14, v); }
  @$pb.TagNumber(24)
  $core.bool hasLow() => $_has(14);
  @$pb.TagNumber(24)
  void clearLow() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.double get close => $_getN(15);
  @$pb.TagNumber(25)
  set close($core.double v) { $_setDouble(15, v); }
  @$pb.TagNumber(25)
  $core.bool hasClose() => $_has(15);
  @$pb.TagNumber(25)
  void clearClose() => $_clearField(25);

  @$pb.TagNumber(26)
  $fixnum.Int64 get oI => $_getI64(16);
  @$pb.TagNumber(26)
  set oI($fixnum.Int64 v) { $_setInt64(16, v); }
  @$pb.TagNumber(26)
  $core.bool hasOI() => $_has(16);
  @$pb.TagNumber(26)
  void clearOI() => $_clearField(26);

  @$pb.TagNumber(27)
  $pb.PbList<PriceDepthLevel> get bestBidLevel => $_getList(17);

  @$pb.TagNumber(28)
  $pb.PbList<PriceDepthLevel> get bestAskLevel => $_getList(18);
}

class PriceDepthLevel extends $pb.GeneratedMessage {
  factory PriceDepthLevel({
    $core.int? qty,
    $core.double? price,
    $core.int? orders,
  }) {
    final $result = create();
    if (qty != null) {
      $result.qty = qty;
    }
    if (price != null) {
      $result.price = price;
    }
    if (orders != null) {
      $result.orders = orders;
    }
    return $result;
  }
  PriceDepthLevel._() : super();
  factory PriceDepthLevel.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PriceDepthLevel.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PriceDepthLevel', createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'Qty', $pb.PbFieldType.O3, protoName: 'Qty')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'Price', $pb.PbFieldType.OD, protoName: 'Price')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'Orders', $pb.PbFieldType.O3, protoName: 'Orders')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  PriceDepthLevel clone() => PriceDepthLevel()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  PriceDepthLevel copyWith(void Function(PriceDepthLevel) updates) => super.copyWith((message) => updates(message as PriceDepthLevel)) as PriceDepthLevel;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PriceDepthLevel create() => PriceDepthLevel._();
  PriceDepthLevel createEmptyInstance() => create();
  static $pb.PbList<PriceDepthLevel> createRepeated() => $pb.PbList<PriceDepthLevel>();
  @$core.pragma('dart2js:noInline')
  static PriceDepthLevel getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PriceDepthLevel>(create);
  static PriceDepthLevel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get qty => $_getIZ(0);
  @$pb.TagNumber(1)
  set qty($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasQty() => $_has(0);
  @$pb.TagNumber(1)
  void clearQty() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get price => $_getN(1);
  @$pb.TagNumber(2)
  set price($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasPrice() => $_has(1);
  @$pb.TagNumber(2)
  void clearPrice() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get orders => $_getIZ(2);
  @$pb.TagNumber(3)
  set orders($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasOrders() => $_has(2);
  @$pb.TagNumber(3)
  void clearOrders() => $_clearField(3);
}

class TickData extends $pb.GeneratedMessage {
  factory TickData({
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? instrumentName,
    $core.double? lTP,
    $core.int? lTQ,
    $fixnum.Int64? lTT,
    $core.int? flag,
  }) {
    final $result = create();
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (instrumentName != null) {
      $result.instrumentName = instrumentName;
    }
    if (lTP != null) {
      $result.lTP = lTP;
    }
    if (lTQ != null) {
      $result.lTQ = lTQ;
    }
    if (lTT != null) {
      $result.lTT = lTT;
    }
    if (flag != null) {
      $result.flag = flag;
    }
    return $result;
  }
  TickData._() : super();
  factory TickData.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TickData.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TickData', createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(2, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(4, _omitFieldNames ? '' : 'InstrumentName', protoName: 'InstrumentName')
    ..a<$core.double>(5, _omitFieldNames ? '' : 'LTP', $pb.PbFieldType.OD, protoName: 'LTP')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'LTQ', $pb.PbFieldType.O3, protoName: 'LTQ')
    ..aInt64(7, _omitFieldNames ? '' : 'LTT', protoName: 'LTT')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'Flag', $pb.PbFieldType.O3, protoName: 'Flag')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TickData clone() => TickData()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TickData copyWith(void Function(TickData) updates) => super.copyWith((message) => updates(message as TickData)) as TickData;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TickData create() => TickData._();
  TickData createEmptyInstance() => create();
  static $pb.PbList<TickData> createRepeated() => $pb.PbList<TickData>();
  @$core.pragma('dart2js:noInline')
  static TickData getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TickData>(create);
  static TickData? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get instrumentID => $_getI64(0);
  @$pb.TagNumber(1)
  set instrumentID($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasInstrumentID() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstrumentID() => $_clearField(1);

  @$pb.TagNumber(2)
  ExchangeSegment get exchangeSegment => $_getN(1);
  @$pb.TagNumber(2)
  set exchangeSegment(ExchangeSegment v) { $_setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasExchangeSegment() => $_has(1);
  @$pb.TagNumber(2)
  void clearExchangeSegment() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get exchangeInstrumentID => $_getIZ(2);
  @$pb.TagNumber(3)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasExchangeInstrumentID() => $_has(2);
  @$pb.TagNumber(3)
  void clearExchangeInstrumentID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get instrumentName => $_getSZ(3);
  @$pb.TagNumber(4)
  set instrumentName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasInstrumentName() => $_has(3);
  @$pb.TagNumber(4)
  void clearInstrumentName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get lTP => $_getN(4);
  @$pb.TagNumber(5)
  set lTP($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasLTP() => $_has(4);
  @$pb.TagNumber(5)
  void clearLTP() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get lTQ => $_getIZ(5);
  @$pb.TagNumber(6)
  set lTQ($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasLTQ() => $_has(5);
  @$pb.TagNumber(6)
  void clearLTQ() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lTT => $_getI64(6);
  @$pb.TagNumber(7)
  set lTT($fixnum.Int64 v) { $_setInt64(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasLTT() => $_has(6);
  @$pb.TagNumber(7)
  void clearLTT() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get flag => $_getIZ(7);
  @$pb.TagNumber(8)
  set flag($core.int v) { $_setSignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasFlag() => $_has(7);
  @$pb.TagNumber(8)
  void clearFlag() => $_clearField(8);
}

class TickDataMessage extends $pb.GeneratedMessage {
  factory TickDataMessage({
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? instrumentName,
    $fixnum.Int64? timeStamp,
    $core.double? lTP,
    $core.int? lTQ,
    $fixnum.Int64? lTT,
  }) {
    final $result = create();
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (instrumentName != null) {
      $result.instrumentName = instrumentName;
    }
    if (timeStamp != null) {
      $result.timeStamp = timeStamp;
    }
    if (lTP != null) {
      $result.lTP = lTP;
    }
    if (lTQ != null) {
      $result.lTQ = lTQ;
    }
    if (lTT != null) {
      $result.lTT = lTT;
    }
    return $result;
  }
  TickDataMessage._() : super();
  factory TickDataMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TickDataMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TickDataMessage', createEmptyInstance: create)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(11, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(12, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(13, _omitFieldNames ? '' : 'InstrumentName', protoName: 'InstrumentName')
    ..aInt64(14, _omitFieldNames ? '' : 'TimeStamp', protoName: 'TimeStamp')
    ..a<$core.double>(15, _omitFieldNames ? '' : 'LTP', $pb.PbFieldType.OD, protoName: 'LTP')
    ..a<$core.int>(16, _omitFieldNames ? '' : 'LTQ', $pb.PbFieldType.O3, protoName: 'LTQ')
    ..aInt64(17, _omitFieldNames ? '' : 'LTT', protoName: 'LTT')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TickDataMessage clone() => TickDataMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TickDataMessage copyWith(void Function(TickDataMessage) updates) => super.copyWith((message) => updates(message as TickDataMessage)) as TickDataMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TickDataMessage create() => TickDataMessage._();
  TickDataMessage createEmptyInstance() => create();
  static $pb.PbList<TickDataMessage> createRepeated() => $pb.PbList<TickDataMessage>();
  @$core.pragma('dart2js:noInline')
  static TickDataMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TickDataMessage>(create);
  static TickDataMessage? _defaultInstance;

  @$pb.TagNumber(10)
  $fixnum.Int64 get instrumentID => $_getI64(0);
  @$pb.TagNumber(10)
  set instrumentID($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(10)
  $core.bool hasInstrumentID() => $_has(0);
  @$pb.TagNumber(10)
  void clearInstrumentID() => $_clearField(10);

  @$pb.TagNumber(11)
  ExchangeSegment get exchangeSegment => $_getN(1);
  @$pb.TagNumber(11)
  set exchangeSegment(ExchangeSegment v) { $_setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasExchangeSegment() => $_has(1);
  @$pb.TagNumber(11)
  void clearExchangeSegment() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get exchangeInstrumentID => $_getIZ(2);
  @$pb.TagNumber(12)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(12)
  $core.bool hasExchangeInstrumentID() => $_has(2);
  @$pb.TagNumber(12)
  void clearExchangeInstrumentID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get instrumentName => $_getSZ(3);
  @$pb.TagNumber(13)
  set instrumentName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(13)
  $core.bool hasInstrumentName() => $_has(3);
  @$pb.TagNumber(13)
  void clearInstrumentName() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get timeStamp => $_getI64(4);
  @$pb.TagNumber(14)
  set timeStamp($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(14)
  $core.bool hasTimeStamp() => $_has(4);
  @$pb.TagNumber(14)
  void clearTimeStamp() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get lTP => $_getN(5);
  @$pb.TagNumber(15)
  set lTP($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(15)
  $core.bool hasLTP() => $_has(5);
  @$pb.TagNumber(15)
  void clearLTP() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get lTQ => $_getIZ(6);
  @$pb.TagNumber(16)
  set lTQ($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(16)
  $core.bool hasLTQ() => $_has(6);
  @$pb.TagNumber(16)
  void clearLTQ() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get lTT => $_getI64(7);
  @$pb.TagNumber(17)
  set lTT($fixnum.Int64 v) { $_setInt64(7, v); }
  @$pb.TagNumber(17)
  $core.bool hasLTT() => $_has(7);
  @$pb.TagNumber(17)
  void clearLTT() => $_clearField(17);
}

class TouchLineDataMessage extends $pb.GeneratedMessage {
  factory TouchLineDataMessage({
    $fixnum.Int64? instrumentID,
    ExchangeSegment? exchangeSegment,
    $core.int? exchangeInstrumentID,
    $core.String? instrumentName,
    $fixnum.Int64? timeStamp,
    $core.double? lTP,
    $core.int? lTQ,
    $fixnum.Int64? lTT,
    $core.double? aTP,
    $fixnum.Int64? vTT,
    $fixnum.Int64? tBQ,
    $fixnum.Int64? tSQ,
    $core.double? open,
    $core.double? high,
    $core.double? low,
    $core.double? close,
    $fixnum.Int64? oI,
    $core.Iterable<PriceDepthLevel>? bestBidLevel,
    $core.Iterable<PriceDepthLevel>? bestAskLevel,
  }) {
    final $result = create();
    if (instrumentID != null) {
      $result.instrumentID = instrumentID;
    }
    if (exchangeSegment != null) {
      $result.exchangeSegment = exchangeSegment;
    }
    if (exchangeInstrumentID != null) {
      $result.exchangeInstrumentID = exchangeInstrumentID;
    }
    if (instrumentName != null) {
      $result.instrumentName = instrumentName;
    }
    if (timeStamp != null) {
      $result.timeStamp = timeStamp;
    }
    if (lTP != null) {
      $result.lTP = lTP;
    }
    if (lTQ != null) {
      $result.lTQ = lTQ;
    }
    if (lTT != null) {
      $result.lTT = lTT;
    }
    if (aTP != null) {
      $result.aTP = aTP;
    }
    if (vTT != null) {
      $result.vTT = vTT;
    }
    if (tBQ != null) {
      $result.tBQ = tBQ;
    }
    if (tSQ != null) {
      $result.tSQ = tSQ;
    }
    if (open != null) {
      $result.open = open;
    }
    if (high != null) {
      $result.high = high;
    }
    if (low != null) {
      $result.low = low;
    }
    if (close != null) {
      $result.close = close;
    }
    if (oI != null) {
      $result.oI = oI;
    }
    if (bestBidLevel != null) {
      $result.bestBidLevel.addAll(bestBidLevel);
    }
    if (bestAskLevel != null) {
      $result.bestAskLevel.addAll(bestAskLevel);
    }
    return $result;
  }
  TouchLineDataMessage._() : super();
  factory TouchLineDataMessage.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TouchLineDataMessage.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TouchLineDataMessage', createEmptyInstance: create)
    ..a<$fixnum.Int64>(10, _omitFieldNames ? '' : 'InstrumentID', $pb.PbFieldType.OU6, protoName: 'InstrumentID', defaultOrMaker: $fixnum.Int64.ZERO)
    ..e<ExchangeSegment>(11, _omitFieldNames ? '' : 'ExchangeSegment', $pb.PbFieldType.OE, protoName: 'ExchangeSegment', defaultOrMaker: ExchangeSegment.NONE, valueOf: ExchangeSegment.valueOf, enumValues: ExchangeSegment.values)
    ..a<$core.int>(12, _omitFieldNames ? '' : 'ExchangeInstrumentID', $pb.PbFieldType.OU3, protoName: 'ExchangeInstrumentID')
    ..aOS(13, _omitFieldNames ? '' : 'InstrumentName', protoName: 'InstrumentName')
    ..aInt64(14, _omitFieldNames ? '' : 'TimeStamp', protoName: 'TimeStamp')
    ..a<$core.double>(15, _omitFieldNames ? '' : 'LTP', $pb.PbFieldType.OD, protoName: 'LTP')
    ..a<$core.int>(16, _omitFieldNames ? '' : 'LTQ', $pb.PbFieldType.O3, protoName: 'LTQ')
    ..aInt64(17, _omitFieldNames ? '' : 'LTT', protoName: 'LTT')
    ..a<$core.double>(18, _omitFieldNames ? '' : 'ATP', $pb.PbFieldType.OD, protoName: 'ATP')
    ..aInt64(19, _omitFieldNames ? '' : 'VTT', protoName: 'VTT')
    ..aInt64(20, _omitFieldNames ? '' : 'TBQ', protoName: 'TBQ')
    ..aInt64(21, _omitFieldNames ? '' : 'TSQ', protoName: 'TSQ')
    ..a<$core.double>(22, _omitFieldNames ? '' : 'Open', $pb.PbFieldType.OD, protoName: 'Open')
    ..a<$core.double>(23, _omitFieldNames ? '' : 'High', $pb.PbFieldType.OD, protoName: 'High')
    ..a<$core.double>(24, _omitFieldNames ? '' : 'Low', $pb.PbFieldType.OD, protoName: 'Low')
    ..a<$core.double>(25, _omitFieldNames ? '' : 'Close', $pb.PbFieldType.OD, protoName: 'Close')
    ..aInt64(26, _omitFieldNames ? '' : 'OI', protoName: 'OI')
    ..pc<PriceDepthLevel>(27, _omitFieldNames ? '' : 'BestBidLevel', $pb.PbFieldType.PM, protoName: 'BestBidLevel', subBuilder: PriceDepthLevel.create)
    ..pc<PriceDepthLevel>(28, _omitFieldNames ? '' : 'BestAskLevel', $pb.PbFieldType.PM, protoName: 'BestAskLevel', subBuilder: PriceDepthLevel.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TouchLineDataMessage clone() => TouchLineDataMessage()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TouchLineDataMessage copyWith(void Function(TouchLineDataMessage) updates) => super.copyWith((message) => updates(message as TouchLineDataMessage)) as TouchLineDataMessage;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TouchLineDataMessage create() => TouchLineDataMessage._();
  TouchLineDataMessage createEmptyInstance() => create();
  static $pb.PbList<TouchLineDataMessage> createRepeated() => $pb.PbList<TouchLineDataMessage>();
  @$core.pragma('dart2js:noInline')
  static TouchLineDataMessage getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TouchLineDataMessage>(create);
  static TouchLineDataMessage? _defaultInstance;

  @$pb.TagNumber(10)
  $fixnum.Int64 get instrumentID => $_getI64(0);
  @$pb.TagNumber(10)
  set instrumentID($fixnum.Int64 v) { $_setInt64(0, v); }
  @$pb.TagNumber(10)
  $core.bool hasInstrumentID() => $_has(0);
  @$pb.TagNumber(10)
  void clearInstrumentID() => $_clearField(10);

  @$pb.TagNumber(11)
  ExchangeSegment get exchangeSegment => $_getN(1);
  @$pb.TagNumber(11)
  set exchangeSegment(ExchangeSegment v) { $_setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasExchangeSegment() => $_has(1);
  @$pb.TagNumber(11)
  void clearExchangeSegment() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get exchangeInstrumentID => $_getIZ(2);
  @$pb.TagNumber(12)
  set exchangeInstrumentID($core.int v) { $_setUnsignedInt32(2, v); }
  @$pb.TagNumber(12)
  $core.bool hasExchangeInstrumentID() => $_has(2);
  @$pb.TagNumber(12)
  void clearExchangeInstrumentID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get instrumentName => $_getSZ(3);
  @$pb.TagNumber(13)
  set instrumentName($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(13)
  $core.bool hasInstrumentName() => $_has(3);
  @$pb.TagNumber(13)
  void clearInstrumentName() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get timeStamp => $_getI64(4);
  @$pb.TagNumber(14)
  set timeStamp($fixnum.Int64 v) { $_setInt64(4, v); }
  @$pb.TagNumber(14)
  $core.bool hasTimeStamp() => $_has(4);
  @$pb.TagNumber(14)
  void clearTimeStamp() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get lTP => $_getN(5);
  @$pb.TagNumber(15)
  set lTP($core.double v) { $_setDouble(5, v); }
  @$pb.TagNumber(15)
  $core.bool hasLTP() => $_has(5);
  @$pb.TagNumber(15)
  void clearLTP() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get lTQ => $_getIZ(6);
  @$pb.TagNumber(16)
  set lTQ($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(16)
  $core.bool hasLTQ() => $_has(6);
  @$pb.TagNumber(16)
  void clearLTQ() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get lTT => $_getI64(7);
  @$pb.TagNumber(17)
  set lTT($fixnum.Int64 v) { $_setInt64(7, v); }
  @$pb.TagNumber(17)
  $core.bool hasLTT() => $_has(7);
  @$pb.TagNumber(17)
  void clearLTT() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.double get aTP => $_getN(8);
  @$pb.TagNumber(18)
  set aTP($core.double v) { $_setDouble(8, v); }
  @$pb.TagNumber(18)
  $core.bool hasATP() => $_has(8);
  @$pb.TagNumber(18)
  void clearATP() => $_clearField(18);

  @$pb.TagNumber(19)
  $fixnum.Int64 get vTT => $_getI64(9);
  @$pb.TagNumber(19)
  set vTT($fixnum.Int64 v) { $_setInt64(9, v); }
  @$pb.TagNumber(19)
  $core.bool hasVTT() => $_has(9);
  @$pb.TagNumber(19)
  void clearVTT() => $_clearField(19);

  @$pb.TagNumber(20)
  $fixnum.Int64 get tBQ => $_getI64(10);
  @$pb.TagNumber(20)
  set tBQ($fixnum.Int64 v) { $_setInt64(10, v); }
  @$pb.TagNumber(20)
  $core.bool hasTBQ() => $_has(10);
  @$pb.TagNumber(20)
  void clearTBQ() => $_clearField(20);

  @$pb.TagNumber(21)
  $fixnum.Int64 get tSQ => $_getI64(11);
  @$pb.TagNumber(21)
  set tSQ($fixnum.Int64 v) { $_setInt64(11, v); }
  @$pb.TagNumber(21)
  $core.bool hasTSQ() => $_has(11);
  @$pb.TagNumber(21)
  void clearTSQ() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.double get open => $_getN(12);
  @$pb.TagNumber(22)
  set open($core.double v) { $_setDouble(12, v); }
  @$pb.TagNumber(22)
  $core.bool hasOpen() => $_has(12);
  @$pb.TagNumber(22)
  void clearOpen() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.double get high => $_getN(13);
  @$pb.TagNumber(23)
  set high($core.double v) { $_setDouble(13, v); }
  @$pb.TagNumber(23)
  $core.bool hasHigh() => $_has(13);
  @$pb.TagNumber(23)
  void clearHigh() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.double get low => $_getN(14);
  @$pb.TagNumber(24)
  set low($core.double v) { $_setDouble(14, v); }
  @$pb.TagNumber(24)
  $core.bool hasLow() => $_has(14);
  @$pb.TagNumber(24)
  void clearLow() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.double get close => $_getN(15);
  @$pb.TagNumber(25)
  set close($core.double v) { $_setDouble(15, v); }
  @$pb.TagNumber(25)
  $core.bool hasClose() => $_has(15);
  @$pb.TagNumber(25)
  void clearClose() => $_clearField(25);

  @$pb.TagNumber(26)
  $fixnum.Int64 get oI => $_getI64(16);
  @$pb.TagNumber(26)
  set oI($fixnum.Int64 v) { $_setInt64(16, v); }
  @$pb.TagNumber(26)
  $core.bool hasOI() => $_has(16);
  @$pb.TagNumber(26)
  void clearOI() => $_clearField(26);

  @$pb.TagNumber(27)
  $pb.PbList<PriceDepthLevel> get bestBidLevel => $_getList(17);

  @$pb.TagNumber(28)
  $pb.PbList<PriceDepthLevel> get bestAskLevel => $_getList(18);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
