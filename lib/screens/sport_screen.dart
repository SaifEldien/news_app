import 'package:flutter/material.dart';

import '../main.dart';

class SportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: listViewOfData(sportList)

    );
  }
}
