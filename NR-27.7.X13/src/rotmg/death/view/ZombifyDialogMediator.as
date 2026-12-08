package rotmg.death.view {
import flash.display.BitmapData;

import rotmg.death.control.HandleNormalDeathSignal;
import rotmg.death.model.DeathModel;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.messaging.impl.incoming.Death;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ZombifyDialogMediator extends Mediator {

    [Inject]
    public var view:ZombifyDialog;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var handleDeath:HandleNormalDeathSignal;
    [Inject]
    public var death:DeathModel;


    override public function initialize():void {
        this.view.closed.addOnce(this.onClosed);
    }

    private function onClosed():void {
        var _local1:Death;
        _local1 = this.death.getLastDeath();
        var _local2:BitmapData = new BitmapDataSpy(this.view.stage.width, this.view.stage.height);
        _local2.draw(this.view.stage);
        _local1.background = _local2;
        this.closeDialogs.dispatch();
        this.handleDeath.dispatch(_local1);
    }


}
}
