package rotmg.classes.control {
import rotmg.lib.tasks.TaskMonitor;
import rotmg.classes.model.CharacterSkin;
import rotmg.classes.model.CharacterSkinState;
import rotmg.classes.services.BuySkinTask;
import rotmg.core.model.PlayerModel;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.ui.view.NotEnoughGoldDialog;

public class BuyCharacterSkinCommand {

    [Inject]
    public var skin:CharacterSkin;
    [Inject]
    public var model:PlayerModel;
    [Inject]
    public var task:BuySkinTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        if (this.isSkinPurchasable()) {
            this.enterPurchaseFlow();
        }
    }

    private function enterPurchaseFlow():void {
        if (this.isSkinAffordable()) {
            this.purchaseSkin();
        }
        else {
            this.enterGetCreditsFlow();
        }
    }

    private function isSkinPurchasable():Boolean {
        return ((this.skin.getState() == CharacterSkinState.PURCHASABLE));
    }

    private function isSkinAffordable():Boolean {
        return ((this.model.getCredits() >= this.skin.cost));
    }

    private function purchaseSkin():void {
        this.monitor.add(this.task);
        this.task.start();
    }

    private function enterGetCreditsFlow():void {
        this.openDialog.dispatch(new NotEnoughGoldDialog());
    }


}
}
