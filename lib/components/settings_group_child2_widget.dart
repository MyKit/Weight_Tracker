import '/components/settings_tile_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_group_child2_model.dart';
export 'settings_group_child2_model.dart';

class SettingsGroupChild2Widget extends StatefulWidget {
  const SettingsGroupChild2Widget({super.key});

  @override
  State<SettingsGroupChild2Widget> createState() =>
      _SettingsGroupChild2WidgetState();
}

class _SettingsGroupChild2WidgetState extends State<SettingsGroupChild2Widget> {
  late SettingsGroupChild2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChild2Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        wrapWithModel(
          model: _model.settingsTileModel1,
          updateCallback: () => safeSetState(() {}),
          child: SettingsTileWidget(
            hasValue: false,
            icon: Icon(
              Icons.cloud_upload_outlined,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Export Data',
            value: 'kg',
          ),
        ),
        Divider(
          height: 16.0,
          thickness: 1.0,
          indent: 52.0,
          endIndent: 0.0,
          color: FlutterFlowTheme.of(context).alternate,
        ),
        wrapWithModel(
          model: _model.settingsTileModel2,
          updateCallback: () => safeSetState(() {}),
          child: SettingsTileWidget(
            hasValue: false,
            icon: Icon(
              Icons.lock_outline_rounded,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Privacy Policy',
            value: 'kg',
          ),
        ),
        Divider(
          height: 16.0,
          thickness: 1.0,
          indent: 52.0,
          endIndent: 0.0,
          color: FlutterFlowTheme.of(context).alternate,
        ),
        wrapWithModel(
          model: _model.settingsTileModel3,
          updateCallback: () => safeSetState(() {}),
          child: SettingsTileWidget(
            hasValue: false,
            icon: Icon(
              Icons.delete_outline_rounded,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Clear Local Storage',
            value: 'kg',
          ),
        ),
      ],
    );
  }
}
