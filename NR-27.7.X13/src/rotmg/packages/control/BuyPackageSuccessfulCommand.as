package rotmg.packages.control {
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.packages.view.PackageInfoDialog;
import rotmg.text.model.TextKey;

public class BuyPackageSuccessfulCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        this.openDialog.dispatch(this.makeDialog());
    }

    private function makeDialog():PackageInfoDialog {
        return (new PackageInfoDialog().setTitle(TextKey.PACKAGE_PURCHASED_TITLE).setBody(TextKey.PACKAGE_PURCHASED_MESSAGE, TextKey.PACKAGE_PURCHASED_BODY));
    }


}
}
