import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/screens/confirmation2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/horizontal_services.dart';
import 'package:ease_monie/components/recent_transferlist.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

// 🔹 Custom fill color for inputs
const Color inputFill = Color(0xFFF5F5F5);

class Confirmation extends HookWidget {
  final String receiverName;
  final String accountNumber;
  final String mobileNumber;
  final String purpose;
  final String amount;


  const Confirmation({super.key,  required this.receiverName,
    required this.accountNumber,
    required this.mobileNumber,
    required this.purpose,
    required this.amount, });

  @override
  Widget build(BuildContext context) {
    // 🔹 Example hook: a state hook
   // final counter = useState(0);
    final parsedAmount = double.tryParse(amount ?? "") ?? 0.0 ;

    //  final double parsedAmount = double.parse(amount);
    final double fee = parsedAmount * 0.1;
    final pageController = usePageController();
    final currentPage = useState(0);
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 70),
                   CustomTopBar(title: 'Confirmation'),
                  const SizedBox(height: 40),
            Text(
            'Recipient',
            style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            // color: myColor,
            ),),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Profile image
                        ClipOval(
                          child: Image.asset(
                            'assets/profilepic.png',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                receiverName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                accountNumber,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Action icon (optional, like send/arrow)
                            Icon(Icons.edit,  size: 24,
            color: Colors.grey),
                      ],
                    ),
                  ),
                  SizedBox(height: 40,),

                  Text(
                    'Card',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    height: 100,
                    child: PageView.builder(
                      controller: pageController,
                      onPageChanged: (index) {
                        currentPage.value = index;
                      },
                      itemCount: 2, // number of cards
                      itemBuilder: (context, index) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              BlocBuilder<UserBloc, UserState>(
                                buildWhen: (previous, current) => current is UserLoaded, // only rebuild when user is loaded
                                builder: (context, state) {
                                  if (state is UserLoaded) {
                                    final user = state.user; // ✅ already in memory
                                    return Stack(
                                      children: [
                                        // Background card
                                        Container(
                                          width: 100,
                                          height: 60,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(4),
                                            image: const DecorationImage(
                                              image: AssetImage('assets/fourth.png'),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),

                                        // Overlay text (user’s name)
                                        Positioned(
                                          left: 7,
                                          bottom: 40,
                                          child: Text(
                                            user.name, // ✅ no Firestore fetch, comes from bloc state
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 6,
                                              fontWeight: FontWeight.bold,
                                              shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),

                              const SizedBox(width: 16),

                              // Receiver details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Debit Card', // <-- from your Bloc state
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 0),
                                    Text(
                                      'Master Card', // <-- from your Bloc state
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Edit icon
                            IconButton(
                                  icon: const Icon(
                                    Icons.arrow_forward_ios, // the arrow icon
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    // 👉 put what should happen when the arrow is tapped
                                    print("Arrow tapped!");
                                    // Example: Navigator.push(...) to another screen
                                  },
                                ),

                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 10,),
                  Row( mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(2, (index){
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentPage.value == index ? 24 : 8,
                        height: 5,
                          decoration: BoxDecoration(
                              color: currentPage.value == index ? Colors.blue : Colors.grey,
                              borderRadius: BorderRadius.circular(4)));

                    })
                  ),
    SizedBox(height: 30,),
    Text('Transfer Details', // <-- from your Bloc state
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    padding: const EdgeInsets.all(12), // add padding inside
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200, // lighter grey background
                      borderRadius: BorderRadius.circular(8), // rounded corners
                    ),
                    child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            const Text(
            "Transfer Amount:",
            style: TextStyle(
            color: Colors.black54, // lighter label
            fontSize: 15,
            fontWeight: FontWeight.w500,
            ),
            ),
            Text(
            "$amount USD",
            style: const TextStyle(
            color: Colors.black, // darker value
            fontSize: 16,
            fontWeight: FontWeight.bold,
            ),
            ),
            ],
            ),
            ),

            const Divider(),

            Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            const Text(
            "Transfer Fee:",
            style: TextStyle(
            color: Colors.black54,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            ),
            ),
            Text(
            "${fee.toStringAsFixed(2)} USD",
            style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            ),
            ),
            ],
            ),
            ),

            const Divider(),

            Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            const Text(
            "Total:",
            style: TextStyle(
            color: Colors.black54,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            ),
            ),
            Text(
            "${(parsedAmount * 1.1).toStringAsFixed(2)} USD",
            style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            ),
            ),
            ]),


            )
            ],
            )
                  ),
SizedBox(height: 70,),
                  ReusableButton(text: 'Continue', onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return Confirmation2(
                          receiverName: receiverName, accountNumber: accountNumber, mobileNumber: mobileNumber, purpose: purpose, amount: amount);
                    }));
                  })

                ]

              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),


    );
  }
  Widget _circleButton({
    required IconData icon,
    required Color iconColor,
    Color? background,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: background ?? Colors.grey.shade300, // runtime default
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }


}

