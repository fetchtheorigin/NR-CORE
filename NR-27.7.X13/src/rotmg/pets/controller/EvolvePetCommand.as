package rotmg.pets.controller {
import com.company.assembleegameclient.editor.Command;

import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.messaging.impl.EvolvePetInfo;
import rotmg.pets.view.dialogs.evolving.EvolveDialog;

import org.swiftsuspenders.Injector;

public class EvolvePetCommand extends Command {

    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var evolvePetInfo:EvolvePetInfo;
    [Inject]
    public var injector:Injector;


    override public function execute():void {
        var _local1:EvolveDialog = this.injector.getInstance(EvolveDialog);
        this.openDialog.dispatch(_local1);
        _local1.evolveAnimation.setEvolvedPets(this.evolvePetInfo);
    }


}
}
