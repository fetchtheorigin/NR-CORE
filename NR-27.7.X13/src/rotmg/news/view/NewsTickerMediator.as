package rotmg.news.view {
import rotmg.dialogs.control.OpenDialogSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class NewsTickerMediator extends Mediator {

    [Inject]
    public var view:NewsTicker;
    [Inject]
    public var openDialog:OpenDialogSignal;


    override public function initialize():void {
    }

    override public function destroy():void {
    }


}
}
