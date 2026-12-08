package rotmg.ui.view {
import com.company.assembleegameclient.objects.Player;

import rotmg.ui.model.HUDModel;
import rotmg.ui.signals.UpdateHUDSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class StatMetersMediator extends Mediator {

    [Inject]
    public var view:StatMetersView;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var updateHUD:UpdateHUDSignal;


    override public function initialize():void {
        this.updateHUD.add(this.onUpdateHUD);
    }

    override public function destroy():void {
        this.updateHUD.add(this.onUpdateHUD);
    }

    private function onUpdateHUD(_arg1:Player):void {
        this.view.update(_arg1);
    }


}
}
