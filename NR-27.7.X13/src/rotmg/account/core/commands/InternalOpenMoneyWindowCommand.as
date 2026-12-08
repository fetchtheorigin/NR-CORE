package rotmg.account.core.commands {
import rotmg.account.core.view.MoneyFrame;
import rotmg.dialogs.control.OpenDialogSignal;

public class InternalOpenMoneyWindowCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        this.openDialog.dispatch(new MoneyFrame());
    }


}
}
