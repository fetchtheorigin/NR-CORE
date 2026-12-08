package rotmg.account.kongregate.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.core.services.RelayLoginTask;
import rotmg.ui.signals.RefreshScreenAfterLoginSignal;

public class KongregateRelayApiLoginCommand {

    [Inject]
    public var relay:RelayLoginTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var refresh:RefreshScreenAfterLoginSignal;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.relay);
        _local1.addSuccessTask(new DispatchSignalTask(this.refresh));
        this.monitor.add(_local1);
        _local1.start();
    }


}
}
