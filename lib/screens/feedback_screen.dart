import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ming_cute_icons/ming_cute_icons.dart';
import 'package:vpn_app/helpers/constants.dart';
import 'feedback_detail_screen.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final List<String> _feedbackOptions = [
    'App Experience',
    'Bug or Issue',
    'Speed/Connection',
    'VPN Not Working',
    'Payment/Billing',
    'Feature Request',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //app bar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text('feed_back'.tr, style: const TextStyle(fontSize: 18)),
      ),

      body: _faqData(),
    );
  }

  _faqData() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'send_feedback'.tr,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'feed_back_des'.tr,
              style: TextStyle(color: textSecondry, fontSize: 14),
            ),
          ],
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: secondry,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListView.builder(
          itemCount: _feedbackOptions.length,
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          itemBuilder: (ctx, i) {
            return Column(
              children: [
                ListTile(
                  onTap: () {
                    // Handle feedback option selection
                    print('Selected feedback option: ${_feedbackOptions[i]}');
                    // Navigate to FeedbackDetailScreen

                    Get.to(
                      () => FeedbackDetailScreen(),
                      arguments: {
                        'feedbackTitle': _feedbackOptions[i] == 'Other'
                            ? ''
                            : _feedbackOptions[i],
                      },
                    );
                  },
                  title: Text(
                    _feedbackOptions[i],
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: Icon(
                    MingCuteIcons.mgc_arrow_right_line,
                    color: iconColor,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Divider(color: textSecondry, thickness: 0.5),
                ),
              ],
            );
          },
        ),
      ),
    ],
  );
}
