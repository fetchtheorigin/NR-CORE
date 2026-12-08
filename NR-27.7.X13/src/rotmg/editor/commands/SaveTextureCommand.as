package rotmg.editor.commands {
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.editor.services.SaveTextureTask;

public class SaveTextureCommand {

    [Inject]
    public var task:SaveTextureTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var closeDialog:CloseDialogsSignal;


    public function execute():void {
        var _local_1:TaskSequence = new TaskSequence();
        _local_1.add(this.task);
        _local_1.add(new DispatchSignalTask(this.closeDialog));
        this.monitor.add(_local_1);
        _local_1.start();
    }


}
}
