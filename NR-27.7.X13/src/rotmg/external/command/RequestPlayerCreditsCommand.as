package rotmg.external.command {
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.external.service.RequestPlayerCreditsTask;

import org.swiftsuspenders.Injector;

import robotlegs.bender.bundles.mvcs.Command;

public class RequestPlayerCreditsCommand extends Command {

    [Inject]
    public var taskMonitor:TaskMonitor;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var requestPlayerCreditsComplete:RequestPlayerCreditsCompleteSignal;


    override public function execute():void {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(this.injector.getInstance(RequestPlayerCreditsTask));
        _local1.add(new DispatchSignalTask(this.requestPlayerCreditsComplete));
        this.taskMonitor.add(_local1);
        _local1.start();
    }


}
}
