package rotmg.account.web.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.services.RegisterAccountTask;
import rotmg.account.core.signals.UpdateAccountInfoSignal;
import rotmg.account.web.view.WebAccountDetailDialog;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class WebRegisterAccountCommand {

    [Inject]
    public var task:RegisterAccountTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var taskError:TaskErrorSignal;
    [Inject]
    public var updateAccount:UpdateAccountInfoSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.task, this.makeSuccess(), this.makeFailure());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccess():Task {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.updateAccount));
        _local1.add(new DispatchSignalTask(this.openDialog, new WebAccountDetailDialog()));
        return (_local1);
    }

    private function makeFailure():DispatchSignalTask {
        return (new DispatchSignalTask(this.taskError, this.task));
    }


}
}
