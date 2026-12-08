package rotmg.promotions.view {
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.FlushPopupStartupQueueSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.game.signals.SetWorldInteractionSignal;
import rotmg.promotions.model.BeginnersPackageModel;
import rotmg.promotions.signals.BuyBeginnersPackageSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class BeginnersPackageOfferDialogMediator extends Mediator {

    [Inject]
    public var view:BeginnersPackageOfferDialog;
    [Inject]
    public var model:BeginnersPackageModel;
    [Inject]
    public var closeDialog:CloseDialogsSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var buyPackage:BuyBeginnersPackageSignal;
    [Inject]
    public var setWorldInteraction:SetWorldInteractionSignal;
    [Inject]
    public var dailyLoginModel:DailyLoginModel;
    [Inject]
    public var flushStartupQueue:FlushPopupStartupQueueSignal;


    override public function initialize():void {
        this.view.buy.add(this.onBuy);
        this.view.close.add(this.onClose);
        this.view.setTimeRemaining(this.model.getDaysRemaining());
        this.view.centerOnScreen();
        this.setWorldInteraction.dispatch(false);
    }

    override public function destroy():void {
        this.view.buy.remove(this.onBuy);
        this.view.close.remove(this.onClose);
        this.setWorldInteraction.dispatch(true);
    }

    private function onBuy():void {
        this.closeDialog.dispatch();
        this.buyPackage.dispatch();
    }

    private function onClose():void {
        this.closeDialog.dispatch();
        this.flushStartupQueue.dispatch();
    }


}
}
