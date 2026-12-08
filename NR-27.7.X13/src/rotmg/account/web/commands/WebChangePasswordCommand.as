package rotmg.account.web.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.core.services.ChangePasswordTask;
import rotmg.account.web.view.WebAccountDetailDialog;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class WebChangePasswordCommand {

    [Inject]
    public var task:ChangePasswordTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var close:CloseDialogsSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var loginError:TaskErrorSignal;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.task, this.makeSuccess(), this.makeFailure());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccess():Task {
        return new DispatchSignalTask(this.openDialog, new WebAccountDetailDialog());
    }

    private function makeFailure():Task {
        return (new DispatchSignalTask(this.loginError, this.task));
    }


}
}
