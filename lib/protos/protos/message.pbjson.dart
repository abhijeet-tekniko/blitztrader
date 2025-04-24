//
//  Generated code. Do not modify.
//  source: protos/message.proto
//
// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use exchangeSegmentDescriptor instead')
const ExchangeSegment$json = {
  '1': 'ExchangeSegment',
  '2': [
    {'1': 'NONE', '2': 0},
    {'1': 'NSECM', '2': 1},
    {'1': 'NSEFO', '2': 2},
    {'1': 'NSECD', '2': 3},
    {'1': 'NSECO', '2': 4},
    {'1': 'BSECM', '2': 11},
    {'1': 'BSEFO', '2': 12},
    {'1': 'BSECD', '2': 13},
    {'1': 'BSECO', '2': 14},
    {'1': 'NCDEX', '2': 21},
    {'1': 'MCXFO', '2': 31},
  ],
};

/// Descriptor for `ExchangeSegment`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List exchangeSegmentDescriptor = $convert.base64Decode(
    'Cg9FeGNoYW5nZVNlZ21lbnQSCAoETk9ORRAAEgkKBU5TRUNNEAESCQoFTlNFRk8QAhIJCgVOU0'
    'VDRBADEgkKBU5TRUNPEAQSCQoFQlNFQ00QCxIJCgVCU0VGTxAMEgkKBUJTRUNEEA0SCQoFQlNF'
    'Q08QDhIJCgVOQ0RFWBAVEgkKBU1DWEZPEB8=');

@$core.Deprecated('Use incrementalUpdateMessageDescriptor instead')
const IncrementalUpdateMessage$json = {
  '1': 'IncrementalUpdateMessage',
  '2': [
    {'1': 'MDEntriesList', '3': 11, '4': 3, '5': 11, '6': '.MDEntries', '10': 'MDEntriesList'},
  ],
};

/// Descriptor for `IncrementalUpdateMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List incrementalUpdateMessageDescriptor = $convert.base64Decode(
    'ChhJbmNyZW1lbnRhbFVwZGF0ZU1lc3NhZ2USMAoNTURFbnRyaWVzTGlzdBgLIAMoCzIKLk1ERW'
    '50cmllc1INTURFbnRyaWVzTGlzdA==');

@$core.Deprecated('Use indexDataDescriptor instead')
const IndexData$json = {
  '1': 'IndexData',
  '2': [
    {'1': 'InstrumentID', '3': 10, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 11, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 12, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'IndexName', '3': 13, '4': 1, '5': 9, '10': 'IndexName'},
    {'1': 'TimeStamp', '3': 14, '4': 1, '5': 3, '10': 'TimeStamp'},
    {'1': 'Last', '3': 15, '4': 1, '5': 1, '10': 'Last'},
    {'1': 'Open', '3': 16, '4': 1, '5': 1, '10': 'Open'},
    {'1': 'High', '3': 17, '4': 1, '5': 1, '10': 'High'},
    {'1': 'Low', '3': 18, '4': 1, '5': 1, '10': 'Low'},
    {'1': 'Close', '3': 19, '4': 1, '5': 1, '10': 'Close'},
    {'1': 'YearlyHigh', '3': 20, '4': 1, '5': 1, '10': 'YearlyHigh'},
    {'1': 'YearlyLow', '3': 21, '4': 1, '5': 1, '10': 'YearlyLow'},
    {'1': 'NetChangeIndicator', '3': 22, '4': 1, '5': 13, '10': 'NetChangeIndicator'},
  ],
};

/// Descriptor for `IndexData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexDataDescriptor = $convert.base64Decode(
    'CglJbmRleERhdGESIgoMSW5zdHJ1bWVudElEGAogASgEUgxJbnN0cnVtZW50SUQSOgoPRXhjaG'
    'FuZ2VTZWdtZW50GAsgASgOMhAuRXhjaGFuZ2VTZWdtZW50Ug9FeGNoYW5nZVNlZ21lbnQSMgoU'
    'RXhjaGFuZ2VJbnN0cnVtZW50SUQYDCABKA1SFEV4Y2hhbmdlSW5zdHJ1bWVudElEEhwKCUluZG'
    'V4TmFtZRgNIAEoCVIJSW5kZXhOYW1lEhwKCVRpbWVTdGFtcBgOIAEoA1IJVGltZVN0YW1wEhIK'
    'BExhc3QYDyABKAFSBExhc3QSEgoET3BlbhgQIAEoAVIET3BlbhISCgRIaWdoGBEgASgBUgRIaW'
    'doEhAKA0xvdxgSIAEoAVIDTG93EhQKBUNsb3NlGBMgASgBUgVDbG9zZRIeCgpZZWFybHlIaWdo'
    'GBQgASgBUgpZZWFybHlIaWdoEhwKCVllYXJseUxvdxgVIAEoAVIJWWVhcmx5TG93Ei4KEk5ldE'
    'NoYW5nZUluZGljYXRvchgWIAEoDVISTmV0Q2hhbmdlSW5kaWNhdG9y');

