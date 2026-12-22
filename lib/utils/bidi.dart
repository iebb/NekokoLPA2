import 'package:flutter/widgets.dart';

/// Wraps [value] in a left-to-right isolate when the surrounding text runs
/// right to left.
///
/// Digits have no strong direction, so in an Arabic paragraph `+1 202 555`,
/// a masked `8904****12` or `10 MB` would have its parts reordered. Meant for
/// text that is only displayed: the isolate characters are part of the string,
/// so do not use the result for copying or comparing.
String isolateLtr(BuildContext context, String value) {
  if (value.isEmpty || Directionality.of(context) != TextDirection.rtl) {
    return value;
  }
  return '\u2066$value\u2069';
}

/// The physical side text starts on, for a widget whose own direction is
/// forced to left-to-right but which should still line up with its neighbours.
TextAlign ambientStartAlign(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl
    ? TextAlign.right
    : TextAlign.left;
