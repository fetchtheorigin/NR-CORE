package rotmg.legends.control {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.core.model.PlayerModel;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.death.model.DeathModel;
import rotmg.fame.model.FameModel;
import rotmg.legends.service.GetLegendsListTask;

public class RequestFameListCommand {

    [Inject]
    public var task:GetLegendsListTask;
    [Inject]
    public var update:FameListUpdateSignal;
    [Inject]
    public var error:TaskErrorSignal;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var player:PlayerModel;
    [Inject]
    public var death:DeathModel;
    [Inject]
    public var model:FameModel;


    public function execute():void {
        this.task.charId = this.getCharId();
        var _local1:BranchingTask = new BranchingTask(this.task, this.makeSuccess(), this.makeFailure());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function getCharId():int {
        if (((this.player.hasAccount()) && (this.death.getIsDeathViewPending()))) {
            return (this.death.getLastDeath().charId_);
        }
        return (-1);
    }

    private function makeSuccess():Task {
        return (new DispatchSignalTask(this.update));
    }

    private function makeFailure():Task {
        return (new DispatchSignalTask(this.error, this.task));
    }


}
}
