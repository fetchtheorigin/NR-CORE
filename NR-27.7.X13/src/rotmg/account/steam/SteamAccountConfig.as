package rotmg.account.steam {
import rotmg.account.core.Account;
import rotmg.account.core.model.MoneyConfig;
import rotmg.account.core.services.LoadAccountTask;
import rotmg.account.core.services.MakePaymentTask;
import rotmg.account.core.services.PurchaseGoldTask;
import rotmg.account.core.services.RegisterAccountTask;
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.account.core.signals.OpenAccountInfoSignal;
import rotmg.account.core.signals.RegisterAccountSignal;
import rotmg.account.core.view.RegisterWebAccountDialog;
import rotmg.account.steam.commands.SteamOpenAccountInfoCommand;
import rotmg.account.steam.commands.SteamRegisterAccountCommand;
import rotmg.account.steam.model.SteamMoneyConfig;
import rotmg.account.steam.services.LiveSteamApi;
import rotmg.account.steam.services.SteamLoadAccountTask;
import rotmg.account.steam.services.SteamLoadApiTask;
import rotmg.account.steam.services.SteamMakePaymentTask;
import rotmg.account.steam.services.SteamPurchaseGoldTask;
import rotmg.account.steam.services.SteamRegisterAccountTask;
import rotmg.account.steam.view.SteamAccountDetailDialog;
import rotmg.account.steam.view.SteamAccountDetailMediator;
import rotmg.account.steam.view.SteamRegisterWebAccountMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class SteamAccountConfig implements IConfig {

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
        this.mapServices();
    }

    protected function mapModel():void {
        this.injector.map(Account).toSingleton(SteamAccount);
        this.injector.map(MoneyConfig).toSingleton(SteamMoneyConfig);
        this.injector.map(CharListDataSignal).asSingleton();
    }

    protected function mapCommands():void {
        this.commandMap.map(OpenAccountInfoSignal).toCommand(SteamOpenAccountInfoCommand);
        this.commandMap.map(RegisterAccountSignal).toCommand(SteamRegisterAccountCommand);
    }

    protected function mapMediators():void {
        this.mediatorMap.map(SteamAccountDetailDialog).toMediator(SteamAccountDetailMediator);
        this.mediatorMap.map(RegisterWebAccountDialog).toMediator(SteamRegisterWebAccountMediator);
    }

    protected function mapServices():void {
        this.injector.map(SteamApi).toSingleton(LiveSteamApi);
        this.injector.map(LoadAccountTask).toType(SteamLoadAccountTask);
        this.injector.map(SteamLoadApiTask);
        this.injector.map(MakePaymentTask).toType(SteamMakePaymentTask);
        this.injector.map(PurchaseGoldTask).toType(SteamPurchaseGoldTask);
        this.injector.map(RegisterAccountTask).toType(SteamRegisterAccountTask);
    }


}
}
