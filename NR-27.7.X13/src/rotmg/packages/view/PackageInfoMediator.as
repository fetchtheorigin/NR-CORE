package rotmg.packages.view {
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.FlushPopupStartupQueueSignal;
import rotmg.dialogs.control.OpenDialogSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class PackageInfoMediator extends Mediator {

    [Inject]
    public var view:PackageInfoDialog;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var flushStartupQueue:FlushPopupStartupQueueSignal;


    override public function initialize():void {
        this.view.closed.add(this.onClosed);
    }

    override public function destroy():void {
        this.view.closed.remove(this.onClosed);
    }

    private function onClosed():void {
        this.closeDialogs.dispatch();
        this.flushStartupQueue.dispatch();
    }


}
}
