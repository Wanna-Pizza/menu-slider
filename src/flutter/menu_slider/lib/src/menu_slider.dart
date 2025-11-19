import 'package:flet/flet.dart';
import 'package:flutter/material.dart';
import 'slider/menuSlider.dart';

class MenuSliderControl extends StatefulWidget {
  final Control? parent;
  final Control control;
  final bool parentDisabled;
  final bool? parentAdaptive;
  final FletControlBackend? backend;

  const MenuSliderControl({
    super.key,
    required this.parent,
    required this.control,
    required this.parentDisabled,
    required this.parentAdaptive,
    required this.backend,
  });

  @override
  State<MenuSliderControl> createState() => _MenuSliderControlState();
}

class _MenuSliderControlState extends State<MenuSliderControl> {
  @override
  void initState() {
    super.initState();
    if (widget.backend != null) {
      widget.backend!.subscribeMethods(widget.control.id, _onMethodCall);
    }
  }

  @override
  void dispose() {
    if (widget.backend != null) {
      widget.backend!.unsubscribeMethods(widget.control.id);
    }
    super.dispose();
  }

  Future<String?> _onMethodCall(
      String methodName, Map<String, String> args) async {
    return null;
  }

  @override
  Widget build(BuildContext context) {
    List<dynamic> tabNamesDyn = widget.control.attrList("tabNames", [])!;
    double height = widget.control.attrDouble("height", 40)!;
    double borderRadius = widget.control.attrDouble("borderRadius")!;

    List<String> tabNames = tabNamesDyn.map((e) => e.toString()).toList();

    debugPrint("MenuSlider DEBUG:");
    debugPrint("  tabNamesDyn: $tabNamesDyn");
    debugPrint("  tabNames: $tabNames");
    debugPrint("  height: $height");
    debugPrint("  borderRadius: $borderRadius");

    if (tabNames.isEmpty) {
      tabNames = ["Tab 1", "Tab 2", "Tab 3"];
      debugPrint("  Using default tabNames: $tabNames");
    }

    Widget swithcer = Swithcer(
      tabNames: tabNames,
      height: height,
      BorderRadius: borderRadius,
      onChange: (int index) {
        debugPrint("MenuSlider onChange: $index");
        if (widget.backend != null) {
          widget.backend!.triggerControlEvent(
            widget.control.id,
            "change",
            index.toString(),
          );
        }
      },
    );
    return constrainedControl(context, swithcer, widget.parent, widget.control);
  }
}