@$core.Deprecated('Use indexDataListMessageDescriptor instead')
const IndexDataListMessage$json = {
  '1': 'IndexDataListMessage',
  '2': [
    {'1': 'IndexDataList', '3': 401, '4': 3, '5': 11, '6': '.IndexData', '10': 'IndexDataList'},
  ],
};

/// Descriptor for `IndexDataListMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexDataListMessageDescriptor = $convert.base64Decode(
    'ChRJbmRleERhdGFMaXN0TWVzc2FnZRIxCg1JbmRleERhdGFMaXN0GJEDIAMoCzIKLkluZGV4RG'
    'F0YVINSW5kZXhEYXRhTGlzdA==');

@$core.Deprecated('Use indexDataMessageDescriptor instead')
const IndexDataMessage$json = {
  '1': 'IndexDataMessage',
  '2': [
    {'1': 'IndexData', '3': 1, '4': 1, '5': 11, '6': '.IndexData', '10': 'IndexData'},
  ],
};

/// Descriptor for `IndexDataMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexDataMessageDescriptor = $convert.base64Decode(
    'ChBJbmRleERhdGFNZXNzYWdlEigKCUluZGV4RGF0YRgBIAEoCzIKLkluZGV4RGF0YVIJSW5kZX'
    'hEYXRh');

@$core.Deprecated('Use mDEntriesDescriptor instead')
const MDEntries$json = {
  '1': 'MDEntries',
  '2': [
    {'1': 'MDUpdateAction', '3': 1, '4': 1, '5': 5, '10': 'MDUpdateAction'},
    {'1': 'MDEntryType', '3': 2, '4': 1, '5': 5, '10': 'MDEntryType'},
    {'1': 'InstrumentID', '3': 3, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 4, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 5, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'InstrumentName', '3': 6, '4': 1, '5': 9, '10': 'InstrumentName'},
    {'1': 'MDEntryPrice', '3': 7, '4': 1, '5': 1, '10': 'MDEntryPrice'},
    {'1': 'MDEntrySize', '3': 8, '4': 1, '5': 5, '10': 'MDEntrySize'},
    {'1': 'MDEntryTime', '3': 9, '4': 1, '5': 5, '10': 'MDEntryTime'},
    {'1': 'MDEntryPosition', '3': 10, '4': 1, '5': 5, '10': 'MDEntryPosition'},
    {'1': 'OI', '3': 11, '4': 1, '5': 3, '10': 'OI'},
  ],
};

/// Descriptor for `MDEntries`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mDEntriesDescriptor = $convert.base64Decode(
    'CglNREVudHJpZXMSJgoOTURVcGRhdGVBY3Rpb24YASABKAVSDk1EVXBkYXRlQWN0aW9uEiAKC0'
    '1ERW50cnlUeXBlGAIgASgFUgtNREVudHJ5VHlwZRIiCgxJbnN0cnVtZW50SUQYAyABKARSDElu'
    'c3RydW1lbnRJRBI6Cg9FeGNoYW5nZVNlZ21lbnQYBCABKA4yEC5FeGNoYW5nZVNlZ21lbnRSD0'
    'V4Y2hhbmdlU2VnbWVudBIyChRFeGNoYW5nZUluc3RydW1lbnRJRBgFIAEoDVIURXhjaGFuZ2VJ'
    'bnN0cnVtZW50SUQSJgoOSW5zdHJ1bWVudE5hbWUYBiABKAlSDkluc3RydW1lbnROYW1lEiIKDE'
    '1ERW50cnlQcmljZRgHIAEoAVIMTURFbnRyeVByaWNlEiAKC01ERW50cnlTaXplGAggASgFUgtN'
    'REVudHJ5U2l6ZRIgCgtNREVudHJ5VGltZRgJIAEoBVILTURFbnRyeVRpbWUSKAoPTURFbnRyeV'
    'Bvc2l0aW9uGAogASgFUg9NREVudHJ5UG9zaXRpb24SDgoCT0kYCyABKANSAk9J');

