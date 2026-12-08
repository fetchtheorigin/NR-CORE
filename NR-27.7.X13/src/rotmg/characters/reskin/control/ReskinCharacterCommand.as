package rotmg.characters.reskin.control {
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.parameters.Parameters;

import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.classes.model.CharacterSkin;
import rotmg.core.StaticInjectorContext;
import rotmg.game.model.GameModel;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.Reskin;

public class ReskinCharacterCommand {

    [Inject]
    public var skin:CharacterSkin;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var server:SocketServer;


    public function execute():void {
        var _local1:Reskin = (this.messages.require(GameServerConnection.RESKIN) as Reskin);
        _local1.skinID = this.skin.id;
        var _local2:Player = StaticInjectorContext.getInjector().getInstance(GameModel).player;
        if (_local2 != null) {
            _local2.clearTextureCache();
            if (Parameters.skinTypes16.indexOf(_local1.skinID) != -1) {
                _local2.size_ = 70;
            }
            else {
                _local2.size_ = 100;
            }
        }
        this.server.queueMessage(_local1);
    }


}
}
