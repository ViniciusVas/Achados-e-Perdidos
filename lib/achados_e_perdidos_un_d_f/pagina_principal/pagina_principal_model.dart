import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_principal_widget.dart' show PaginaPrincipalWidget;
import 'package:flutter/material.dart';

class PaginaPrincipalModel extends FlutterFlowModel<PaginaPrincipalWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for campoPesquisa widget.
  FocusNode? campoPesquisaFocusNode;
  TextEditingController? campoPesquisaTextController;
  String? Function(BuildContext, String?)? campoPesquisaTextControllerValidator;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    campoPesquisaFocusNode?.dispose();
    campoPesquisaTextController?.dispose();

    tabBarController?.dispose();
  }
}
