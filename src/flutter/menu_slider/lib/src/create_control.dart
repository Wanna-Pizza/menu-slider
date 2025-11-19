import 'package:flet/flet.dart';

import 'menu_slider.dart';

CreateControlFactory createControl = (CreateControlArgs args) {
  switch (args.control.type) {
    case "menu_slider":
      return MenuSliderControl(
        parent: args.parent,
        control: args.control,
        backend: args.backend,
        key: args.key,
        parentAdaptive: args.parentAdaptive,
        parentDisabled: args.parentDisabled,
      );
    default:
      return null;
  }
};

void ensureInitialized() {
  // nothing to initialize
}
