import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'pagina_cadastro_produto_widget.dart' show PaginaCadastroProdutoWidget;
import 'package:flutter/material.dart';

class PaginaCadastroProdutoModel
    extends FlutterFlowModel<PaginaCadastroProdutoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Nomedetalhado widget.
  FocusNode? nomedetalhadoFocusNode;
  TextEditingController? nomedetalhadoTextController;
  String? Function(BuildContext, String?)? nomedetalhadoTextControllerValidator;
  // State field(s) for dataEncontro widget.
  FocusNode? dataEncontroFocusNode;
  TextEditingController? dataEncontroTextController;
  String? Function(BuildContext, String?)? dataEncontroTextControllerValidator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  bool isDataUploading_uploadLocal = false;
  FFUploadedFile uploadedLocalFile_uploadLocal =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploaddbBancoDeDados = false;
  FFUploadedFile uploadedLocalFile_uploaddbBancoDeDados =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploaddbBancoDeDados = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomedetalhadoFocusNode?.dispose();
    nomedetalhadoTextController?.dispose();

    dataEncontroFocusNode?.dispose();
    dataEncontroTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
