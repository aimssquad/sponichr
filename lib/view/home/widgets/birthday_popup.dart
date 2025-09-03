import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:swc/const%20/urls.dart';
import 'package:swc/main.dart';
import 'package:swc/services/do_contact.dart';
import 'package:swc/utils/color.dart';

class BirthdayPopup extends StatefulWidget {
  final String name;
  final String designation;
  final String imageUrl;
  final String phone;

  const BirthdayPopup({
    super.key,
    required this.name,
    required this.designation,
    required this.imageUrl,
    required this.phone
  });

  @override
  State<BirthdayPopup> createState() => _BirthdayPopupState();
}

class _BirthdayPopupState extends State<BirthdayPopup> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lottie background animation
          Center(
            child: SizedBox(
              height: 500.h,
              width: 700.w,
              child: Lottie.asset('assets/lottie/baloons.json', fit: BoxFit.fill),
            ),
          ),

          // Confetti
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            gravity: 0.2,
          ),

          // Card Content with close button inside
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 10)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 30), // give space for close button
                    CircleAvatar(
                      radius: 55,
                      backgroundImage: (widget.imageUrl != null && widget.imageUrl != "")
                          ? NetworkImage('$imageBaseUrl${widget.imageUrl}')
                          : null,
                    ).animate().scale(duration: 500.ms),

                    const SizedBox(height: 12),

                    Text(
                      "🎉 Happy Birthday! 🎉",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.pink),
                    ),

                    Text(
                      widget.name,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),

                    Text(
                      widget.designation,
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: () async {
                        await DoContact().whatsappMsg(context, widget.phone);
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.cake),
                      label: Text("Send Wishes",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor1,
                        iconColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                    )
                  ],
                ),
              ),

              // Close button inside white card
              Positioned(
                top: -10,
                right: 10,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(Icons.close, size: 20, color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}
