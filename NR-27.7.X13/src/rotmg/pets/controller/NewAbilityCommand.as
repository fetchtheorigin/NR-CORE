package rotmg.pets.controller {
import com.company.assembleegameclient.editor.Command;

import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.pets.data.PetAbilityDisplayIDGetter;
import rotmg.pets.view.dialogs.NewAbility;

public class NewAbilityCommand extends Command {

    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var displayIDGetter:PetAbilityDisplayIDGetter;
    [Inject]
    public var abilityID:int;


    override public function execute():void {
        var _local1:NewAbility = new NewAbility(this.displayIDGetter.getID(this.abilityID));
        this.openDialog.dispatch(_local1);
    }


}
}
