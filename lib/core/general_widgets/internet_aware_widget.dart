import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/logic/internet/internet_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/core/general_widgets/show_custom_dialog.dart';


/// Monitor the internet connections and shows popup when there is no internet connection
class InternetAwareWidget extends StatefulWidget {
  const InternetAwareWidget({super.key, required this.child});

  final Widget child;

  static bool isDialogShowing = false;

  @override
  State<InternetAwareWidget> createState() => _InternetAwareWidgetState();
}

class _InternetAwareWidgetState extends State<InternetAwareWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetCubit, InternetState>(
      listener: (context, state) {
        if (state == InternetState.noInternet) {
          if (InternetAwareWidget.isDialogShowing) {
            //Popup already showing
            return;
          }
          InternetAwareWidget.isDialogShowing = true;

          showCustomDialog(context,
              child: CustomInfoWidget(
                title: 'No Internet',
                contentText: 'Please Check Your Internet Connection!',
                buttonVisibility: true,
                onButtonPressed: () {
                  SystemNavigator.pop();
                  Navigator.of(context).pop();
                },
                withoutButtonFunction: () {

                },
              ));
        } else {
          //Check Popup is showing or not
          if (InternetAwareWidget.isDialogShowing) {
            InternetAwareWidget.isDialogShowing = false;
            // hide popup
            Navigator.of(context).pop();
            return;
          }
        }
      },
      child: widget.child,
    );
  }
}
