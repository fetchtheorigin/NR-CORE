package rotmg.pets.controller.reskin {
import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.ReskinPet;
import rotmg.pets.data.PetFormModel;
import rotmg.pets.data.ReskinPetVO;

import robotlegs.bender.bundles.mvcs.Command;

public class ReskinPetRequestCommand extends Command {

    [Inject]
    public var vo:ReskinPetVO;
    [Inject]
    public var socketServer:SocketServer;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var reskinModel:PetFormModel;


    override public function execute():void {
        var _local1:ReskinPet;
        _local1 = (this.messages.require(GameServerConnection.PET_CHANGE_FORM_MSG) as ReskinPet);
        _local1.petInstanceId = this.reskinModel.getSelectedPet().getID();
        _local1.pickedNewPetType = this.reskinModel.getpetTypeFromSkinID(this.reskinModel.getSelectedSkin());
        _local1.item = this.reskinModel.slotObjectData;
        this.socketServer.queueMessage(_local1);
    }


}
}
