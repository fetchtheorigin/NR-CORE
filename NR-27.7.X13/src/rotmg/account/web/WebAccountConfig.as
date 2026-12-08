package rotmg.account.web {
import rotmg.account.core.Account;
import rotmg.account.core.model.MoneyConfig;
import rotmg.account.core.services.ChangePasswordTask;
import rotmg.account.core.services.LoadAccountTask;
import rotmg.account.core.services.LoginTask;
import rotmg.account.core.services.MakePaymentTask;
import rotmg.account.core.services.PurchaseGoldTask;
import rotmg.account.core.services.RegisterAccountTask;
import rotmg.account.core.services.SendConfirmEmailAddressTask;
import rotmg.account.core.services.SendPasswordReminderTask;
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.account.core.signals.LoginSignal;
import rotmg.account.core.signals.LogoutSignal;
import rotmg.account.core.signals.OpenAccountInfoSignal;
import rotmg.account.core.signals.RegisterSignal;
import rotmg.account.core.signals.SendPasswordReminderSignal;
import rotmg.account.web.commands.WebChangePasswordCommand;
import rotmg.account.web.commands.WebLoginCommand;
import rotmg.account.web.commands.WebLogoutCommand;
import rotmg.account.web.commands.WebOpenAccountInfoCommand;
import rotmg.account.web.commands.WebRegisterAccountCommand;
import rotmg.account.web.commands.WebSendPasswordReminderCommand;
import rotmg.account.web.commands.WebSetPaymentDataCommand;
import rotmg.account.web.model.WebMoneyConfig;
import rotmg.account.web.services.WebChangePasswordTask;
import rotmg.account.web.services.WebLoadAccountTask;
import rotmg.account.web.services.WebLoginTask;
import rotmg.account.web.services.WebMakePaymentTask;
import rotmg.account.web.services.WebPurchaseGoldTask;
import rotmg.account.web.services.WebRegisterAccountTask;
import rotmg.account.web.services.WebSendPasswordReminderTask;
import rotmg.account.web.services.WebSendVerificationEmailTask;
import rotmg.account.web.signals.WebChangePasswordSignal;
import rotmg.account.web.view.WebAccountDetailDialog;
import rotmg.account.web.view.WebAccountDetailMediator;
import rotmg.account.web.view.WebAccountInfoMediator;
import rotmg.account.web.view.WebAccountInfoView;
import rotmg.account.web.view.WebChangePasswordDialog;
import rotmg.account.web.view.WebChangePasswordDialogForced;
import rotmg.account.web.view.WebChangePasswordMediator;
import rotmg.account.web.view.WebChangePasswordMediatorForced;
import rotmg.account.web.view.WebForgotPasswordDialog;
import rotmg.account.web.view.WebForgotPasswordMediator;
import rotmg.account.web.view.WebLoginDialog;
import rotmg.account.web.view.WebLoginDialogForced;
import rotmg.account.web.view.WebLoginMediator;
import rotmg.account.web.view.WebLoginMediatorForced;
import rotmg.account.web.view.WebRegisterDialog;
import rotmg.account.web.view.WebRegisterMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class WebAccountConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.mapModel();
        this.mapCommands();
        this.mapMediators();
        this.mapTasks();
    }

    protected function mapModel():void {
        this.injector.map(Account).toSingleton(WebAccount);
        this.injector.map(MoneyConfig).toSingleton(WebMoneyConfig);
    }

    protected function mapCommands():void {
        this.commandMap.map(OpenAccountInfoSignal).toCommand(WebOpenAccountInfoCommand);
        this.commandMap.map(LoginSignal).toCommand(WebLoginCommand);
        this.commandMap.map(LogoutSignal).toCommand(WebLogoutCommand);
        this.commandMap.map(WebChangePasswordSignal).toCommand(WebChangePasswordCommand);
        this.commandMap.map(SendPasswordReminderSignal).toCommand(WebSendPasswordReminderCommand);
        this.commandMap.map(RegisterSignal).toCommand(WebRegisterAccountCommand);
        this.commandMap.map(CharListDataSignal).toCommand(WebSetPaymentDataCommand);
    }

    protected function mapMediators():void {
        this.mediatorMap.map(WebAccountInfoView).toMediator(WebAccountInfoMediator);
        this.mediatorMap.map(WebChangePasswordDialog).toMediator(WebChangePasswordMediator);
        this.mediatorMap.map(WebForgotPasswordDialog).toMediator(WebForgotPasswordMediator);
        this.mediatorMap.map(WebAccountDetailDialog).toMediator(WebAccountDetailMediator);
        this.mediatorMap.map(WebRegisterDialog).toMediator(WebRegisterMediator);
        this.mediatorMap.map(WebLoginDialog).toMediator(WebLoginMediator);
        this.mediatorMap.map(WebLoginDialogForced).toMediator(WebLoginMediatorForced);
        this.mediatorMap.map(WebChangePasswordDialogForced).toMediator(WebChangePasswordMediatorForced);
    }

    protected function mapTasks():void {
        this.injector.map(ChangePasswordTask).toType(WebChangePasswordTask);
        this.injector.map(LoadAccountTask).toType(WebLoadAccountTask);
        this.injector.map(LoginTask).toType(WebLoginTask);
        this.injector.map(MakePaymentTask).toType(WebMakePaymentTask);
        this.injector.map(PurchaseGoldTask).toType(WebPurchaseGoldTask);
        this.injector.map(RegisterAccountTask).toType(WebRegisterAccountTask);
        this.injector.map(SendPasswordReminderTask).toType(WebSendPasswordReminderTask);
        this.injector.map(SendConfirmEmailAddressTask).toType(WebSendVerificationEmailTask);
    }


}
}