@$core.Deprecated('Use marketDataMessageBaseDescriptor instead')
const MarketDataMessageBase$json = {
  '1': 'MarketDataMessageBase',
  '2': [
    {'1': 'MessageCode', '3': 1, '4': 1, '5': 5, '10': 'MessageCode'},
    {'1': 'ID', '3': 2, '4': 1, '5': 4, '10': 'ID'},
    {'1': 'MessageSize', '3': 3, '4': 1, '5': 5, '10': 'MessageSize'},
    {'1': 'TickDataMessage', '3': 500, '4': 1, '5': 11, '6': '.TickDataMessage', '9': 0, '10': 'TickDataMessage'},
    {'1': 'TouchLineDataMessage', '3': 501, '4': 1, '5': 11, '6': '.TouchLineDataMessage', '9': 0, '10': 'TouchLineDataMessage'},
    {'1': 'MarketDepthMessage', '3': 502, '4': 1, '5': 11, '6': '.MarketDepthMessage', '9': 0, '10': 'MarketDepthMessage'},
    {'1': 'IndexDataMessage', '3': 503, '4': 1, '5': 11, '6': '.IndexDataMessage', '9': 0, '10': 'IndexDataMessage'},
    {'1': 'IndexDataListMessage', '3': 504, '4': 1, '5': 11, '6': '.IndexDataListMessage', '9': 0, '10': 'IndexDataListMessage'},
    {'1': 'IncrementalUpdateMessage', '3': 505, '4': 1, '5': 11, '6': '.IncrementalUpdateMessage', '9': 0, '10': 'IncrementalUpdateMessage'},
    {'1': 'TickData', '3': 506, '4': 1, '5': 11, '6': '.TickData', '9': 0, '10': 'TickData'},
  ],
  '8': [
    {'1': 'subtype'},
  ],
};

/// Descriptor for `MarketDataMessageBase`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketDataMessageBaseDescriptor = $convert.base64Decode(
    'ChVNYXJrZXREYXRhTWVzc2FnZUJhc2USIAoLTWVzc2FnZUNvZGUYASABKAVSC01lc3NhZ2VDb2'
    'RlEg4KAklEGAIgASgEUgJJRBIgCgtNZXNzYWdlU2l6ZRgDIAEoBVILTWVzc2FnZVNpemUSPQoP'
    'VGlja0RhdGFNZXNzYWdlGPQDIAEoCzIQLlRpY2tEYXRhTWVzc2FnZUgAUg9UaWNrRGF0YU1lc3'
    'NhZ2USTAoUVG91Y2hMaW5lRGF0YU1lc3NhZ2UY9QMgASgLMhUuVG91Y2hMaW5lRGF0YU1lc3Nh'
    'Z2VIAFIUVG91Y2hMaW5lRGF0YU1lc3NhZ2USRgoSTWFya2V0RGVwdGhNZXNzYWdlGPYDIAEoCz'
    'ITLk1hcmtldERlcHRoTWVzc2FnZUgAUhJNYXJrZXREZXB0aE1lc3NhZ2USQAoQSW5kZXhEYXRh'
    'TWVzc2FnZRj3AyABKAsyES5JbmRleERhdGFNZXNzYWdlSABSEEluZGV4RGF0YU1lc3NhZ2USTA'
    'oUSW5kZXhEYXRhTGlzdE1lc3NhZ2UY+AMgASgLMhUuSW5kZXhEYXRhTGlzdE1lc3NhZ2VIAFIU'
    'SW5kZXhEYXRhTGlzdE1lc3NhZ2USWAoYSW5jcmVtZW50YWxVcGRhdGVNZXNzYWdlGPkDIAEoCz'
    'IZLkluY3JlbWVudGFsVXBkYXRlTWVzc2FnZUgAUhhJbmNyZW1lbnRhbFVwZGF0ZU1lc3NhZ2US'
    'KAoIVGlja0RhdGEY+gMgASgLMgkuVGlja0RhdGFIAFIIVGlja0RhdGFCCQoHc3VidHlwZQ==');

