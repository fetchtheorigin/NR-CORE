package rotmg.game.view {
import rotmg.account.core.Account;
import rotmg.account.core.signals.OpenMoneyWindowSignal;
import rotmg.account.core.view.RegisterPromptDialog;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.text.model.TextKey;

import robotlegs.bender.bundles.mvcs.Mediator;

public class MoneyChangerPanelMediator extends Mediator {

    [Inject]
    public var account:Account;
    [Inject]
    public var view:MoneyChangerPanel;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var openMoneyWindow:OpenMoneyWindowSignal;


    override public function initialize():void {
        this.view.triggered.add(this.onTriggered);
    }

    override public function destroy():void {
        this.view.triggered.remove(this.onTriggered);
    }

    private function onTriggered():void {
        if (this.account.isRegistered()) {
            this.openMoneyWindow.dispatch();
        }
        else {
            this.openDialog.dispatch(new RegisterPromptDialog(TextKey.MONEY_GOLD_NEED_REGISTRATION));
        }
    }


}
}
