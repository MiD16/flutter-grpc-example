// This is a generated file - do not edit.
//
// Generated from grpcbin.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use headersMessageDescriptor instead')
const HeadersMessage$json = {
  '1': 'HeadersMessage',
  '2': [
    {
      '1': 'Metadata',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.grpcbin.HeadersMessage.MetadataEntry',
      '10': 'Metadata'
    },
  ],
  '3': [HeadersMessage_Values$json, HeadersMessage_MetadataEntry$json],
};

@$core.Deprecated('Use headersMessageDescriptor instead')
const HeadersMessage_Values$json = {
  '1': 'Values',
  '2': [
    {'1': 'values', '3': 1, '4': 3, '5': 9, '10': 'values'},
  ],
};

@$core.Deprecated('Use headersMessageDescriptor instead')
const HeadersMessage_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.grpcbin.HeadersMessage.Values',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `HeadersMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List headersMessageDescriptor = $convert.base64Decode(
    'Cg5IZWFkZXJzTWVzc2FnZRJBCghNZXRhZGF0YRgBIAMoCzIlLmdycGNiaW4uSGVhZGVyc01lc3'
    'NhZ2UuTWV0YWRhdGFFbnRyeVIITWV0YWRhdGEaIAoGVmFsdWVzEhYKBnZhbHVlcxgBIAMoCVIG'
    'dmFsdWVzGlsKDU1ldGFkYXRhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSNAoFdmFsdWUYAiABKA'
    'syHi5ncnBjYmluLkhlYWRlcnNNZXNzYWdlLlZhbHVlc1IFdmFsdWU6AjgB');

