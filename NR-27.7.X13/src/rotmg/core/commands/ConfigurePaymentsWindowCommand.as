package rotmg.core.commands {
import rotmg.account.core.Account;
import rotmg.account.core.commands.ExternalOpenMoneyWindowCommand;
import rotmg.account.core.commands.InternalOpenMoneyWindowCommand;
import rotmg.account.core.signals.OpenMoneyWindowSignal;
import rotmg.account.web.WebAccount;

import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;

public class ConfigurePaymentsWindowCommand {

    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var account:Account;
    [Inject]
    public var data:XML;


    public function execute():void {
        this.commandMap.map(OpenMoneyWindowSignal).toCommand(this.getPaymentsCommandClass());
    }

    private function getPaymentsCommandClass():Class {
        return (((this.useExternalPaymentsWindow()) ? ExternalOpenMoneyWindowCommand : InternalOpenMoneyWindowCommand));
    }

    private function useExternalPaymentsWindow():Boolean {
        return ((((((this.account is WebAccount)) && ((this.data["UseExternalPayments"] == null)))) || (Boolean(int(this.data["UseExternalPayments"])))));
    }


}
}
