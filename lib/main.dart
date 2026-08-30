import 'package:flutter/material.dart';
import 'package:uidisign/screen/Catalogue.dart';
import 'package:uidisign/screen/Dukaan%20Premium.dart';
import 'package:uidisign/screen/Order.dart';
import 'package:uidisign/screen/Payments.dart';
import 'package:uidisign/screen/allinone.dart';
import 'package:uidisign/screen/uidisignONE.dart';
import 'package:uidisign/screen/uidisignTWO.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: two(),
      // home: Payments(),

      home: Allinone(),

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routes: {
        'Additional Information': (ctx) => Uidisignone(),
        'Manage Store': (ctx) => two(),
        'Payments': (ctx) => Payments(),
        'Dukaan Primium': (ctx) => Dukaanpremium(),
        'Order': (ctx) => Order(),
        'Catalogue': (ctx) => Catalogue()
      },
    );
  }
}
