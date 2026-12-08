package rotmg.ui.commands {
import rotmg.account.core.signals.UpdateAccountInfoSignal;
import rotmg.core.signals.SetScreenSignal;
import rotmg.ui.view.TitleView;

public class ShowTitleUICommand {

    [Inject]
    public var setScreen:SetScreenSignal;
    [Inject]
    public var updateAccount:UpdateAccountInfoSignal;


    public function execute():void {
        this.setScreen.dispatch(new TitleView());
        this.updateAccount.dispatch();
    }


}
}
