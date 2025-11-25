import 'dart:async';

import 'package:flutter/material.dart';

class Utils {
  static OverlayEntry? _overlayEntry;
  static bool _isShowing = false;

  static void show(String message, BuildContext context, {Color? gColor}) {
    if (_isShowing) {
      _overlayEntry?.remove();
    }

    _overlayEntry = OverlayEntry(
      builder: (BuildContext context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: gColor ?? Colors.black.withOpacity(0.8),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Text(
              message,
              style: TextStyle(
                  color: gColor == null ? Colors.white : Colors.black),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _isShowing = true;

    _startTimer();
  }

  static void _startTimer() {
    Timer(const Duration(seconds: 2), () {
      if (_overlayEntry != null) {
        _overlayEntry!.remove();
        _isShowing = false;
      }
    });
  }

  // static OverlayEntry? _overlayImgEntry;
  // static bool _isShowingImg = false;
  //
  // static void showImage(String imagePath, BuildContext context, {int duration = 2}) {
  //   if (_isShowingImg) {
  //     _overlayImgEntry?.remove();
  //   }
  //
  //   _overlayImgEntry = OverlayEntry(
  //     builder: (BuildContext context) => Center(
  //       child: Material(
  //         color: Colors.transparent,
  //         child: Container(
  //           width: screenWidth,
  //           height: screenWidth*0.05,
  //           decoration: BoxDecoration(
  //               image: DecorationImage(image: AssetImage(imagePath),fit: BoxFit.fill)
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  //
  //   Overlay.of(context).insert(_overlayImgEntry!);
  //   _isShowingImg = true;
  //
  //   _startImgTimer(duration);
  // }
  //
  // static void _startImgTimer(int duration) {
  //   Timer(Duration(seconds: duration), () {
  //     if (_overlayImgEntry != null) {
  //       _overlayImgEntry?.remove();
  //       _isShowingImg = false;
  //     }
  //   });
  // }
}
