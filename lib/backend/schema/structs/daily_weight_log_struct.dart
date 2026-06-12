// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DailyWeightLogStruct extends BaseStruct {
  DailyWeightLogStruct({
    DateTime? date,
    double? currentWeight,
    String? recordId,
  })  : _date = date,
        _currentWeight = currentWeight,
        _recordId = recordId;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "currentWeight" field.
  double? _currentWeight;
  double get currentWeight => _currentWeight ?? 0.0;
  set currentWeight(double? val) => _currentWeight = val;

  void incrementCurrentWeight(double amount) =>
      currentWeight = currentWeight + amount;

  bool hasCurrentWeight() => _currentWeight != null;

  // "recordId" field.
  String? _recordId;
  String get recordId => _recordId ?? '';
  set recordId(String? val) => _recordId = val;

  bool hasRecordId() => _recordId != null;

  static DailyWeightLogStruct fromMap(Map<String, dynamic> data) =>
      DailyWeightLogStruct(
        date: data['date'] as DateTime?,
        currentWeight: castToType<double>(data['currentWeight']),
        recordId: data['recordId'] as String?,
      );

  static DailyWeightLogStruct? maybeFromMap(dynamic data) => data is Map
      ? DailyWeightLogStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'currentWeight': _currentWeight,
        'recordId': _recordId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'currentWeight': serializeParam(
          _currentWeight,
          ParamType.double,
        ),
        'recordId': serializeParam(
          _recordId,
          ParamType.String,
        ),
      }.withoutNulls;

  static DailyWeightLogStruct fromSerializableMap(Map<String, dynamic> data) =>
      DailyWeightLogStruct(
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        currentWeight: deserializeParam(
          data['currentWeight'],
          ParamType.double,
          false,
        ),
        recordId: deserializeParam(
          data['recordId'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DailyWeightLogStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DailyWeightLogStruct &&
        date == other.date &&
        currentWeight == other.currentWeight &&
        recordId == other.recordId;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([date, currentWeight, recordId]);
}

DailyWeightLogStruct createDailyWeightLogStruct({
  DateTime? date,
  double? currentWeight,
  String? recordId,
}) =>
    DailyWeightLogStruct(
      date: date,
      currentWeight: currentWeight,
      recordId: recordId,
    );
