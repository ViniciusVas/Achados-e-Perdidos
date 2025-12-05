import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItensRecord extends FirestoreRecord {
  ItensRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nomeItem" field.
  String? _nomeItem;
  String get nomeItem => _nomeItem ?? '';
  bool hasNomeItem() => _nomeItem != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "dataEncontrado" field.
  DateTime? _dataEncontrado;
  DateTime? get dataEncontrado => _dataEncontrado;
  bool hasDataEncontrado() => _dataEncontrado != null;

  // "dataRetirado" field.
  DateTime? _dataRetirado;
  DateTime? get dataRetirado => _dataRetirado;
  bool hasDataRetirado() => _dataRetirado != null;

  // "retiradoPor_iud" field.
  String? _retiradoPorIud;
  String get retiradoPorIud => _retiradoPorIud ?? '';
  bool hasRetiradoPorIud() => _retiradoPorIud != null;

  // "codItem" field.
  int? _codItem;
  int get codItem => _codItem ?? 0;
  bool hasCodItem() => _codItem != null;

  // "Descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  bool hasDescricao() => _descricao != null;

  // "Imagem" field.
  String? _imagem;
  String get imagem => _imagem ?? '';
  bool hasImagem() => _imagem != null;

  // "Categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "lugarEncontrado" field.
  String? _lugarEncontrado;
  String get lugarEncontrado => _lugarEncontrado ?? '';
  bool hasLugarEncontrado() => _lugarEncontrado != null;

  // "urlFoto" field.
  String? _urlFoto;
  String get urlFoto => _urlFoto ?? '';
  bool hasUrlFoto() => _urlFoto != null;

  void _initializeFields() {
    _nomeItem = snapshotData['nomeItem'] as String?;
    _status = snapshotData['status'] as String?;
    _dataEncontrado = snapshotData['dataEncontrado'] as DateTime?;
    _dataRetirado = snapshotData['dataRetirado'] as DateTime?;
    _retiradoPorIud = snapshotData['retiradoPor_iud'] as String?;
    _codItem = castToType<int>(snapshotData['codItem']);
    _descricao = snapshotData['Descricao'] as String?;
    _imagem = snapshotData['Imagem'] as String?;
    _categoria = snapshotData['Categoria'] as String?;
    _lugarEncontrado = snapshotData['lugarEncontrado'] as String?;
    _urlFoto = snapshotData['urlFoto'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('itens');

  static Stream<ItensRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ItensRecord.fromSnapshot(s));

  static Future<ItensRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ItensRecord.fromSnapshot(s));

  static ItensRecord fromSnapshot(DocumentSnapshot snapshot) => ItensRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ItensRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ItensRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ItensRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ItensRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createItensRecordData({
  String? nomeItem,
  String? status,
  DateTime? dataEncontrado,
  DateTime? dataRetirado,
  String? retiradoPorIud,
  int? codItem,
  String? descricao,
  String? imagem,
  String? categoria,
  String? lugarEncontrado,
  String? urlFoto,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nomeItem': nomeItem,
      'status': status,
      'dataEncontrado': dataEncontrado,
      'dataRetirado': dataRetirado,
      'retiradoPor_iud': retiradoPorIud,
      'codItem': codItem,
      'Descricao': descricao,
      'Imagem': imagem,
      'Categoria': categoria,
      'lugarEncontrado': lugarEncontrado,
      'urlFoto': urlFoto,
    }.withoutNulls,
  );

  return firestoreData;
}

class ItensRecordDocumentEquality implements Equality<ItensRecord> {
  const ItensRecordDocumentEquality();

  @override
  bool equals(ItensRecord? e1, ItensRecord? e2) {
    return e1?.nomeItem == e2?.nomeItem &&
        e1?.status == e2?.status &&
        e1?.dataEncontrado == e2?.dataEncontrado &&
        e1?.dataRetirado == e2?.dataRetirado &&
        e1?.retiradoPorIud == e2?.retiradoPorIud &&
        e1?.codItem == e2?.codItem &&
        e1?.descricao == e2?.descricao &&
        e1?.imagem == e2?.imagem &&
        e1?.categoria == e2?.categoria &&
        e1?.lugarEncontrado == e2?.lugarEncontrado &&
        e1?.urlFoto == e2?.urlFoto;
  }

  @override
  int hash(ItensRecord? e) => const ListEquality().hash([
        e?.nomeItem,
        e?.status,
        e?.dataEncontrado,
        e?.dataRetirado,
        e?.retiradoPorIud,
        e?.codItem,
        e?.descricao,
        e?.imagem,
        e?.categoria,
        e?.lugarEncontrado,
        e?.urlFoto
      ]);

  @override
  bool isValidKey(Object? o) => o is ItensRecord;
}
