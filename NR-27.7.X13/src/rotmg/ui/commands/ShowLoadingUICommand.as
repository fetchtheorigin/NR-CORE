package rotmg.ui.commands {
import com.company.assembleegameclient.screens.AccountLoadingScreen;

import rotmg.application.model.DomainModel;
import rotmg.core.signals.SetScreenSignal;
import rotmg.core.view.BadDomainView;

import robotlegs.bender.framework.api.ILogger;

public class ShowLoadingUICommand {

    [Inject]
    public var setScreen:SetScreenSignal;
    [Inject]
    public var domain:DomainModel;
    [Inject]
    public var logger:ILogger;


    public function execute():void {
        this.setScreen.dispatch(new AccountLoadingScreen());
    }


}
}
