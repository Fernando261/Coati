// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProblemStruct extends BaseStruct {
  ProblemStruct({
    int? id,
    String? title,
  })  : _id = id,
        _title = title;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  static ProblemStruct fromMap(Map<String, dynamic> data) => ProblemStruct(
        id: castToType<int>(data['id']),
        title: data['title'] as String?,
      );

  static ProblemStruct? maybeFromMap(dynamic data) =>
      data is Map ? ProblemStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
      }.withoutNulls;

  static ProblemStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProblemStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ProblemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ProblemStruct && id == other.id && title == other.title;
  }

  @override
  int get hashCode => const ListEquality().hash([id, title]);
}

ProblemStruct createProblemStruct({
  int? id,
  String? title,
}) =>
    ProblemStruct(
      id: id,
      title: title,
    );