@$core.Deprecated('Use specificErrorRequestDescriptor instead')
const SpecificErrorRequest$json = {
  '1': 'SpecificErrorRequest',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 13, '10': 'code'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `SpecificErrorRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List specificErrorRequestDescriptor = $convert.base64Decode(
    'ChRTcGVjaWZpY0Vycm9yUmVxdWVzdBISCgRjb2RlGAEgASgNUgRjb2RlEhYKBnJlYXNvbhgCIA'
    'EoCVIGcmVhc29u');

@$core.Deprecated('Use emptyMessageDescriptor instead')
const EmptyMessage$json = {
  '1': 'EmptyMessage',
};

/// Descriptor for `EmptyMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyMessageDescriptor =
    $convert.base64Decode('CgxFbXB0eU1lc3NhZ2U=');

@$core.Deprecated('Use dummyMessageDescriptor instead')
const DummyMessage$json = {
  '1': 'DummyMessage',
  '2': [
    {'1': 'f_string', '3': 1, '4': 1, '5': 9, '10': 'fString'},
    {'1': 'f_strings', '3': 2, '4': 3, '5': 9, '10': 'fStrings'},
    {'1': 'f_int32', '3': 3, '4': 1, '5': 5, '10': 'fInt32'},
    {'1': 'f_int32s', '3': 4, '4': 3, '5': 5, '10': 'fInt32s'},
    {
      '1': 'f_enum',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.grpcbin.DummyMessage.Enum',
      '10': 'fEnum'
    },
    {
      '1': 'f_enums',
      '3': 6,
      '4': 3,
      '5': 14,
      '6': '.grpcbin.DummyMessage.Enum',
      '10': 'fEnums'
    },
    {
      '1': 'f_sub',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.grpcbin.DummyMessage.Sub',
      '10': 'fSub'
    },
    {
      '1': 'f_subs',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.grpcbin.DummyMessage.Sub',
      '10': 'fSubs'
    },
    {'1': 'f_bool', '3': 9, '4': 1, '5': 8, '10': 'fBool'},
    {'1': 'f_bools', '3': 10, '4': 3, '5': 8, '10': 'fBools'},
    {'1': 'f_int64', '3': 11, '4': 1, '5': 3, '10': 'fInt64'},
    {'1': 'f_int64s', '3': 12, '4': 3, '5': 3, '10': 'fInt64s'},
    {'1': 'f_bytes', '3': 13, '4': 1, '5': 12, '10': 'fBytes'},
    {'1': 'f_bytess', '3': 14, '4': 3, '5': 12, '10': 'fBytess'},
    {'1': 'f_float', '3': 15, '4': 1, '5': 2, '10': 'fFloat'},
    {'1': 'f_floats', '3': 16, '4': 3, '5': 2, '10': 'fFloats'},
  ],
  '3': [DummyMessage_Sub$json],
  '4': [DummyMessage_Enum$json],
};

@$core.Deprecated('Use dummyMessageDescriptor instead')
const DummyMessage_Sub$json = {
  '1': 'Sub',
  '2': [
    {'1': 'f_string', '3': 1, '4': 1, '5': 9, '10': 'fString'},
  ],
};

@$core.Deprecated('Use dummyMessageDescriptor instead')
const DummyMessage_Enum$json = {
  '1': 'Enum',
  '2': [
    {'1': 'ENUM_0', '2': 0},
    {'1': 'ENUM_1', '2': 1},
    {'1': 'ENUM_2', '2': 2},
  ],
};

/// Descriptor for `DummyMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dummyMessageDescriptor = $convert.base64Decode(
    'CgxEdW1teU1lc3NhZ2USGQoIZl9zdHJpbmcYASABKAlSB2ZTdHJpbmcSGwoJZl9zdHJpbmdzGA'
    'IgAygJUghmU3RyaW5ncxIXCgdmX2ludDMyGAMgASgFUgZmSW50MzISGQoIZl9pbnQzMnMYBCAD'
    'KAVSB2ZJbnQzMnMSMQoGZl9lbnVtGAUgASgOMhouZ3JwY2Jpbi5EdW1teU1lc3NhZ2UuRW51bV'
    'IFZkVudW0SMwoHZl9lbnVtcxgGIAMoDjIaLmdycGNiaW4uRHVtbXlNZXNzYWdlLkVudW1SBmZF'
    'bnVtcxIuCgVmX3N1YhgHIAEoCzIZLmdycGNiaW4uRHVtbXlNZXNzYWdlLlN1YlIEZlN1YhIwCg'
    'ZmX3N1YnMYCCADKAsyGS5ncnBjYmluLkR1bW15TWVzc2FnZS5TdWJSBWZTdWJzEhUKBmZfYm9v'
    'bBgJIAEoCFIFZkJvb2wSFwoHZl9ib29scxgKIAMoCFIGZkJvb2xzEhcKB2ZfaW50NjQYCyABKA'
    'NSBmZJbnQ2NBIZCghmX2ludDY0cxgMIAMoA1IHZkludDY0cxIXCgdmX2J5dGVzGA0gASgMUgZm'
    'Qnl0ZXMSGQoIZl9ieXRlc3MYDiADKAxSB2ZCeXRlc3MSFwoHZl9mbG9hdBgPIAEoAlIGZkZsb2'
    'F0EhkKCGZfZmxvYXRzGBAgAygCUgdmRmxvYXRzGiAKA1N1YhIZCghmX3N0cmluZxgBIAEoCVIH'
    'ZlN0cmluZyIqCgRFbnVtEgoKBkVOVU1fMBAAEgoKBkVOVU1fMRABEgoKBkVOVU1fMhAC');

@$core.Deprecated('Use indexReplyDescriptor instead')
const IndexReply$json = {
  '1': 'IndexReply',
  '2': [
    {'1': 'description', '3': 1, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'endpoints',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.grpcbin.IndexReply.Endpoint',
      '10': 'endpoints'
    },
  ],
  '3': [IndexReply_Endpoint$json],
};

@$core.Deprecated('Use indexReplyDescriptor instead')
const IndexReply_Endpoint$json = {
  '1': 'Endpoint',
  '2': [
    {'1': 'path', '3': 1, '4': 1, '5': 9, '10': 'path'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `IndexReply`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexReplyDescriptor = $convert.base64Decode(
    'CgpJbmRleFJlcGx5EiAKC2Rlc2NyaXB0aW9uGAEgASgJUgtkZXNjcmlwdGlvbhI6CgllbmRwb2'
    'ludHMYAiADKAsyHC5ncnBjYmluLkluZGV4UmVwbHkuRW5kcG9pbnRSCWVuZHBvaW50cxpACghF'
    'bmRwb2ludBISCgRwYXRoGAEgASgJUgRwYXRoEiAKC2Rlc2NyaXB0aW9uGAIgASgJUgtkZXNjcm'
    'lwdGlvbg==');
