package rotmg.account {
import com.company.assembleegameclient.account.ui.MoneyFrameMediator;

import flash.display.DisplayObjectContainer;
import flash.display.LoaderInfo;

import rotmg.account.core.BuyCharacterSlotCommand;
import rotmg.account.core.commands.PurchaseGoldCommand;
import rotmg.account.core.commands.VerifyAgeCommand;
import rotmg.account.core.control.IsAccountRegisteredToBuyGoldGuard;
import rotmg.account.core.model.OfferModel;
import rotmg.account.core.services.GetCharListTask;
import rotmg.account.core.services.VerifyAgeTask;
import rotmg.account.core.signals.PurchaseGoldSignal;
import rotmg.account.core.signals.UpdateAccountInfoSignal;
import rotmg.account.core.signals.VerifyAgeSignal;
import rotmg.account.core.view.MoneyFrame;
import rotmg.account.core.view.PurchaseConfirmationDialog;
import rotmg.account.core.view.PurchaseConfirmationMediator;
import rotmg.account.kongregate.KongregateAccountConfig;
import rotmg.account.securityQuestions.commands.SaveSecurityQuestionsCommand;
import rotmg.account.securityQuestions.data.SecurityQuestionsModel;
import rotmg.account.securityQuestions.mediators.SecurityQuestionsMediator;
import rotmg.account.securityQuestions.signals.SaveSecurityQuestionsSignal;
import rotmg.account.securityQuestions.tasks.SaveSecurityQuestionsTask;
import rotmg.account.securityQuestions.view.SecurityQuestionsConfirmDialog;
import rotmg.account.securityQuestions.view.SecurityQuestionsDialog;
import rotmg.account.securityQuestions.view.SecurityQuestionsInfoDialog;
import rotmg.account.steam.SteamAccountConfig;
import rotmg.account.web.WebAccountConfig;
import rotmg.core.signals.MoneyFrameEnableCancelSignal;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.ui.signals.BuyCharacterSlotSignal;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;
import robotlegs.bender.framework.api.ILogger;

public class AccountConfig implements IConfig {

    [Inject]
    public var root:DisplayObjectContainer;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var context:IContext;
    [Inject]
    public var info:LoaderInfo;
    [Inject]
    public var logger:ILogger;


    public function configure():void {
        this.configureCommonFunctionality();
        this.configureAccountSpecificFunctionality();
        this.context.lifecycle.afterInitializing(this.init);
    }

    private function configureCommonFunctionality():void {
        this.injector.map(TaskErrorSignal).asSingleton();
        this.injector.map(UpdateAccountInfoSignal).asSingleton();
        this.injector.map(VerifyAgeTask);
        this.injector.map(GetCharListTask);
        this.injector.map(MoneyFrameEnableCancelSignal).asSingleton();
        this.injector.map(SecurityQuestionsModel).asSingleton();
        this.injector.map(OfferModel).asSingleton();
        this.injector.map(SaveSecurityQuestionsTask);
        this.mediatorMap.map(MoneyFrame).toMediator(MoneyFrameMediator);
        this.mediatorMap.map(SecurityQuestionsDialog).toMediator(SecurityQuestionsMediator);
        this.mediatorMap.map(SecurityQuestionsInfoDialog).toMediator(SecurityQuestionsMediator);
        this.mediatorMap.map(SecurityQuestionsConfirmDialog).toMediator(SecurityQuestionsMediator);
        this.mediatorMap.map(PurchaseConfirmationDialog).toMediator(PurchaseConfirmationMediator);
        this.commandMap.map(BuyCharacterSlotSignal).toCommand(BuyCharacterSlotCommand).withGuards(IsAccountRegisteredToBuyGoldGuard);
        this.commandMap.map(PurchaseGoldSignal).toCommand(PurchaseGoldCommand);
        this.commandMap.map(VerifyAgeSignal).toCommand(VerifyAgeCommand);
        this.commandMap.map(SaveSecurityQuestionsSignal).toCommand(SaveSecurityQuestionsCommand);
    }

    private function configureAccountSpecificFunctionality():void {
        if (this.isKongregate()) {
            this.context.configure(KongregateAccountConfig);
        }
        else {
            if (this.isSteam()) {
                this.context.configure(SteamAccountConfig);
            }
            else {
                this.context.configure(WebAccountConfig);
            }
        }
    }

    private function isKongregate():Boolean {
        return (!((this.info.parameters.kongregate_api_path == null)));
    }

    private function isSteam():Boolean {
        return (!((this.info.parameters.steam_api_path == null)));
    }

    private function init():void {
        this.logger.info("isKongregate {0}", [this.isKongregate()]);
        this.logger.info("isSteam {0}", [this.isSteam()]);
    }


}
}
