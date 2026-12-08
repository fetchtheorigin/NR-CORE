package rotmg.death.control {
import rotmg.death.view.ZombifyDialog;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.dialogs.control.ShowDialogBackgroundSignal;

import robotlegs.bender.framework.api.ILogger;

public class ZombifyCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var showDialogBackground:ShowDialogBackgroundSignal;
    [Inject]
    public var logger:ILogger;


    public function execute():void {
        this.logger.info("Zombify Player");
        this.openDialog.dispatch(new ZombifyDialog());
        this.showDialogBackground.dispatch(0x3300);
    }


}
}
