import 'dart:ffi';

import 'package:flutter/material.dart';

// ignore: must_be_immutable, camel_case_types
class two extends StatefulWidget {
  two({super.key});

  @override
  State<two> createState() => _twoState();
}

int isselected = 0;

class _twoState extends State<two> {
  List<String> texts = [
    'Marketing\nDesigns',
    'Online\nPayments',
    'Discount\nCoupons',
    'My \nCustomers',
    'Store \nQRCode',
    'Extra \nCharges',
    'Order \nForm'
  ];

  List<Map<String, List<dynamic>?>> all = [
    {
      'colorslogo': [
        Colors.orange,
        const Color.fromARGB(206, 76, 175, 79),
        const Color.fromARGB(231, 255, 235, 59),
        const Color.fromARGB(232, 105, 240, 175),
        const Color.fromARGB(136, 0, 0, 0),
        const Color.fromARGB(201, 104, 58, 183),
        const Color.fromARGB(235, 155, 39, 176)
      ]
    },
    {
      'logo': [
        Icons.campaign,
        Icons.payment,
        Icons.local_offer,
        Icons.people,
        Icons.qr_code,
        Icons.attach_money,
        Icons.article,
      ]
    },
    {}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(213, 255, 255, 255),
        appBar: AppBar(
          backgroundColor: Colors.blue,
          flexibleSpace: const Center(
              child: Text(
            'Manage Store',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
            ),
          )),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 5.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 1.50,
            ),
            itemBuilder: (ctx, index) {
              return Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: all[0]['colorslogo']![index]),
                              child: Icon(
                                all[1]['logo']![index],
                                color: Colors.white,
                              )),
                          // Image.asset(
                          //   imgs[index],
                          //   width: 50,
                          //   height: 50,
                          //   fit: BoxFit.cover,
                          // ),
                          if (index == 6)
                            Image.asset(
                              'assets/Screenshot 2024-10-29 160431.png',
                              width: 35,
                              height: 20,
                              fit: BoxFit.cover,
                            )
                        ],
                      ),
                      Text(
                        texts[index],
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: texts.length,
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.blue,
            currentIndex: isselected,
            onTap: (index) {
              setState(() {
                isselected = index;
              });
            },
            selectedItemColor: Colors.black,
            unselectedItemColor: const Color.fromARGB(132, 0, 0, 0),
            showUnselectedLabels: true,
            iconSize: 30,
            items: [
              BottomNavigationBarItem(
                  icon: const Icon(
                    Icons.home,
                  ),
                  label: 'Home'.toUpperCase()),
              BottomNavigationBarItem(
                  icon: const Icon(Icons.shopping_bag),
                  label: 'Orders '.toUpperCase()),
              BottomNavigationBarItem(
                  icon: const Icon(Icons.category),
                  label: 'Products'.toUpperCase()),
              BottomNavigationBarItem(
                  icon: const Icon(Icons.dashboard),
                  label: 'Manage'.toUpperCase()),
              BottomNavigationBarItem(
                  icon: const Icon(Icons.account_circle),
                  label: 'Account '.toUpperCase())
            ]));
  }
}
