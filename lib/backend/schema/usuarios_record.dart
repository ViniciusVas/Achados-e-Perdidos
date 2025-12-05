import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsuariosRecord extends FirestoreRecord {
  UsuariosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "statusAprovacao" field.
  String? _statusAprovacao;
  String get statusAprovacao => _statusAprovacao ?? '';
  bool hasStatusAprovacao() => _statusAprovacao != null;

  // "ehVisitante" field.
  bool? _ehVisitante;
  bool get ehVisitante => _ehVisitante ?? false;
  bool hasEhVisitante() => _ehVisitante != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  bool hasNome() => _nome != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _statusAprovacao = snapshotData['statusAprovacao'] as String?;
    _ehVisitante = snapshotData['ehVisitante'] as bool?;
    _tipo = snapshotData['tipo'] as String?;
    _nome = snapshotData['nome'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('usuarios');

  static Stream<UsuariosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsuariosRecord.fromSnapshot(s));

  static Future<UsuariosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsuariosRecord.fromSnapshot(s));

  static UsuariosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UsuariosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsuariosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsuariosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsuariosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsuariosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsuariosRecordData({
  String? email,
  String? statusAprovacao,
  bool? ehVisitante,
  String? tipo,
  String? nome,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'statusAprovacao': statusAprovacao,
      'ehVisitante': ehVisitante,
      'tipo': tipo,
      'nome': nome,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsuariosRecordDocumentEquality implements Equality<UsuariosRecord> {
  const UsuariosRecordDocumentEquality();

  @override
  bool equals(UsuariosRecord? e1, UsuariosRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.statusAprovacao == e2?.statusAprovacao &&
        e1?.ehVisitante == e2?.ehVisitante &&
        e1?.tipo == e2?.tipo &&
        e1?.nome == e2?.nome;
  }

  @override
  int hash(UsuariosRecord? e) => const ListEquality()
      .hash([e?.email, e?.statusAprovacao, e?.ehVisitante, e?.tipo, e?.nome]);

  @override
  bool isValidKey(Object? o) => o is UsuariosRecord;
}
