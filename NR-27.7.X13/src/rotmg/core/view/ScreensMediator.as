package rotmg.core.view {
import flash.display.Sprite;

import rotmg.core.model.ScreenModel;
import rotmg.core.signals.GotoPreviousScreenSignal;
import rotmg.core.signals.SetScreenSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ScreensMediator extends Mediator {

    [Inject]
    public var view:ScreensView;
    [Inject]
    public var setScreen:SetScreenSignal;
    [Inject]
    public var model:ScreenModel;
    [Inject]
    public var gotoPrevious:GotoPreviousScreenSignal;


    override public function initialize():void {
        this.setScreen.add(this.onSetScreen);
        this.gotoPrevious.add(this.onGotoPrevious);
    }

    override public function destroy():void {
        this.setScreen.remove(this.onSetScreen);
        this.gotoPrevious.add(this.onGotoPrevious);
    }

    private function onSetScreen(_arg1:Sprite):void {
        this.model.setCurrentScreenType((Object(_arg1).constructor as Class));
        this.view.setScreen(_arg1);
    }

    private function onGotoPrevious():void {
        this.view.setScreen(this.view.getPrevious());
    }


}
}
