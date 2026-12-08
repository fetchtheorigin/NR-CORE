package rotmg.account.web.view {
import rotmg.lib.tasks.Task;
import rotmg.account.core.signals.RegisterSignal;
import rotmg.account.web.model.AccountData;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.game.signals.SetWorldInteractionSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class WebRegisterMediator extends Mediator {

    [Inject]
    public var view:WebRegisterDialog;
    [Inject]
    public var closeDialog:CloseDialogsSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var register:RegisterSignal;
    [Inject]
    public var registrationError:TaskErrorSignal;
    [Inject]
    public var setWorldInteraction:SetWorldInteractionSignal;


    override public function initialize():void {
        this.view.register.add(this.onRegister);
        this.view.signIn.add(this.onSignIn);
        this.view.cancel.add(this.onCancel);
        this.registrationError.add(this.onRegistrationError);
        this.setWorldInteraction.dispatch(false);
    }

    override public function destroy():void {
        this.view.register.remove(this.onRegister);
        this.view.signIn.remove(this.onSignIn);
        this.view.cancel.remove(this.onCancel);
        this.registrationError.remove(this.onRegistrationError);
        this.setWorldInteraction.dispatch(true);
    }

    private function onRegister(_arg1:AccountData):void {
        this.view.disable();
        this.register.dispatch(_arg1);
    }

    private function onCancel():void {
        this.closeDialog.dispatch();
    }

    private function onSignIn():void {
        this.openDialog.dispatch(new WebLoginDialog());
    }

    private function onRegistrationError(_arg1:Task):void {
        this.view.displayServerError(_arg1.error);
        this.view.enable();
    }


}
}
