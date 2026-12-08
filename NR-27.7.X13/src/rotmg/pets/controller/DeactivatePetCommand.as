package rotmg.pets.controller {
import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.ActivePetUpdateRequest;
import rotmg.pets.data.PetsModel;
import rotmg.pets.util.PetsConstants;

import robotlegs.bender.bundles.mvcs.Command;

public class DeactivatePetCommand extends Command {

    [Inject]
    public var instanceID:uint;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var server:SocketServer;
    [Inject]
    public var model:PetsModel;


    override public function execute():void {
        var _local1:ActivePetUpdateRequest = (this.messages.require(GameServerConnection.ACTIVE_PET_UPDATE_REQUEST) as ActivePetUpdateRequest);
        _local1.instanceid = this.instanceID;
        _local1.commandtype = PetsConstants.FOLLOWING;
        this.server.queueMessage(_local1);
    }


}
}
