import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:memepedia/theme.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SpinKitThreeBounce(
      size: 25,
      color: AppTheme.brightAccent,
    );
  }
}