@$core.Deprecated('Use marketDepthMessageDescriptor instead')
const MarketDepthMessage$json = {
  '1': 'MarketDepthMessage',
  '2': [
    {'1': 'InstrumentID', '3': 10, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 11, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 12, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'InstrumentName', '3': 13, '4': 1, '5': 9, '10': 'InstrumentName'},
    {'1': 'TimeStamp', '3': 14, '4': 1, '5': 3, '10': 'TimeStamp'},
    {'1': 'LTP', '3': 15, '4': 1, '5': 1, '10': 'LTP'},
    {'1': 'LTQ', '3': 16, '4': 1, '5': 5, '10': 'LTQ'},
    {'1': 'LTT', '3': 17, '4': 1, '5': 3, '10': 'LTT'},
    {'1': 'ATP', '3': 18, '4': 1, '5': 1, '10': 'ATP'},
    {'1': 'VTT', '3': 19, '4': 1, '5': 3, '10': 'VTT'},
    {'1': 'TBQ', '3': 20, '4': 1, '5': 3, '10': 'TBQ'},
    {'1': 'TSQ', '3': 21, '4': 1, '5': 3, '10': 'TSQ'},
    {'1': 'Open', '3': 22, '4': 1, '5': 1, '10': 'Open'},
    {'1': 'High', '3': 23, '4': 1, '5': 1, '10': 'High'},
    {'1': 'Low', '3': 24, '4': 1, '5': 1, '10': 'Low'},
    {'1': 'Close', '3': 25, '4': 1, '5': 1, '10': 'Close'},
    {'1': 'OI', '3': 26, '4': 1, '5': 3, '10': 'OI'},
    {'1': 'BestBidLevel', '3': 27, '4': 3, '5': 11, '6': '.PriceDepthLevel', '10': 'BestBidLevel'},
    {'1': 'BestAskLevel', '3': 28, '4': 3, '5': 11, '6': '.PriceDepthLevel', '10': 'BestAskLevel'},
  ],
};

/// Descriptor for `MarketDepthMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List marketDepthMessageDescriptor = $convert.base64Decode(
    'ChJNYXJrZXREZXB0aE1lc3NhZ2USIgoMSW5zdHJ1bWVudElEGAogASgEUgxJbnN0cnVtZW50SU'
    'QSOgoPRXhjaGFuZ2VTZWdtZW50GAsgASgOMhAuRXhjaGFuZ2VTZWdtZW50Ug9FeGNoYW5nZVNl'
    'Z21lbnQSMgoURXhjaGFuZ2VJbnN0cnVtZW50SUQYDCABKA1SFEV4Y2hhbmdlSW5zdHJ1bWVudE'
    'lEEiYKDkluc3RydW1lbnROYW1lGA0gASgJUg5JbnN0cnVtZW50TmFtZRIcCglUaW1lU3RhbXAY'
    'DiABKANSCVRpbWVTdGFtcBIQCgNMVFAYDyABKAFSA0xUUBIQCgNMVFEYECABKAVSA0xUURIQCg'
    'NMVFQYESABKANSA0xUVBIQCgNBVFAYEiABKAFSA0FUUBIQCgNWVFQYEyABKANSA1ZUVBIQCgNU'
    'QlEYFCABKANSA1RCURIQCgNUU1EYFSABKANSA1RTURISCgRPcGVuGBYgASgBUgRPcGVuEhIKBE'
    'hpZ2gYFyABKAFSBEhpZ2gSEAoDTG93GBggASgBUgNMb3cSFAoFQ2xvc2UYGSABKAFSBUNsb3Nl'
    'Eg4KAk9JGBogASgDUgJPSRI0CgxCZXN0QmlkTGV2ZWwYGyADKAsyEC5QcmljZURlcHRoTGV2ZW'
    'xSDEJlc3RCaWRMZXZlbBI0CgxCZXN0QXNrTGV2ZWwYHCADKAsyEC5QcmljZURlcHRoTGV2ZWxS'
    'DEJlc3RBc2tMZXZlbA==');

