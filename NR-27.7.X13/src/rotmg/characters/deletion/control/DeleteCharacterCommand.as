package rotmg.characters.deletion.control {
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;

import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.characters.deletion.service.DeleteCharacterTask;
import rotmg.characters.deletion.view.DeletingCharacterView;
import rotmg.core.signals.SetScreenSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class DeleteCharacterCommand {

    [Inject]
    public var task:DeleteCharacterTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var setScreen:SetScreenSignal;


    public function execute():void {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.openDialog, new DeletingCharacterView()));
        _local1.add(new BranchingTask(this.task, this.onSuccess(), this.onFailure()));
        this.monitor.add(_local1);
        _local1.start();
    }

    private function onSuccess():Task {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.setScreen, new CharacterSelectionAndNewsScreen()));
        _local1.add(new DispatchSignalTask(this.closeDialogs));
        return (_local1);
    }

    private function onFailure():Task {
        return (new DispatchSignalTask(this.openDialog, "Unable to delete character"));
    }


}
}
