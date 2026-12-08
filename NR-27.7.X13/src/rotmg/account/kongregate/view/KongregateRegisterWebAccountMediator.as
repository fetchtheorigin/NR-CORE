package rotmg.account.kongregate.view {
import rotmg.account.core.signals.RegisterAccountSignal;
import rotmg.account.core.view.RegisterWebAccountDialog;
import rotmg.account.web.model.AccountData;

import robotlegs.bender.bundles.mvcs.Mediator;

public class KongregateRegisterWebAccountMediator extends Mediator {

    [Inject]
    public var view:RegisterWebAccountDialog;
    [Inject]
    public var register:RegisterAccountSignal;


    override public function initialize():void {
        this.view.register.add(this.onRegister);
    }

    override public function destroy():void {
        this.view.register.remove(this.onRegister);
    }

    private function onRegister(_arg1:AccountData):void {
        this.register.dispatch(_arg1);
    }


}
}
