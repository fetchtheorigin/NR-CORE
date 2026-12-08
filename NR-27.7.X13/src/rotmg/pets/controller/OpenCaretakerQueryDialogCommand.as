package rotmg.pets.controller {
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.pets.view.dialogs.CaretakerQueryDialog;

public class OpenCaretakerQueryDialogCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        var _local1:CaretakerQueryDialog = new CaretakerQueryDialog();
        this.openDialog.dispatch(_local1);
    }


}
}
