package rotmg.startup.model.impl {
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.startup.model.api.StartupDelegate;

import org.osflash.signals.Signal;
import org.swiftsuspenders.Injector;

public class SignalTaskDelegate implements StartupDelegate {

    public var injector:Injector;
    public var signalClass:Class;
    public var priority:int;


    public function getPriority():int {
        return (this.priority);
    }

    public function make():Task {
        var _local1:Signal = this.injector.getInstance(this.signalClass);
        return (new DispatchSignalTask(_local1));
    }


}
}
