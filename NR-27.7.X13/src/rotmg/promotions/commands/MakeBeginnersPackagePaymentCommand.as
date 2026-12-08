package rotmg.promotions.commands {
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.core.PaymentData;
import rotmg.account.core.services.MakePaymentTask;
import rotmg.packages.control.InitPackagesSignal;
import rotmg.promotions.model.BeginnersPackageModel;

public class MakeBeginnersPackagePaymentCommand {

    [Inject]
    public var data:PaymentData;
    [Inject]
    public var task:MakePaymentTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var model:BeginnersPackageModel;
    [Inject]
    public var init:InitPackagesSignal;


    public function execute():void {
        this.monitor.add(this.task);
        this.task.start();
        this.model.markAsPurchased();
        this.init.dispatch();
    }


}
}
