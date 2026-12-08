package rotmg.core.service {
import com.company.assembleegameclient.ui.dialogs.ErrorDialog;

import rotmg.lib.tasks.BaseTask;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.ui.view.NotEnoughGoldDialog;

public class PurchaseCharacterErrorTask extends BaseTask {

    [Inject]
    public var openDialog:OpenDialogSignal;
    public var parentTask:PurchaseCharacterClassTask;


    override protected function startTask():void {
        if (this.parentTask.error == "Not enough Gold.") {
            this.openDialog.dispatch(new NotEnoughGoldDialog());
        }
        else {
            this.openDialog.dispatch(new ErrorDialog(this.parentTask.error));
        }
    }


}
}
