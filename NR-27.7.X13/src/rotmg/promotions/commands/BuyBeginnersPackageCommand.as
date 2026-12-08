package rotmg.promotions.commands {
import rotmg.account.core.Account;
import rotmg.account.core.PaymentData;
import rotmg.account.core.signals.OpenAccountPaymentSignal;
import rotmg.account.core.signals.OpenMoneyWindowSignal;
import rotmg.account.core.view.RegisterPromptDialog;
import rotmg.account.web.WebAccount;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.promotions.model.BeginnersPackageModel;
import rotmg.promotions.signals.MakeBeginnersPackagePaymentSignal;
import rotmg.text.model.TextKey;

public class BuyBeginnersPackageCommand {

    private static const REGISTER_DIALOG_TEXT:String = TextKey.BUY_BEGINNERS_PACKAGE_COMMAND_REGISTER_DIALOG;//"BuyBeginnersPackageCommand.registerDialog"

    [Inject]
    public var account:Account;
    [Inject]
    public var model:BeginnersPackageModel;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var openAccountPayment:OpenAccountPaymentSignal;
    [Inject]
    public var makePayment:MakeBeginnersPackagePaymentSignal;
    [Inject]
    public var openMoneyWindow:OpenMoneyWindowSignal;


    public function execute():void {
        if (this.account.isRegistered()) {
            this.openAccountSpecificPaymentScreen();
        }
        else {
            this.promptUserToRegisterAndAbort();
        }
    }

    private function openAccountSpecificPaymentScreen():void {
        if (this.account is WebAccount) {
            this.openMoneyWindow.dispatch();
        }
        else {
            this.makePaymentImmediately();
        }
    }

    private function makePaymentImmediately():void {
        var _local1:PaymentData = new PaymentData();
        _local1.offer = this.model.getOffer();
        this.makePayment.dispatch(_local1);
    }

    private function promptUserToRegisterAndAbort():void {
        this.openDialog.dispatch(new RegisterPromptDialog(REGISTER_DIALOG_TEXT));
    }


}
}
