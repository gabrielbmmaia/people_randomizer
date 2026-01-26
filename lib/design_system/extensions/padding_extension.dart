import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension Widgetext on Widget {
  Widget all(double padding) {
    return Padding(padding: EdgeInsets.all(padding.r), child: this);
  }

  Widget symmetric({double? vertical, double? horizontal}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: (vertical ?? 0).h,
        horizontal: (horizontal ?? 0).w,
      ),
      child: this,
    );
  }

  Widget only({double? top, double? bottom, double? left, double? right}) {
    return Padding(
      padding: EdgeInsets.only(
        top: (top ?? 0).h,
        bottom: (bottom ?? 0).h,
        left: (left ?? 0).w,
        right: (right ?? 0).w,
      ),
      child: this,
    );
  }
}
