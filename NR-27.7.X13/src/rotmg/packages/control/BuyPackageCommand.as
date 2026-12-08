package rotmg.packages.control {
import rotmg.lib.tasks.TaskMonitor;
import rotmg.packages.services.BuyPackageTask;

public class BuyPackageCommand {

    [Inject]
    public var buyPackageTask:BuyPackageTask;
    [Inject]
    public var taskMonitor:TaskMonitor;


    public function execute():void {
        this.taskMonitor.add(this.buyPackageTask);
        this.buyPackageTask.start();
    }


}
}
