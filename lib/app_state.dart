import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _AppName = prefs.getString('ff_AppName') ?? _AppName;
    });
    _safeInit(() {
      _currentWeight = prefs.getDouble('ff_currentWeight') ?? _currentWeight;
    });
    _safeInit(() {
      _allEntries = prefs
              .getStringList('ff_allEntries')
              ?.map((x) {
                try {
                  return DailyWeightLogStruct.fromSerializableMap(
                      jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _allEntries;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _AppName = 'WeightTraker';
  String get AppName => _AppName;
  set AppName(String value) {
    _AppName = value;
    prefs.setString('ff_AppName', value);
  }

  double _currentWeight = 0.0;
  double get currentWeight => _currentWeight;
  set currentWeight(double value) {
    _currentWeight = value;
    prefs.setDouble('ff_currentWeight', value);
  }

  List<DailyWeightLogStruct> _allEntries = [];
  List<DailyWeightLogStruct> get allEntries => _allEntries;
  set allEntries(List<DailyWeightLogStruct> value) {
    _allEntries = value;
    prefs.setStringList(
        'ff_allEntries', value.map((x) => x.serialize()).toList());
  }

  void addToAllEntries(DailyWeightLogStruct value) {
    allEntries.add(value);
    prefs.setStringList(
        'ff_allEntries', _allEntries.map((x) => x.serialize()).toList());
  }

  void removeFromAllEntries(DailyWeightLogStruct value) {
    allEntries.remove(value);
    prefs.setStringList(
        'ff_allEntries', _allEntries.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromAllEntries(int index) {
    allEntries.removeAt(index);
    prefs.setStringList(
        'ff_allEntries', _allEntries.map((x) => x.serialize()).toList());
  }

  void updateAllEntriesAtIndex(
    int index,
    DailyWeightLogStruct Function(DailyWeightLogStruct) updateFn,
  ) {
    allEntries[index] = updateFn(_allEntries[index]);
    prefs.setStringList(
        'ff_allEntries', _allEntries.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInAllEntries(int index, DailyWeightLogStruct value) {
    allEntries.insert(index, value);
    prefs.setStringList(
        'ff_allEntries', _allEntries.map((x) => x.serialize()).toList());
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
