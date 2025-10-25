import 'dart:developer';

import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/horizontal_services.dart';
import 'package:ease_monie/components/quick_actions.dart';
import 'package:ease_monie/components/vertical_scrolls.dart';
import 'package:ease_monie/screens/card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:ease_monie/components/horizontal_items.dart';
import 'package:ease_monie/components/scheduled_paymentlists.dart';
import 'package:ease_monie/components/scheduled_payments.dart';

class Home extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final colors = [Colors.blue[200], Colors.green[200], Colors.orange[200]];
    final icons = [
      Icons.send,               // Money Transfer (sending money)
      Icons.payment,            // Pay Bill (making a payment)
      Icons.swap_horiz,         // Bank to Electronic (transfer/swapping)
    ];
    final labels = ["Money Transfer", "Pay Bill", "Bank to Bank"];
    final pageController = usePageController();
    final currentPage = useState(0);
    final icons1 =  [
      Icons.bolt,               // Recharge (quick energy)
      Icons.volunteer_activism, // Charity (helping hands)
     // Icons.trending_up,
      Icons.account_balance,        // Loan (financial growth)
      Icons.celebration,        // Gift (celebration)
      Icons.shield,             // Insurance (protection)
    ];
    final labels1 =  [
      "Recharge",
      "Charity",
      "Loan",
      "Gift",
      "Insurance"
    ];
    final selectedService = useState<int?>(null);
    final userRepository = RepositoryProvider.of<UserRepository>(context); // fetch anywhere
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40), // 👈 one-time padding
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
         //   bottom: kBottomNavigationBarHeight + 20, // 👈 fixes overflow
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top bar
              SizedBox(height: 30,),
          Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   // First CircleAvatar with Image
                   Stack(
                     children: [
                       const CircleAvatar(
                         radius: 20,
                         backgroundImage: AssetImage('assets/profilepic.png'), // Replace with your image URL
                       ),
                       Positioned(
                         right: 0,
                         top: 0,
                         child: Container(
                           padding: const EdgeInsets.all(2),
                           decoration: BoxDecoration(
                             color: Colors.red,
                             borderRadius: BorderRadius.circular(10),
                           ),
                           constraints: const BoxConstraints(
                             minWidth: 16,
                             minHeight: 16,
                           ),
                           child: const Text(
                             '3',
                             style: TextStyle(
                               color: Colors.white,
                               fontSize: 10,
                             ),
                             textAlign: TextAlign.center,
                           ),
                         ),
                       ),
                     ],
                   ),

                   Text(
                     'Fintech',
                     style: TextStyle(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                       color: myColor,
                     ),
                   ),

                   // Second CircleAvatar with Lighter Notification
                   Stack(
                     children: [
                       const CircleAvatar(
                         radius: 20,
                         backgroundColor: Colors.grey,
                         child: Icon(Icons.notifications, color: Colors.white, size: 22), // Notification icon inside
                       ),
                       Positioned(
                         right: 0,
                         top: 0,
                         child: Container(
                           padding: const EdgeInsets.all(4),
                           decoration: BoxDecoration(
                             color: Colors.red.withOpacity(0.8), // Lighter red
                             borderRadius: BorderRadius.circular(10),
                             border: Border.all(color: Colors.white, width: 1.5), // White border for better visibility
                           ),
                           constraints: const BoxConstraints(
                             minWidth: 18,
                             minHeight: 18,
                           ),
                           child: const Text(
                             '3',
                             style: TextStyle(
                               color: Colors.white,
                               fontSize: 10,
                               fontWeight: FontWeight.bold,
                             ),
                             textAlign: TextAlign.center,
                           ),
                         ),
                       ),
                     ],
                   ),
                 ],
               ),
             ),
              const SizedBox(height: 30),
              /// Account Cards
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return CardsScreen();
                  }));
                },
                child:
                SizedBox(
                  height: 220,
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (index) {
                      currentPage.value = index;
                    },
                    itemCount: 2, // number of cards
                    itemBuilder: (context, index) {
                      return
                       GestureDetector(child:
                        Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Stack(
                          children: [
                            Image.asset(
                              'assets/fourth.png',
                              width: 340,
                              height: 215,
                              fit: BoxFit.cover,
                            ),
                            if (index == 0)
                              Positioned(
                                left: 16,
                                top: 16,
                                child: BlocBuilder<UserBloc, UserState>(
                                  builder: (context, state) {
                                    if (state is UserLoading) {
                                      return const CircularProgressIndicator(
                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                      );
                                    } else if (state is UserLoaded) {
                                      final cnic = state.user.cnic;
                                      final maskedCnic = cnic.length > 8 ?
                                          "*" * 8 + cnic.substring(8) : cnic;
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Available Balance',
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 12,
                                              shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                                            ),),
                                          const SizedBox(height: 10),
                                          Text(
                                            maskedCnic,
                                         //  "CNIC: ${state.user.cnic}",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                                            ),
                                          ),
                                    SizedBox(height: 10,),
                                    Text(
                                   'Valid From 28/25      Valid Thru 10/30',
                                   style: const TextStyle(
                                     color: Colors.white70,
                                     fontSize: 12,
                                    shadows: [Shadow(blurRadius: 4, color: Colors.black)
                                   ]),),
                                          SizedBox(height: 40,),
                                          Text(
                                              'Card Holder',
                                              style: const TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 12,
                                                 // shadows: [Shadow(blurRadius: 4, color: Colors.black)
                                          )),
                                          SizedBox(height: 4,),
                                    Text(
                                    state.user.name,
                                    style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                                    ),
                                    )],
                                      );
                                    } else if (state is UserError) {
                                      return const Text(
                                        "Error loading user",
                                        style: TextStyle(color: Colors.red),
                                      );
                                    } else {
                                      return const SizedBox.shrink(); // nothing
                                    }
                                  },
                                ),
                              )
                            else
                              const Positioned(
                                left: 16,
                                bottom: 16,
                                child: Text(
                                  "Savings Account",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ));
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
Row(mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(2, (index){
    return
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
    width: currentPage.value == index ? 24 : 8,
    height: 5,
    decoration: BoxDecoration(
    color: currentPage.value == index ? Colors.blue : Colors.grey,
    borderRadius: BorderRadius.circular(4)));
  })
),
              const SizedBox(height: 30),
              /// Quick Actions
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              HorizontalItems(
                itemCount: 3,
                itemBuilder: (index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SizedBox(
                      width: 130,
                      height: 130,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: colors[index],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              icons[index],
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            labels[index],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                onTap: (index) {
                  debugPrint("Tapped on ${labels[index]}");
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("You tapped ${labels[index]}")),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => screens1[index]),
                  );
                },
              ),
              const SizedBox(height: 30),
              /// Services
              const Text(
                'Services',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 16), // CHANGED: from 10 to 16

              HorizontalServices(
                itemCount: icons1.length,
                itemBuilder: (index) {
                  final isSelected = selectedService.value == index;
                  return Container( // ADDED: Container wrapper
                    width: 80, // ADDED: Fixed width
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: isSelected
                                ? Colors.blue
                                : Colors.grey.shade200,
                          ),
                          child: Center(
                            child: Icon(
                              icons1[index],
                              color: isSelected
                                  ? Colors.white
                                  : Colors.blue,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          labels1[index],
                          style: const TextStyle(fontSize: 12),
                          textAlign: TextAlign.center, // ADDED: Center alignment
                        )
                      ],
                    ),
                  );
                },
                onTap: (index) {
                  selectedService.value = index;
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                    return serviceScreens[index];
                  }));
                },
              ),

              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 4), // Add left padding to align with Cards
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => debugPrint("Scheduled Payments tapped"),
                      child: const Text(
                        "Scheduled Payments",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => debugPrint("See All tapped"),
                      child: const Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              VerticalScrolls(itemCount: scheduledPayments.length,
                  itemBuilder: (index){
                final payments = scheduledPayments[index];
                return  Container(
                    padding: const EdgeInsets.all(16),
                   margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                  BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )]),
                child: Row( children: [
                    Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade100,
                    ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                         payments.image ,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                      ) ,
                ),

                    ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          payments.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          payments.dueDate,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),

                      ],

                    ),
                  ),
                  Text(
                    payments.amount,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ]));},
                onTap: (index) {
        final payment = scheduledPayments[index];
        debugPrint("Tapped payment: ${payment.name}");
        },)
            ],
          ),
        ),
      ),
    );
  }
}