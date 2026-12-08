package rotmg.promotions {
import rotmg.packages.control.BeginnersPackageAvailableSignal;
import rotmg.promotions.commands.BuyBeginnersPackageCommand;
import rotmg.promotions.commands.MakeBeginnersPackagePaymentCommand;
import rotmg.promotions.commands.ShowBeginnersPackageCommand;
import rotmg.promotions.model.BeginnersPackageModel;
import rotmg.promotions.signals.BuyBeginnersPackageSignal;
import rotmg.promotions.signals.MakeBeginnersPackagePaymentSignal;
import rotmg.promotions.signals.ShowBeginnersPackageSignal;
import rotmg.promotions.view.BeginnersPackageButton;
import rotmg.promotions.view.BeginnersPackageButtonMediator;
import rotmg.promotions.view.BeginnersPackageOfferDialog;
import rotmg.promotions.view.BeginnersPackageOfferDialogMediator;
import rotmg.promotions.view.WebChoosePaymentTypeDialog;
import rotmg.promotions.view.WebChoosePaymentTypeDialogMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class PromotionsConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.injector.map(BeginnersPackageModel).asSingleton();
        this.injector.map(BeginnersPackageAvailableSignal).asSingleton();
        this.mediatorMap.map(BeginnersPackageButton).toMediator(BeginnersPackageButtonMediator);
        this.mediatorMap.map(BeginnersPackageOfferDialog).toMediator(BeginnersPackageOfferDialogMediator);
        this.mediatorMap.map(WebChoosePaymentTypeDialog).toMediator(WebChoosePaymentTypeDialogMediator);
        this.commandMap.map(ShowBeginnersPackageSignal).toCommand(ShowBeginnersPackageCommand);
        this.commandMap.map(BuyBeginnersPackageSignal).toCommand(BuyBeginnersPackageCommand);
        this.commandMap.map(MakeBeginnersPackagePaymentSignal).toCommand(MakeBeginnersPackagePaymentCommand);
    }


}
}
