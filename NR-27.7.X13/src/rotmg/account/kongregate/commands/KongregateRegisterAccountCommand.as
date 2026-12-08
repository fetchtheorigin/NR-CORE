package rotmg.account.kongregate.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.services.RegisterAccountTask;
import rotmg.account.core.signals.UpdateAccountInfoSignal;
import rotmg.account.kongregate.view.KongregateAccountDetailDialog;
import rotmg.account.web.model.AccountData;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class KongregateRegisterAccountCommand {

    [Inject]
    public var data:AccountData;
    [Inject]
    public var task:RegisterAccountTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var update:UpdateAccountInfoSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var taskError:TaskErrorSignal;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.task, this.onSuccess(), this.onFailure());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function onSuccess():TaskSequence {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.update));
        _local1.add(new DispatchSignalTask(this.openDialog, new KongregateAccountDetailDialog()));
        return (_local1);
    }

    private function onFailure():Task {
        return (new DispatchSignalTask(this.taskError, this.task));
    }


}
}
