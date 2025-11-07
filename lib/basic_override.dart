import 'package:at_text_fltr/editing_controllers/color_text_editing_controller.dart';
import 'package:flutter/material.dart';

class BasicOverride extends StatefulWidget {
  const BasicOverride({super.key});

  @override
  State<BasicOverride> createState() => _BasicOverrideState();
}

class _BasicOverrideState extends State<BasicOverride> {
  final ColorTextEditingController textEditingController = ColorTextEditingController();


  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Basic Override")),
      body: Center(child: TextField(
        controller: textEditingController,
        style: TextStyle(color: Colors.black),
      )),
    );
  }
}
