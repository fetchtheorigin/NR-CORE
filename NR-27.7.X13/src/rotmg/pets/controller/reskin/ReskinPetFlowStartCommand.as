package rotmg.pets.controller.reskin {
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.pets.view.PetFormView;

import robotlegs.bender.bundles.mvcs.Command;

public class ReskinPetFlowStartCommand extends Command {

    [Inject]
    public var openDialog:OpenDialogSignal;


    override public function execute():void {
        this.openDialog.dispatch(new PetFormView());
    }


}
}
