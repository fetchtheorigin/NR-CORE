package rotmg.arena.view {
import flash.display.Sprite;

import rotmg.core.signals.HideTooltipsSignal;
import rotmg.core.signals.ShowTooltipSignal;
import rotmg.game.model.GameModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ArenaLeaderboardListItemMediator extends Mediator {

    [Inject]
    public var view:ArenaLeaderboardListItem;
    [Inject]
    public var showTooltip:ShowTooltipSignal;
    [Inject]
    public var hideTooltips:HideTooltipsSignal;
    [Inject]
    public var gameModel:GameModel;


    override public function initialize():void {
        this.view.showTooltip.add(this.onShow);
        this.view.hideTooltip.add(this.onHide);
        this.view.setColor();
    }

    override public function destroy():void {
        this.view.showTooltip.remove(this.onShow);
        this.view.hideTooltip.remove(this.onHide);
    }

    private function onShow(_arg1:Sprite):void {
        this.showTooltip.dispatch(_arg1);
    }

    private function onHide():void {
        this.hideTooltips.dispatch();
    }


}
}
