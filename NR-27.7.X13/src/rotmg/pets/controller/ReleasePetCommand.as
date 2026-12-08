package rotmg.pets.controller {
import com.company.assembleegameclient.editor.Command;

import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.ActivePetUpdateRequest;
import rotmg.pets.util.PetsConstants;

public class ReleasePetCommand extends Command {

    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var server:SocketServer;
    [Inject]
    public var instanceID:int;


    override public function execute():void {
        var _local1:ActivePetUpdateRequest = (this.messages.require(GameServerConnection.ACTIVE_PET_UPDATE_REQUEST) as ActivePetUpdateRequest);
        _local1.instanceid = this.instanceID;
        _local1.commandtype = PetsConstants.RELEASE;
        this.server.queueMessage(_local1);
    }


}
}
