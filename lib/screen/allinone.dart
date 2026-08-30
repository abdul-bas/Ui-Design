import 'package:flutter/material.dart';
import 'package:uidisign/screen/Catalogue.dart';
import 'package:uidisign/screen/Dukaan%20Premium.dart';
import 'package:uidisign/screen/Order.dart';
import 'package:uidisign/screen/Payments.dart';
import 'package:uidisign/screen/uidisignONE.dart';
import 'package:uidisign/screen/uidisignTWO.dart';

class Allinone extends StatefulWidget {
  const Allinone({super.key});

  @override
  State<Allinone> createState() => _AllinoneState();
}

class _AllinoneState extends State<Allinone> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
                alignment: Alignment.bottomCenter,
                width: double.infinity,
                height: double.infinity,
                child: SizedBox(
                  height: 50,
                  width: 200,
                  child: TextButton(
                      style: ButtonStyle(
                          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                          shadowColor: WidgetStatePropertyAll(Colors.black),
                          backgroundColor: WidgetStatePropertyAll(Colors.blue)),
                      onPressed: () {
                        navigationfunction(context);
                      },
                      child: Text(
                        'Splash Screen'.toUpperCase(),
                        style: TextStyle(color: Colors.white),
                      )),
                )),
          ),
          Positioned(
            top: 200,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Additional  Information',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Additional Information');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 300,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Manage Store',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Manage Store');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 400,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Payments',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Payments');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 500,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Dukaan Primium',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Dukaan Primium');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 600,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Order',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Order');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 700,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Catalogue',
                  style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
                )),
                onTap: () {
                  Navigator.of(context).pushNamed('Catalogue');
                },
              ),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
          Positioned(
            top: 30,
            left: 30,
            child: Container(
              child: GestureDetector(
                child: Center(
                    child: Text(
                  'Explore'.toUpperCase(),
                  style: TextStyle(
                      fontSize: 30,
                      fontStyle: FontStyle.italic,
                      color: Colors.white),
                )),
              ),
              decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                        spreadRadius: 2)
                  ]),
              height: 80,
              width: 350,
            ),
          ),
        ],
      ),
    );
  }

  // Future<void> oder(BuildContext ctx) async {
  //   await Future.delayed(Duration(seconds: 5));
  //   Navigator.of(ctx).push(MaterialPageRoute(builder: (ctx) {
  //     return Order();
  //   }));
  // }

  // Future<void> Payment(BuildContext ctx) async {
  //   await Future.delayed(Duration(seconds: 5));
  //   Navigator.of(ctx).push(MaterialPageRoute(builder: (ctx) {
  //     return Payments();
  //   }));
  // }

  // Future<void> catalogue(BuildContext ctx) async {
  //   await Future.delayed(Duration(seconds: 5));
  //   Navigator.of(ctx).push(MaterialPageRoute(builder: (ctx) {
  //     return Catalogue();
  //   }));
  // }

  // Future<void> one(BuildContext ctx) async {
  //   await Future.delayed(Duration(seconds: 5));
  //   Navigator.of(ctx).push(MaterialPageRoute(builder: (ctx) {
  //     return Uidisignone();
  //   }));
  // }

//   Stream<dynamic> allone() async* {
//     await Future.delayed(Duration(seconds: 2));
//     yield Payments();
//     await Future.delayed(Duration(seconds: 2));
//     yield Order();
//     await Future.delayed(Duration(seconds: 2));
//     yield Catalogue();
//     await Future.delayed(Duration(seconds: 2));
//     yield Uidisignone();
//   }
// }
  navigationfunction(context) {
    Stream<dynamic> fun =
        Stream<dynamic>.periodic(const Duration(seconds: 5), (count) {
      switch (count) {
        case 1:
          return Uidisignone();
        case 2:
          return two();
        case 3:
          return Payments();
        case 4:
          return Dukaanpremium();
        case 5:
          return Order();
        case 6:
          return const Catalogue();
        default:
          null;
      }
    }).take(6);
    fun.listen((screen) {
      if (screen != null) {
        Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
          return screen;
        }));
      }
    });
  }
}