@$core.Deprecated('Use priceDepthLevelDescriptor instead')
const PriceDepthLevel$json = {
  '1': 'PriceDepthLevel',
  '2': [
    {'1': 'Qty', '3': 1, '4': 1, '5': 5, '10': 'Qty'},
    {'1': 'Price', '3': 2, '4': 1, '5': 1, '10': 'Price'},
    {'1': 'Orders', '3': 3, '4': 1, '5': 5, '10': 'Orders'},
  ],
};

/// Descriptor for `PriceDepthLevel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List priceDepthLevelDescriptor = $convert.base64Decode(
    'Cg9QcmljZURlcHRoTGV2ZWwSEAoDUXR5GAEgASgFUgNRdHkSFAoFUHJpY2UYAiABKAFSBVByaW'
    'NlEhYKBk9yZGVycxgDIAEoBVIGT3JkZXJz');

@$core.Deprecated('Use tickDataDescriptor instead')
const TickData$json = {
  '1': 'TickData',
  '2': [
    {'1': 'InstrumentID', '3': 1, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 2, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 3, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'InstrumentName', '3': 4, '4': 1, '5': 9, '10': 'InstrumentName'},
    {'1': 'LTP', '3': 5, '4': 1, '5': 1, '10': 'LTP'},
    {'1': 'LTQ', '3': 6, '4': 1, '5': 5, '10': 'LTQ'},
    {'1': 'LTT', '3': 7, '4': 1, '5': 3, '10': 'LTT'},
    {'1': 'Flag', '3': 8, '4': 1, '5': 5, '10': 'Flag'},
  ],
};

/// Descriptor for `TickData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tickDataDescriptor = $convert.base64Decode(
    'CghUaWNrRGF0YRIiCgxJbnN0cnVtZW50SUQYASABKARSDEluc3RydW1lbnRJRBI6Cg9FeGNoYW'
    '5nZVNlZ21lbnQYAiABKA4yEC5FeGNoYW5nZVNlZ21lbnRSD0V4Y2hhbmdlU2VnbWVudBIyChRF'
    'eGNoYW5nZUluc3RydW1lbnRJRBgDIAEoDVIURXhjaGFuZ2VJbnN0cnVtZW50SUQSJgoOSW5zdH'
    'J1bWVudE5hbWUYBCABKAlSDkluc3RydW1lbnROYW1lEhAKA0xUUBgFIAEoAVIDTFRQEhAKA0xU'
    'URgGIAEoBVIDTFRREhAKA0xUVBgHIAEoA1IDTFRUEhIKBEZsYWcYCCABKAVSBEZsYWc=');

@$core.Deprecated('Use tickDataMessageDescriptor instead')
const TickDataMessage$json = {
  '1': 'TickDataMessage',
  '2': [
    {'1': 'InstrumentID', '3': 10, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 11, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 12, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'InstrumentName', '3': 13, '4': 1, '5': 9, '10': 'InstrumentName'},
    {'1': 'TimeStamp', '3': 14, '4': 1, '5': 3, '10': 'TimeStamp'},
    {'1': 'LTP', '3': 15, '4': 1, '5': 1, '10': 'LTP'},
    {'1': 'LTQ', '3': 16, '4': 1, '5': 5, '10': 'LTQ'},
    {'1': 'LTT', '3': 17, '4': 1, '5': 3, '10': 'LTT'},
  ],
};

/// Descriptor for `TickDataMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tickDataMessageDescriptor = $convert.base64Decode(
    'Cg9UaWNrRGF0YU1lc3NhZ2USIgoMSW5zdHJ1bWVudElEGAogASgEUgxJbnN0cnVtZW50SUQSOg'
    'oPRXhjaGFuZ2VTZWdtZW50GAsgASgOMhAuRXhjaGFuZ2VTZWdtZW50Ug9FeGNoYW5nZVNlZ21l'
    'bnQSMgoURXhjaGFuZ2VJbnN0cnVtZW50SUQYDCABKA1SFEV4Y2hhbmdlSW5zdHJ1bWVudElEEi'
    'YKDkluc3RydW1lbnROYW1lGA0gASgJUg5JbnN0cnVtZW50TmFtZRIcCglUaW1lU3RhbXAYDiAB'
    'KANSCVRpbWVTdGFtcBIQCgNMVFAYDyABKAFSA0xUUBIQCgNMVFEYECABKAVSA0xUURIQCgNMVF'
    'QYESABKANSA0xUVA==');

