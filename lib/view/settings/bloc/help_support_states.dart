import '../model/help_support_model.dart';

abstract class HelpSupportState{}

class HelpSupportInitialState extends HelpSupportState{}

class HelpSupportLoadingState extends HelpSupportState{}

class HelpSupportLoadedState extends HelpSupportState{
  final HelpSupportModel helpSupportModel;

  HelpSupportLoadedState(this.helpSupportModel);
}

class HelpSupportErrorState extends HelpSupportState{
  final String error;

  HelpSupportErrorState(this.error);
}