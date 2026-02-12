import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/logic/notification/notification_cubit.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/profile/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:shimmer/shimmer.dart';

import '../core/styles/colorsRes.dart';
import '../logic/base_state.dart';

class NotificationScreen extends StatefulWidget {
 const NotificationScreen({super.key,this.fromNotification = false});
  final bool fromNotification;
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    context.read<NotificationCubit>().getNotifications();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppbar(screenName: 'Notifications', showActions: false,fromNotification: widget.fromNotification,),
      body: BlocBuilder<NotificationCubit, BaseState>(
        builder: (context, state) {
          if (state is NotificationLoadingState) {
            final status = state.notificationModel;
            final notifications = state.notificationModel?.data;

            return ListView.builder(
              shrinkWrap: true,
              itemCount: notifications?.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey.shade300,
                                  highlightColor: Colors.grey.shade100,
                                  child: Container(
                                    height: 15,
                                    width: 45,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Container(
                                  height: 15,
                                  width:
                                      MediaQuery.of(context).size.width * 0.65,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          if (state is NotificationErrorState) {
            final error = state.error;
            return Center(
              child: CustomText(
                text: error,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            );
          }
          if (state is NotificationLoadedState) {
            final notificationsData = state.notificationModel;
            final notification = notificationsData?.data;
            if (notificationsData?.status == false) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/notifications.png',
                      height: 180,
                      width: 150,
                    ),
                    SizedBox(height: 10),
                    CustomText(
                      text: 'No new notifications!',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text:
                          '''You're all caught up! We'll notify you about important updates''',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: notificationsData?.data?.length,
                      itemBuilder: (context, index) {
                        if (notification!.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: 'No Notifications available',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          );
                        }
                        final notifications = notification[index];

                        return Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: CustomContainer(
                            title: notifications.title ?? 'N/A',
                            detail: notifications.shortDescription ?? 'N/A',
                            dateTime:
                                '${notifications.date ?? 'N/A'}, ${notifications.time ?? 'N/A'}',
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ColorsRes.buttonColor.withOpacity(0.23),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(7.0),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorsRes.buttonColor,
                                  ),
                                  child: Icon(LucideIcons.bell, size: 16),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            );
          }
          ;
          return SizedBox.shrink();
        },
      ),
    );
  }
}
