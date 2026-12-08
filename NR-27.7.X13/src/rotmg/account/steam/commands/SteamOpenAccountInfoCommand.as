package rotmg.account.steam.commands {
import rotmg.account.steam.view.SteamAccountDetailDialog;
import rotmg.dialogs.control.OpenDialogSignal;

public class SteamOpenAccountInfoCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;


    public function execute():void {
        this.openDialog.dispatch(new SteamAccountDetailDialog());
    }


}
}
