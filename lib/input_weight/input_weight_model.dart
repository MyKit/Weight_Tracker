import '/backend/schema/structs/index.dart';
import '/components/button_widget.dart';
import '/components/form_label_widget.dart';
import '/components/text_field_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'input_weight_widget.dart' show InputWeightWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InputWeightModel extends FlutterFlowModel<InputWeightWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FormLabel.
  late FormLabelModel formLabelModel1;
  // Model for loggedWeight.
  late TextFieldModel loggedWeightModel;
  // Model for FormLabel.
  late FormLabelModel formLabelModel2;
  DateTime? datePicked;
  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for Button.
  late ButtonModel buttonModel2;

  @override
  void initState(BuildContext context) {
    formLabelModel1 = createModel(context, () => FormLabelModel());
    loggedWeightModel = createModel(context, () => TextFieldModel());
    formLabelModel2 = createModel(context, () => FormLabelModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    formLabelModel1.dispose();
    loggedWeightModel.dispose();
    formLabelModel2.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
