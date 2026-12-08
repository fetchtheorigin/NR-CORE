package rotmg.startup.control {
import rotmg.lib.tasks.TaskMonitor;

public class StartupCommand {

    [Inject]
    public var startup:StartupSequence;
    [Inject]
    public var monitor:TaskMonitor;


    public function execute():void {
        this.monitor.add(this.startup);
        this.startup.start();
    }


}
}
