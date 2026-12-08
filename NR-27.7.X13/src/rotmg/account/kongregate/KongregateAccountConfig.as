package rotmg.account.kongregate {
import rotmg.account.core.Account;
import rotmg.account.core.model.MoneyConfig;
import rotmg.account.core.services.LoadAccountTask;
import rotmg.account.core.services.LoginTask;
import rotmg.account.core.services.MakePaymentTask;
import rotmg.account.core.services.PurchaseGoldTask;
import rotmg.account.core.services.RegisterAccountTask;
import rotmg.account.core.services.RelayLoginTask;
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.account.core.signals.OpenAccountInfoSignal;
import rotmg.account.core.signals.RegisterAccountSignal;
import rotmg.account.core.view.RegisterWebAccountDialog;
import rotmg.account.kongregate.commands.KongregateHandleAlreadyRegisteredCommand;
import rotmg.account.kongregate.commands.KongregateOpenAccountInfoCommand;
import rotmg.account.kongregate.commands.KongregateRegisterAccountCommand;
import rotmg.account.kongregate.commands.KongregateRelayApiLoginCommand;
import rotmg.account.kongregate.model.KongregateMoneyConfig;
import rotmg.account.kongregate.services.KongregateLoadAccountTask;
import rotmg.account.kongregate.services.KongregateLoadApiTask;
import rotmg.account.kongregate.services.KongregateLoginTask;
import rotmg.account.kongregate.services.KongregateMakePaymentTask;
import rotmg.account.kongregate.services.KongregatePurchaseGoldTask;
import rotmg.account.kongregate.services.KongregateRegisterAccountTask;
import rotmg.account.kongregate.services.KongregateRelayAPILoginTask;
import rotmg.account.kongregate.services.KongregateSharedObject;
import rotmg.account.kongregate.signals.KongregateAlreadyRegisteredSignal;
import rotmg.account.kongregate.signals.RelayApiLoginSignal;
import rotmg.account.kongregate.view.KongregateAccountDetailDialog;
import rotmg.account.kongregate.view.KongregateAccountDetailMediator;
import rotmg.account.kongregate.view.KongregateAccountInfoMediator;
import rotmg.account.kongregate.view.KongregateAccountInfoView;
import rotmg.account.kongregate.view.KongregateApi;
import rotmg.account.kongregate.view.KongregateRegisterWebAccountMediator;
import rotmg.account.kongregate.view.LiveKongregateApi;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class KongregateAccountConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.mapModel();
        this.mapCommands();
        this.mapServices();
        this.mapMediators();
    }

    protected function mapModel():void {
        this.injector.map(Account).toSingleton(KongregateAccount);
        this.injector.map(KongregateSharedObject).asSingleton();
        this.injector.map(MoneyConfig).toSingleton(KongregateMoneyConfig);
        this.injector.map(CharListDataSignal).asSingleton();
    }

    protected function mapCommands():void {
        this.commandMap.map(OpenAccountInfoSignal).toCommand(KongregateOpenAccountInfoCommand);
        this.commandMap.map(RegisterAccountSignal).toCommand(KongregateRegisterAccountCommand);
        this.commandMap.map(RelayApiLoginSignal).toCommand(KongregateRelayApiLoginCommand);
        this.commandMap.map(KongregateAlreadyRegisteredSignal).toCommand(KongregateHandleAlreadyRegisteredCommand);
    }

    protected function mapMediators():void {
        this.mediatorMap.map(KongregateAccountInfoView).toMediator(KongregateAccountInfoMediator);
        this.mediatorMap.map(KongregateAccountDetailDialog).toMediator(KongregateAccountDetailMediator);
        this.mediatorMap.map(RegisterWebAccountDialog).toMediator(KongregateRegisterWebAccountMediator);
    }

    protected function mapServices():void {
        this.injector.map(KongregateApi).toSingleton(LiveKongregateApi);
        this.injector.map(LoadAccountTask).toType(KongregateLoadAccountTask);
        this.injector.map(KongregateLoadApiTask);
        this.injector.map(LoginTask).toType(KongregateLoginTask);
        this.injector.map(RelayLoginTask).toType(KongregateRelayAPILoginTask);
        this.injector.map(MakePaymentTask).toType(KongregateMakePaymentTask);
        this.injector.map(PurchaseGoldTask).toType(KongregatePurchaseGoldTask);
        this.injector.map(RegisterAccountTask).toType(KongregateRegisterAccountTask);
    }


}
}
