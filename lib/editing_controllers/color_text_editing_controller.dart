import 'package:flutter/cupertino.dart';

class ColorTextEditingController extends TextEditingController {

  @override
  TextSpan buildTextSpan(
      {required BuildContext context, TextStyle? style, required bool withComposing}) {
    // assert(!value.composing.isValid || !withComposing || value.isComposingRangeValid);
    //
    // if (value.composing.isValid) {
    //   print("Composing at: ${value.composing.textInside(value.text)}");
    // }
    //
    // print("Value at here: ${value.text}");
    //
    //
    // return TextSpan(text: text, style: style);




    assert(!value.composing.isValid || !withComposing || value.isComposingRangeValid);
    // If the composing range is out of range for the current text, ignore it to
    // preserve the tree integrity, otherwise in release mode a RangeError will
    // be thrown and this EditableText will be built with a broken subtree.
    final bool composingRegionOutOfRange = !value.isComposingRangeValid || !withComposing;

    if (!value.isComposingRangeValid) {
      print("DEBUG: Composing range is INVALID! Range: ${value.composing}, Text Length: ${value.text.length}");
    }
    if (!withComposing) {
      print("DEBUG: withComposing is FALSE. No composition is active.");
    }

    if (composingRegionOutOfRange) {
      return TextSpan(style: style, text: text);
    }

    final TextStyle composingStyle =
        style?.merge(const TextStyle(decoration: TextDecoration.underline)) ??
            const TextStyle(decoration: TextDecoration.underline);
    print("Text inside value: ${value.composing.textInside(value.text)}");
    return TextSpan(
      style: style,
      children: <TextSpan>[
        TextSpan(text: value.composing.textBefore(value.text)),
        TextSpan(style: composingStyle, text: value.composing.textInside(value.text)),
        TextSpan(text: value.composing.textAfter(value.text)),
      ],
    );
  }
}