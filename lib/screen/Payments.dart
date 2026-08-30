import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Payments extends StatefulWidget {
  Payments({super.key});

  @override
  State<Payments> createState() => _PaymentsState();
}

class _PaymentsState extends State<Payments> {
  List<dynamic> index = [Colors.blue, Colors.blue, Colors.blue];
  List<String> leadingtext = [
    '₹799 deposited to: 58860200000139',
    '₹3974 deposited to: 58860200000138',
    '₹686 42 deposited to: 58860200000138',
    '¢7223.5 depositd to: 58860200000138',
    '₹1722.75 deposited to: 58860200000138',
    '₹88437 deposited to. 55860200000138',
    '₹599.25 deposited to: 58860200000135',
    '₹2297 deposited to 58860200000138',
    '₹599.25 deposited to: 58860200000135',
    '₹524.25 deposited to: 58860200000138',
    '₹524.25 deposited to: 58860200000138',
    '₹524.25 deposited to: 58860200000138'
  ];
  List<Map<String, List<dynamic>>> all = [
    {
      'images': [
        "https://shop.ecb.co.uk/cdn/shop/files/TU13327_20_NAVY_01_430x.jpg?v=1720604344",
        'https://i.etsystatic.com/10061543/r/il/c4e06c/4071613559/il_794xN.4071613559_b1z0.jpg',
        'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQ2QU6ltwwUjmD9cN0wKu_3QBnRo02vWeyywgvKI7S9BlPaNqUb',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDOQeGlnwnicqGIyy5NpZSmh9qVBCrFi_Or2Yt6d5MbIYVrMSq',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcSJdMeesPbsLsZhf789vcZJ3fxFrZr9kPZVDqP75fDkE3iyHJlh',
        'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcSA261-Gw9BYpMdeXLht8kk_6fpjkqPCK6T_6EEYaWZJiTk6Ilt',
        'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcRQI3n61Jy6yh-yCYAC5IoJMO7c9srDwnB2EDeWJsRscdyIIu2B',
        'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcRXNC2ruCIwauz5Lq9uTjWFXZK2N9l3V8bK_BGynTgAfI3KD6MM',
        'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcQL7vKTcLrfTJWf16imUjrBF5jqQ7SGVRUV4z1yGjMQei3n5Njn',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQABd3bTHbHhl12aDO-iVQwylRUYRF3I0-fZjQ0Wgr5ir0q9Tdn',
        'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcRjdbSq_K4sM-wPxxUh9hFeqxLxnjnC6M41DFY3oWLGyW4XLM8o',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxKs839NASEzyTj8aqDp9xwKDColPK-ESCCaR_7-gzVQkD4NW7'
      ],
    },
    {
      'bottomtextheading': [
        'Order #1688068',
        'Order #1457741',
        'Order #1408896',
        'Order #1369633',
        'Order #1370125',
        'Order #1370568',
        'Order #1359971',
        'Order #1265103',
        'Order #1173537',
        'Order #1176731',
        'Order #1174245',
        'Order #1164892'
      ]
    },
    {
      'bottomtextsubtittle': [
        'Jul 12, 02:06 PM',
        'Apr 26, 07:47 AM',
        'Apr 11, 10:54 AM',
        'Apr 2, 11:29 AM',
        'Apr 2. 11:29 AM',
        'Apr 1, 11:19 AM',
        'Apr 1, 10:37 AM',
        'Mar 6, 01:26 PM',
        'Feb 22, 10:04 PM',
        'Fob 21, 01:25 PM',
        'Feb 21, 10:20 AM',
        'Feb 13, 07:57 AM'
      ]
    },
    {
      'amount': [
        '₹799',
        '₹397.4',
        '₹686.42',
        '₹1123.5',
        '₹1123.5',
        '₹884.17',
        '₹599.25',
        '₹2,297',
        '₹599.25',
        '₹524.25',
        '₹699',
        '₹524.25'
      ]
    }
  ];