@$core.Deprecated('Use touchLineDataMessageDescriptor instead')
const TouchLineDataMessage$json = {
  '1': 'TouchLineDataMessage',
  '2': [
    {'1': 'InstrumentID', '3': 10, '4': 1, '5': 4, '10': 'InstrumentID'},
    {'1': 'ExchangeSegment', '3': 11, '4': 1, '5': 14, '6': '.ExchangeSegment', '10': 'ExchangeSegment'},
    {'1': 'ExchangeInstrumentID', '3': 12, '4': 1, '5': 13, '10': 'ExchangeInstrumentID'},
    {'1': 'InstrumentName', '3': 13, '4': 1, '5': 9, '10': 'InstrumentName'},
    {'1': 'TimeStamp', '3': 14, '4': 1, '5': 3, '10': 'TimeStamp'},
    {'1': 'LTP', '3': 15, '4': 1, '5': 1, '10': 'LTP'},
    {'1': 'LTQ', '3': 16, '4': 1, '5': 5, '10': 'LTQ'},
    {'1': 'LTT', '3': 17, '4': 1, '5': 3, '10': 'LTT'},
    {'1': 'ATP', '3': 18, '4': 1, '5': 1, '10': 'ATP'},
    {'1': 'VTT', '3': 19, '4': 1, '5': 3, '10': 'VTT'},
    {'1': 'TBQ', '3': 20, '4': 1, '5': 3, '10': 'TBQ'},
    {'1': 'TSQ', '3': 21, '4': 1, '5': 3, '10': 'TSQ'},
    {'1': 'Open', '3': 22, '4': 1, '5': 1, '10': 'Open'},
    {'1': 'High', '3': 23, '4': 1, '5': 1, '10': 'High'},
    {'1': 'Low', '3': 24, '4': 1, '5': 1, '10': 'Low'},
    {'1': 'Close', '3': 25, '4': 1, '5': 1, '10': 'Close'},
    {'1': 'OI', '3': 26, '4': 1, '5': 3, '10': 'OI'},
    {'1': 'BestBidLevel', '3': 27, '4': 3, '5': 11, '6': '.PriceDepthLevel', '10': 'BestBidLevel'},
    {'1': 'BestAskLevel', '3': 28, '4': 3, '5': 11, '6': '.PriceDepthLevel', '10': 'BestAskLevel'},
  ],
};

/// Descriptor for `TouchLineDataMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List touchLineDataMessageDescriptor = $convert.base64Decode(
    'ChRUb3VjaExpbmVEYXRhTWVzc2FnZRIiCgxJbnN0cnVtZW50SUQYCiABKARSDEluc3RydW1lbn'
    'RJRBI6Cg9FeGNoYW5nZVNlZ21lbnQYCyABKA4yEC5FeGNoYW5nZVNlZ21lbnRSD0V4Y2hhbmdl'
    'U2VnbWVudBIyChRFeGNoYW5nZUluc3RydW1lbnRJRBgMIAEoDVIURXhjaGFuZ2VJbnN0cnVtZW'
    '50SUQSJgoOSW5zdHJ1bWVudE5hbWUYDSABKAlSDkluc3RydW1lbnROYW1lEhwKCVRpbWVTdGFt'
    'cBgOIAEoA1IJVGltZVN0YW1wEhAKA0xUUBgPIAEoAVIDTFRQEhAKA0xUURgQIAEoBVIDTFRREh'
    'AKA0xUVBgRIAEoA1IDTFRUEhAKA0FUUBgSIAEoAVIDQVRQEhAKA1ZUVBgTIAEoA1IDVlRUEhAK'
    'A1RCURgUIAEoA1IDVEJREhAKA1RTURgVIAEoA1IDVFNREhIKBE9wZW4YFiABKAFSBE9wZW4SEg'
    'oESGlnaBgXIAEoAVIESGlnaBIQCgNMb3cYGCABKAFSA0xvdxIUCgVDbG9zZRgZIAEoAVIFQ2xv'
    'c2USDgoCT0kYGiABKANSAk9JEjQKDEJlc3RCaWRMZXZlbBgbIAMoCzIQLlByaWNlRGVwdGhMZX'
    'ZlbFIMQmVzdEJpZExldmVsEjQKDEJlc3RBc2tMZXZlbBgcIAMoCzIQLlByaWNlRGVwdGhMZXZl'
    'bFIMQmVzdEFza0xldmVs');

