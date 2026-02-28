import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../dio_helper.dart';
import '../main.dart';

class BusinessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: listViewOfData(businessList)
    );
  }
}
//  child: Text('Business Screen'),




