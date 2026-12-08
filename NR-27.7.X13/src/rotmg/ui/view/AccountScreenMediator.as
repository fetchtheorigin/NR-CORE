package rotmg.ui.view {
import com.company.assembleegameclient.screens.AccountScreen;
import com.company.assembleegameclient.ui.tooltip.ToolTip;

import rotmg.account.core.Account;
import rotmg.account.core.view.AccountInfoView;
import rotmg.account.kongregate.KongregateAccount;
import rotmg.account.kongregate.view.KongregateAccountInfoView;
import rotmg.account.steam.SteamAccount;
import rotmg.account.steam.view.SteamAccountInfoView;
import rotmg.account.web.WebAccount;
import rotmg.account.web.view.WebAccountInfoView;
import rotmg.core.model.PlayerModel;
import rotmg.core.signals.HideTooltipsSignal;
import rotmg.core.signals.ShowTooltipSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class AccountScreenMediator extends Mediator {

    [Inject]
    public var view:AccountScreen;
    [Inject]
    public var account:Account;
    [Inject]
    public var playerModel:PlayerModel;
    [Inject]
    public var showTooltip:ShowTooltipSignal;
    [Inject]
    public var hideTooltips:HideTooltipsSignal;


    override public function initialize():void {
        this.view.tooltip.add(this.onTooltip);
        this.view.setRank(this.playerModel.getNumStars(), this.playerModel.getRank(), this.playerModel.isAdmin());
        this.view.setGuild(this.playerModel.getGuildName(), this.playerModel.getGuildRank());
        this.view.setAccountInfo(this.getInfoView());
    }

    private function getInfoView():AccountInfoView {
        var _local1:AccountInfoView;
        switch (this.account.gameNetwork()) {
            case WebAccount.NETWORK_NAME:
                _local1 = new WebAccountInfoView();
                break;
            case KongregateAccount.NETWORK_NAME:
                _local1 = new KongregateAccountInfoView();
                break;
            case SteamAccount.NETWORK_NAME:
                _local1 = new SteamAccountInfoView();
                break;
        }
        return (_local1);
    }

    override public function destroy():void {
        this.view.tooltip.remove(this.onTooltip);
        this.hideTooltips.dispatch();
    }

    private function onTooltip(_arg1:ToolTip):void {
        this.showTooltip.dispatch(_arg1);
    }


}
}
