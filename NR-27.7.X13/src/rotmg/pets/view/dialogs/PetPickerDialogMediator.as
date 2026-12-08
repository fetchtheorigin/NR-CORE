package rotmg.pets.view.dialogs {
import rotmg.dialogs.control.OpenDialogNoModalSignal;
import rotmg.pets.data.PetSlotsState;

import robotlegs.bender.bundles.mvcs.Mediator;

public class PetPickerDialogMediator extends Mediator {

    [Inject]
    public var view:PetPickerDialog;
    [Inject]
    public var openDialog:OpenDialogNoModalSignal;
    [Inject]
    public var petSlotsState:PetSlotsState;


    override public function initialize():void {
        this.view.closeButton.clicked.addOnce(this.onClosed);
    }

    private function onClosed():void {
        this.openDialog.dispatch(new this.petSlotsState.caller());
    }


}
}
