package rotmg.promotions.commands {
import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.Account;
import rotmg.account.core.services.GetOffersTask;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.promotions.model.BeginnersPackageModel;
import rotmg.promotions.service.GetDaysRemainingTask;
import rotmg.promotions.view.AlreadyPurchasedBeginnersPackageDialog;
import rotmg.promotions.view.BeginnersPackageOfferDialog;

public class ShowBeginnersPackageCommand {

    [Inject]
    public var account:Account;
    [Inject]
    public var model:BeginnersPackageModel;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var getDaysRemaining:GetDaysRemainingTask;
    [Inject]
    public var getOffers:GetOffersTask;
    [Inject]
    public var monitor:TaskMonitor;


    public function execute():void {
        var _local1:BranchingTask = new BranchingTask(this.getDaysRemaining, this.makeSuccessTask(), this.makeFailureTask());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccessTask():Task {
        var _local1:TaskSequence = new TaskSequence();
        ((this.account.isRegistered()) && (_local1.add(this.getOffers)));
        _local1.add(new DispatchSignalTask(this.openDialog, new BeginnersPackageOfferDialog()));
        return (_local1);
    }

    private function makeFailureTask():Task {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.openDialog, new AlreadyPurchasedBeginnersPackageDialog()));
        return (_local1);
    }


}
}
