package rotmg.account.core.commands {
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;
import com.company.assembleegameclient.ui.dialogs.ErrorDialog;

import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.core.services.VerifyAgeTask;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class VerifyAgeCommand {

    private const UNABLE_TO_VERIFY:String = "Unable to verify age";

    [Inject]
    public var task:VerifyAgeTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var setScreen:SetScreenWithValidDataSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.task);
        _local1.addSuccessTask(this.makeSuccessTask());
        _local1.addFailureTask(this.makeFailureTask());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccessTask():Task {
        return (new DispatchSignalTask(this.setScreen, new CharacterSelectionAndNewsScreen()));
    }

    private function makeFailureTask():Task {
        return (new DispatchSignalTask(this.openDialog, new ErrorDialog(this.UNABLE_TO_VERIFY)));
    }


}
}
