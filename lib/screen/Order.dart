import 'package:flutter/material.dart';

class Order extends StatelessWidget {
  Order({super.key});
  List<Map<String, List<dynamic>>> all = [
    {
      'tittle': ['Deepa', 'Address', 'City', 'Payment']
    },
    {
      'subtittle': [
        '+91-7829000484',
        'D 1101 Chartered Beverly',
        'Bangalore',
        'Online'
      ]
    },
    {
      'bottomtittle': ['State', 'Email', '', '']
    },
    {
      'bottomsubtittle': ['Karnataka', 'greeniceaqua@gmail.com', '', '']
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: Center(
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  size: 25,
                  color: Colors.white,
                ))),
        title: Center(
            child: Text(
          'Order #1688068',
          style: TextStyle(color: Colors.white),
        )),
      ),
      body: Center(
        child: Container(
          width: 390,
          child: ListView.separated(
              itemBuilder: (ctx, index) {
                return index == 0
                    ? Container(
                        height: 40,
                        child: Row(
                          children: [
                            Text(
                              'May 31, 05:42 PM',
                              style: TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 170,
                            ),
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(100)),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "Delivered",
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            )
                          ],
                        ))
                    : index == 1
                        ? Container(
                            height: 150,
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  // mainAxisAlignment:
                                  //     MainAxisAlignment.spaceAround,
                                  children: [
                                    Text('1 ITEM'),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/shirt 2.jpg'),
                                              fit: BoxFit.cover)),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 170,
                                          ),
                                          Container(
                                            height: 30,
                                            width: 30,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                                    image: AssetImage(
                                                        'assets/images.png'))),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Text('RECEIPT')
                                        ],
                                      ),
                                      Text(
                                        'Explore | Men | Navy Blue',
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text('1 piece'),
                                      Text('Size: XL'),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.one_k_rounded),
                                          Text(
                                            'x ₹799',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w600),
                                          ),
                                          SizedBox(
                                            width: 170,
                                          ),
                                          Text(
                                            ' ₹799',
                                            style: TextStyle(
                                                fontWeight: FontWeight.w600),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                        : index == 2
                            ? Container(
                                height: 80,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Item Total'),
                                        Text('Delivery'),
                                        Text(
                                          'Grand Total',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '₹799',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600),
                                        ),
                                        Text(
                                          'FREE',
                                          style: TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          '₹799',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    )
                                  ],
                                ))
                            : index == 3
                                ? Container(
                                    height: 310,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text('CUSTOMER DETAILS'),
                                            SizedBox(
                                              width: 150,
                                            ),
                                            TextButton.icon(
                                              style: ButtonStyle(
                                                  iconColor:
                                                      WidgetStatePropertyAll(
                                                          Colors.blue)),
                                              onPressed: () {},
                                              label: Text(
                                                'SHARE',
                                                style: TextStyle(
                                                    color: Colors.blue),
                                              ),
                                              icon: Icon(Icons.share),
                                            )
                                          ],
                                        ),
                                        ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            itemCount: 4,
                                            itemBuilder: (ctx, ind) {
                                              return Container(
                                                height: 65,
                                                child: Row(
                                                  mainAxisAlignment: ind == 2
                                                      ? MainAxisAlignment.start
                                                      : MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          all[0]
                                                              ['tittle']![ind],
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                        Text(all[1][
                                                            'subtittle']![ind]),
                                                        if (ind == 1)
                                                          Text(
                                                              'Hills ,Subramanyapura P.O'),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      width: 150,
                                                    ),
                                                    if (ind == 0)
                                                      Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            height: 40,
                                                            width: 40,
                                                            decoration: BoxDecoration(
                                                                image: DecorationImage(
                                                                    image: AssetImage(
                                                                        'assets/images (1).png'),
                                                                    fit: BoxFit
                                                                        .cover)),
                                                          ),
                                                          Container(
                                                            height: 40,
                                                            width: 40,
                                                            decoration: BoxDecoration(
                                                                image: DecorationImage(
                                                                    image: AssetImage(
                                                                        'assets/images(2).jpg'),
                                                                    fit: BoxFit
                                                                        .cover)),
                                                          )
                                                        ],
                                                      ),
                                                    if (ind == 3)
                                                      TextButton(
                                                          style: ButtonStyle(
                                                              shape: WidgetStatePropertyAll(
                                                                  RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10))),
                                                              backgroundColor:
                                                                  WidgetStatePropertyAll(
                                                                      const Color
                                                                          .fromARGB(
                                                                          49,
                                                                          76,
                                                                          175,
                                                                          79))),
                                                          onPressed: () {},
                                                          child: Text(
                                                            'PAID',
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .green,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          )),
                                                    if (ind == 2)
                                                      Column(
                                                        children: [
                                                          Text(
                                                            'Pincode',
                                                            style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                          Text('560061')
                                                        ],
                                                      )
                                                  ],
                                                ),
                                              );
                                            })
                                      ],
                                    ),
                                  )
                                : Container(
                                    height: 200,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('ADDITIONAL INFORMATION'),
                                        Container(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'State',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text('Karnataka')
                                            ],
                                          ),
                                        ),
                                        Container(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text('Email',
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              Text('greeniceaqua@gmail.com')
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: 400,
                                          child: TextButton(
                                              style: ButtonStyle(
                                                  backgroundColor:
                                                      WidgetStatePropertyAll(
                                                          Colors.white),
                                                  side: WidgetStatePropertyAll(
                                                    BorderSide(
                                                      color: Colors.blue,
                                                      width: 1,
                                                    ),
                                                  ),
                                                  shape: WidgetStatePropertyAll(
                                                      RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10)))),
                                              onPressed: () {},
                                              child: Text(
                                                'Share receipt',
                                                style: TextStyle(
                                                    color: Colors.blue),
                                              )),
                                        )
                                      ],
                                    ),
                                  );
              },
              separatorBuilder: (ctx, index) {
                return Divider();
              },
              itemCount: 5),
        ),
      ),
    );
  }
}
