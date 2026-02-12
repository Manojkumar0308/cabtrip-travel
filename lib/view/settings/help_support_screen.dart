import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/settings/bloc/help_support_cubit.dart';
import 'package:customer/view/settings/bloc/help_support_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../core/styles/colorsRes.dart';
import 'help_n_support_methods.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(screenName: 'Help & Support', showActions: false),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(20.h),

              CustomText(
                text: 'Safety Features',
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
              Gap(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  helpWidgets(
                    context,
                    text: 'Built-in Safety\nMeasures',
                    icon: 'secure.png',
                  ),
                  helpWidgets(
                    context,
                    text: 'Driver Verification\n& Identity Check',
                    icon: 'identity.png',
                  ),
                ],
              ),
              Gap(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  helpWidgets(
                    context,
                    text: 'Pre-Ride\nInformation',
                    icon: 'proRide.png',
                  ),
                  helpWidgets(
                    context,
                    text: 'Secure\nCommunication',
                    icon: 'comunication.png',
                  ),
                ],
              ),
              Gap(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  helpWidgets(
                    context,
                    text: '24/7 Help &\n Emergency',
                    icon: 'emergency.png',
                  ),
                  helpWidgets(
                    context,
                    text: 'Vehicle Inspection\nStandards',
                    icon: 'vahicle_inspection.png',
                  ),
                ],
              ),
              Gap(30.h),

              BlocConsumer<HelpSupportCubit,HelpSupportState>(
                builder: (context,state) {
                  if(state is HelpSupportLoadingState){
       return Center(child: CircularProgressIndicator(color: ColorsRes.buttonColor,strokeWidth: 3,));
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: ()async{
                        final cubit =  context.read<HelpSupportCubit>();
                       await cubit.getHelpSupport().then((value){
                         if(state is HelpSupportLoadedState){
                       final data =   state.helpSupportModel;
                       if(data.status == true){
                         HelpSupportMethods.openEmail(
                           data.data?.companyEmailId ?? "abc@gmail.com",
                           subject: "Booking Query",
                           body: "Hi team, I have a question about my booking...",
                         );
                       }
                         }
                       });




                        },
                        child: Container(
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Center(
                              child: Image.asset(
                                'assets/images/email.png',
                                height: 45,
                                width: 45,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      InkWell(
                        onTap: ()async{
                          final cubit =  context.read<HelpSupportCubit>();
                          await cubit.getHelpSupport().then((value){
                            if(state is HelpSupportLoadedState){
                              final data =   state.helpSupportModel;
                              if(data.status == true){
                                HelpSupportMethods. openWhatsApp(data.data?.companyWhatsappNo??"911234567890", message: "Hello! I’d like to book a cab.");
                              }
                            }
                          });

                        },
                        child: Container(
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Center(
                              child: Image.asset(
                                'assets/images/social.png',
                                height: 45,
                                width: 45,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }, listener: (BuildContext context, Object? state) {  },
              ),
              InkWell(
                onTap: ()async{
                  final cubit =  context.read<HelpSupportCubit>();
                  await cubit.getHelpSupport().then((value){
                    HelpSupportMethods. openDialer('+91${cubit.phone ??'+91123456789' }');
                  });

                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 40.0),
                  child: CustomButtonWidget(
                    color: Color(0xffFF5151),
                    child: CustomText(text: 'Emergency Call'),
                  ),
                ),
              ),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget helpWidgets(context, {String? text, String? icon}) {
    return Stack(
      children: [
        Container(
          height: 110.h,
          width: MediaQuery.of(context).size.width / 2.3,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Color(0xFFF1DBAA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: text.toString(),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 10,
          right: 10,
          child: Image.asset('assets/images/${icon}', height: 40.h),
        ),
      ],
    );
  }
}