  int selected = 0;
  void _onItemTapped(int index) {
    setState(() {
      selected = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(193, 255, 255, 255),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
        flexibleSpace: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    )),
                Text(
                  'payments'.toUpperCase(),
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                const Icon(
                  Icons.watch_later_outlined,
                  color: Colors.white,
                )
              ],
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
              color: const Color.fromARGB(143, 255, 255, 255),
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Card(
                      color: Colors.white,
                      child: Container(
                        width: 500,
                        height: 200,
                        child: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Title(
                                  color: Colors.black,
                                  child: const Text(
                                    'Transaction Limit',
                                    style: TextStyle(fontSize: 20),
                                  )),
                              const SizedBox(
                                height: 50,
                                child: Text(
                                    'A free limit up to which you will receive \nthe online payments directly in your bank'),
                              ),
                              const Center(
                                child: SizedBox(
                                  width: 400,
                                  height: 5,
                                  child: LinearProgressIndicator(
                                    color: Colors.blue,
                                    value: 0.5,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text('36,668 left out of ₹50,000'),
                              const SizedBox(
                                height: 12,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'Increase limit',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  shape: WidgetStatePropertyAll(
                                      RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12))),
                                  backgroundColor:
                                      const WidgetStatePropertyAll<Color>(
                                          Colors.blue),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Title(
                                color: Colors.black,
                                child: const Text(
                                  'Default Method',
                                  style: TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text('Online Payments'),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 15,
                                  )
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Title(
                                color: Colors.black,
                                child: const Text(
                                  'Default Method',
                                  style: TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const Row(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text('Online Payments'),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 15,
                                  )
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 370,
                            height: 0.10,
                            child: Divider(
                              color: Color.fromARGB(188, 0, 0, 0),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Title(
                                color: Colors.black,
                                child: const Text(
                                  'Payments Overview',
                                  style: TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const Row(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text('Life Time'),
                                  ),
                                  Icon(
                                    CupertinoIcons.down_arrow,
                                    size: 15,
                                  )
                                ],
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: 70,
                                width: 175,
                                child: TextButton(
                                    style: ButtonStyle(
                                      shape: WidgetStateProperty.all(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10))),
                                      backgroundColor: WidgetStateProperty.all(
                                          Colors.orange),
                                    ),
                                    onPressed: () {},
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'AMOUNT ON HOLD'.toUpperCase(),
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.white),
                                        ),
                                        const Text('₹0',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.white))
                                      ],
                                    )),
                              ),
                              SizedBox(
                                height: 70,
                                width: 175,
                                child: TextButton(
                                    style: ButtonStyle(
                                      shape: WidgetStateProperty.all(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10))),
                                      backgroundColor:
                                          WidgetStateProperty.all(Colors.green),
                                    ),
                                    onPressed: () {},
                                    child: const Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'AMOUNT RECEIVED',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.white),
                                        ),
                                        Text('₹13,332',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.white))
                                      ],
                                    )),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text(
                            "Transactions",
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: NavigationBar(
                                backgroundColor:
                                    const Color.fromARGB(19, 255, 255, 255),
                                indicatorColor: Colors.blue,
                                selectedIndex: selected,
                                onDestinationSelected: _onItemTapped,
                                destinations: const [
                                  NavigationDestination(
                                    label: '',
                                    icon: Text('On hold'),
                                  ),
                                  NavigationDestination(
                                    label: '',
                                    icon: Text(
                                      'Payouts(15)',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 100,
                                    child: NavigationDestination(
                                      enabled: true,
                                      label: '',
                                      icon: Text('Refunds'),
                                    ),
                                  )
                                ]),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Container(
                              color: Colors.white,
                              height: 700,
                              width: 500,
                              child: ListView.separated(
                                physics: AlwaysScrollableScrollPhysics(),
                                itemCount: leadingtext.length,
                                itemBuilder: (ctx, index) {
                                  return Container(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 30,
                                                width: 50,
                                                decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                        image: NetworkImage(all[
                                                                0]
                                                            ['images']![index]),
                                                        fit: BoxFit.cover),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                              ),
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(all[1]
                                                        ['bottomtextheading']![
                                                    index]),
                                                Text(all[2][
                                                        'bottomtextsubtittle']![
                                                    index]),
                                              ],
                                            ),
                                            SizedBox(
                                              width: 190,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    all[3]['amount']![index],
                                                    style: const TextStyle(
                                                        color: Color.fromARGB(
                                                            255, 68, 137, 255),
                                                        fontSize: 15),
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                            color: Colors.green,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        100)),
                                                        height: 10,
                                                        width: 10,
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      const Text(
                                                        'Successful',
                                                        style: TextStyle(
                                                            color:
                                                                Color.fromARGB(
                                                                    146,
                                                                    0,
                                                                    0,
                                                                    0),
                                                            fontSize: 13),
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(leadingtext[index]),
                                        )
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (ctx, index) {
                                  return Divider();
                                },
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
