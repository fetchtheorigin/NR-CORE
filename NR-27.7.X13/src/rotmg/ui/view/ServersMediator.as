package rotmg.ui.view {
import com.company.assembleegameclient.screens.ServersScreen;

import rotmg.account.securityQuestions.data.SecurityQuestionsModel;
import rotmg.account.securityQuestions.view.SecurityQuestionsInfoDialog;
import rotmg.core.signals.SetScreenSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.servers.api.ServerModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ServersMediator extends Mediator {

    [Inject]
    public var view:ServersScreen;
    [Inject]
    public var servers:ServerModel;
    [Inject]
    public var setScreen:SetScreenSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var securityQuestionsModel:SecurityQuestionsModel;


    override public function initialize():void {
        this.view.gotoTitle.add(this.onGotoTitle);
        this.view.initialize(this.servers.getServers());
        if (this.securityQuestionsModel.showSecurityQuestionsOnStartup) {
            this.openDialog.dispatch(new SecurityQuestionsInfoDialog());
        }
    }

    override public function destroy():void {
        this.view.gotoTitle.remove(this.onGotoTitle);
    }

    private function onGotoTitle():void {
        this.setScreen.dispatch(new TitleView());
    }


}
}
