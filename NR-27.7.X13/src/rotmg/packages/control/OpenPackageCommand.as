package rotmg.packages.control {
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.packages.model.PackageInfo;
import rotmg.packages.services.PackageModel;
import rotmg.packages.view.PackageOfferDialog;

import robotlegs.bender.bundles.mvcs.Command;

public class OpenPackageCommand extends Command {

    [Inject]
    public var openDialogSignal:OpenDialogSignal;
    [Inject]
    public var packageModel:PackageModel;
    [Inject]
    public var packageId:int;
    [Inject]
    public var alreadyBoughtPackage:AlreadyBoughtPackageSignal;


    override public function execute():void {
        var _local1:PackageInfo;
        if (this.packageModel.canPurchasePackage(this.packageId)) {
            _local1 = this.packageModel.getPackageById(this.packageId);
            this.openDialogSignal.dispatch(new PackageOfferDialog().setPackage(_local1));
        }
        else {
            this.alreadyBoughtPackage.dispatch();
        }
    }


}
}
