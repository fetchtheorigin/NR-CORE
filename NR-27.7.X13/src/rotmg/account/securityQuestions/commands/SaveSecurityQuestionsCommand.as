package rotmg.account.securityQuestions.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.securityQuestions.data.SecurityQuestionsModel;
import rotmg.account.securityQuestions.tasks.SaveSecurityQuestionsTask;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.CloseDialogsSignal;

public class SaveSecurityQuestionsCommand {

    [Inject]
    public var task:SaveSecurityQuestionsTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var taskError:TaskErrorSignal;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var securityQuestionsModel:SecurityQuestionsModel;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.task, this.makeSuccess(), this.makeFailure());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccess():Task {
        var task:Task = new DispatchSignalTask(this.closeDialogs);
        this.securityQuestionsModel.showSecurityQuestionsOnStartup = false;
        return task;
    }

    private function makeFailure():DispatchSignalTask {
        return (new DispatchSignalTask(this.taskError, this.task));
    }


}
}
