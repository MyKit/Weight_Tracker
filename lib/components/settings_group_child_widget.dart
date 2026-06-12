import '/components/settings_tile_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'settings_group_child_model.dart';
export 'settings_group_child_model.dart';

class SettingsGroupChildWidget extends StatefulWidget {
  const SettingsGroupChildWidget({super.key});

  @override
  State<SettingsGroupChildWidget> createState() =>
      _SettingsGroupChildWidgetState();
}

class _SettingsGroupChildWidgetState extends State<SettingsGroupChildWidget> {
  late SettingsGroupChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChildModel());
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
            hasValue: true,
            icon: Icon(
              Icons.scale_rounded,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Weight Unit',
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
            hasValue: true,
            icon: Icon(
              Icons.notifications_none_rounded,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Daily Reminders',
            value: '08:30',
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
            hasValue: true,
            icon: Icon(
              Icons.dark_mode_outlined,
              color: FlutterFlowTheme.of(context).secondaryText,
              size: 20.0,
            ),
            label: 'Appearance',
            value: 'System',
          ),
        ),
      ],
    );
  }
}
