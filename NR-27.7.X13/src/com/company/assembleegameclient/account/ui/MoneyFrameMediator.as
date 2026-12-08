package com.company.assembleegameclient.account.ui {
import com.company.assembleegameclient.ui.dialogs.ErrorDialog;
import com.company.assembleegameclient.util.offer.Offer;

import rotmg.lib.tasks.Task;
import rotmg.account.core.model.MoneyConfig;
import rotmg.account.core.model.OfferModel;
import rotmg.account.core.services.GetOffersTask;
import rotmg.account.core.signals.PurchaseGoldSignal;
import rotmg.account.core.view.MoneyFrame;
import rotmg.arena.model.CurrentArenaRunModel;
import rotmg.arena.view.ContinueOrQuitDialog;
import rotmg.core.signals.MoneyFrameEnableCancelSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.ui.model.HUDModel;

import robotlegs.bender.bundles.mvcs.Mediator;
import robotlegs.bender.framework.api.ILogger;

public class MoneyFrameMediator extends Mediator {

    [Inject]
    public var view:MoneyFrame;
    [Inject]
    public var model:OfferModel;
    [Inject]
    public var config:MoneyConfig;
    [Inject]
    public var purchaseGold:PurchaseGoldSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var moneyFrameEnableCancelSignal:MoneyFrameEnableCancelSignal;
    [Inject]
    public var getOffers:GetOffersTask;
    [Inject]
    public var logger:ILogger;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var currentArenaRun:CurrentArenaRunModel;


    override public function initialize():void {
        this.view.buyNow.add(this.onBuyNow);
        this.view.cancel.add(this.onCancel);
        this.moneyFrameEnableCancelSignal.addOnce(this.onMoneyFrameEnableCancel);
        this.initializeViewWhenOffersAreAvailable();
    }

    private function initializeViewWhenOffersAreAvailable():void {
        if (this.model.offers) {
            this.view.initialize(this.model.offers, this.config);
        }
        else {
            this.requestOffersData();
        }
    }

    private function requestOffersData():void {
        this.getOffers.finished.addOnce(this.onOffersReceived);
        this.getOffers.start();
    }

    private function onOffersReceived(_arg1:Task, _arg2:Boolean, _arg3:String = ""):void {
        if (_arg2) {
            this.view.initialize(this.model.offers, this.config);
        }
        else {
            this.openDialog.dispatch(new ErrorDialog("Unable to get gold offer information"));
        }
    }

    override public function destroy():void {
        if (this.hudModel.gameSprite != null && this.hudModel.gameSprite.map.name_ == "Arena") {
            this.openDialog.dispatch(new ContinueOrQuitDialog(this.currentArenaRun.costOfContinue, true));
        }
        this.view.buyNow.add(this.onBuyNow);
        this.view.cancel.add(this.onCancel);
    }

    protected function onBuyNow(_arg1:Offer, _arg2:String):void {
        this.logger.info("offer {0}, paymentMethod {1}", [_arg1, _arg2]);
        this.purchaseGold.dispatch(_arg1, _arg2);
    }

    protected function onMoneyFrameEnableCancel():void {
        this.view.enableOnlyCancel();
    }

    protected function onCancel():void {
        this.closeDialogs.dispatch();
    }


}
}
