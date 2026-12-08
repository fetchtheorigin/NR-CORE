package rotmg.core.commands {
import com.company.assembleegameclient.objects.ObjectLibrary;

import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.Task;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.Account;
import rotmg.account.core.services.GetCharListTask;
import rotmg.account.core.view.RegisterPromptDialog;
import rotmg.core.model.PlayerModel;
import rotmg.core.service.PurchaseCharacterClassTask;
import rotmg.core.service.PurchaseCharacterErrorTask;
import rotmg.core.signals.BuyCharacterPendingSignal;
import rotmg.core.signals.UpdateNewCharacterScreenSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.text.model.TextKey;
import rotmg.ui.view.NotEnoughGoldDialog;

public class PurchaseCharacterCommand {

    [Inject]
    public var classType:int;
    [Inject]
    public var account:Account;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var playerModel:PlayerModel;
    [Inject]
    public var updateNewCharacterScreen:UpdateNewCharacterScreenSignal;
    [Inject]
    public var buyCharacterPending:BuyCharacterPendingSignal;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var task:PurchaseCharacterClassTask;
    [Inject]
    public var failure:PurchaseCharacterErrorTask;
    [Inject]
    public var charList:GetCharListTask;
    private var cost:int;


    public function execute():void {
        this.cost = this.getCostToUnlockCharacter();
        if (!this.account.isRegistered()) {
            this.showPromptToRegister();
        }
        else {
            if (this.isCharacterUnlockAffordable()) {
                this.purchaseCharacterClass();
            }
            else {
                this.showNotEnoughGoldDialog();
            }
        }
    }

    private function showPromptToRegister():void {
        this.openDialog.dispatch(new RegisterPromptDialog("In order to unlock a class type you must be a registered user."));
        this.updateNewCharacterScreen.dispatch();
    }

    private function purchaseCharacterClass():void {
        this.playerModel.changeCredits((-1 * this.cost));
        this.buyCharacterPending.dispatch(this.classType);
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new BranchingTask(this.task, this.charList, this.makeFailureTask()));
        _local1.add(new DispatchSignalTask(this.updateNewCharacterScreen));
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeFailureTask():Task {
        this.failure.parentTask = this.task;
        return (this.failure);
    }

    private function showNotEnoughGoldDialog():void {
        var _local1:NotEnoughGoldDialog = new NotEnoughGoldDialog();
        _local1.setTextParams(TextKey.PURCHASECHARACTER_CHARACTERCOST, {"cost": this.cost});
        this.openDialog.dispatch(_local1);
        this.updateNewCharacterScreen.dispatch();
    }

    private function getCostToUnlockCharacter():int {
        return (ObjectLibrary.xmlLibrary_[this.classType].UnlockCost);
    }

    private function isCharacterUnlockAffordable():Boolean {
        return (((!(this.cost)) || ((this.cost <= this.playerModel.getCredits()))));
    }


}
}
