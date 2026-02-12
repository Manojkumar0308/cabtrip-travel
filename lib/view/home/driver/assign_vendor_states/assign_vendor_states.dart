import '../models/assigned_vendor_model.dart';

abstract class AssignedVendorState{}

class AssignedVendorInitialState extends AssignedVendorState{}
class AssignedVendorLoadingState extends AssignedVendorState{}
class AssignedVendorLoadedState extends AssignedVendorState{
  final AssignedVendorModel assignedVendorModel;

  AssignedVendorLoadedState(this.assignedVendorModel);
}
class AssignedVendorErrorState extends AssignedVendorState{
  final String error;

  AssignedVendorErrorState(this.error);
}