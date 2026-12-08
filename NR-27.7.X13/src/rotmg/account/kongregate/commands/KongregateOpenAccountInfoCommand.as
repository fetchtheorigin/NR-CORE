package rotmg.account.kongregate.commands {
import rotmg.account.core.Account;
import rotmg.account.kongregate.view.KongregateAccountDetailDialog;
import rotmg.account.kongregate.view.KongregateApi;
import rotmg.dialogs.control.OpenDialogSignal;

public class KongregateOpenAccountInfoCommand {

    [Inject]
    public var account:Account;
    [Inject]
    public var api:KongregateApi;
    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        if (this.account.isRegistered()) {
            this.openDialog.dispatch(new KongregateAccountDetailDialog());
        }
        else {
            this.api.showRegistrationDialog();
        }
    }


}
}
