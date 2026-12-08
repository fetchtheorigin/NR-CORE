package rotmg.account.web.commands {
import rotmg.account.core.Account;
import rotmg.account.web.view.WebAccountDetailDialog;
import rotmg.account.web.view.WebRegisterDialog;
import rotmg.dialogs.control.OpenDialogSignal;

public class WebOpenAccountInfoCommand {

    [Inject]
    public var account:Account;
    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        if (this.account.isRegistered()) {
            this.openDialog.dispatch(new WebAccountDetailDialog());
        }
        else {
            this.openDialog.dispatch(new WebRegisterDialog());
        }
    }


}
}
