package rotmg.pets.controller {
import com.company.assembleegameclient.objects.ObjectLibrary;

import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.pets.data.PetYardEnum;
import rotmg.pets.data.PetsModel;
import rotmg.pets.view.dialogs.LeavePetYard;
import rotmg.ui.model.HUDModel;

import robotlegs.bender.bundles.mvcs.Command;

public class UpdatePetYardCommand extends Command {

    [Inject]
    public var type:int;
    [Inject]
    public var petModel:PetsModel;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var openDialog:OpenDialogSignal;


    override public function execute():void {
        this.petModel.setPetYardType(this.getYardTypeFromEnum());
        this.openDialog.dispatch(new LeavePetYard(this.hudModel.gameSprite));
    }

    private function getYardTypeFromEnum():int {
        var _local1:String = PetYardEnum.selectByOrdinal(this.type).value;
        return (ObjectLibrary.getXMLfromId(_local1).@type);
    }


}
}
