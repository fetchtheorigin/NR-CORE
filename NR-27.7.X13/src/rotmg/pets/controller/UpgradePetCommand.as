package rotmg.pets.controller {
import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.account.core.Account;
import rotmg.account.core.view.RegisterPromptDialog;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.PetUpgradeRequest;
import rotmg.pets.data.FeedPetRequestVO;
import rotmg.pets.data.FusePetRequestVO;
import rotmg.pets.data.IUpgradePetRequestVO;
import rotmg.pets.data.UpgradePetYardRequestVO;

import robotlegs.bender.bundles.mvcs.Command;

public class UpgradePetCommand extends Command {

    private static const PET_YARD_REGISTER_STRING:String = "In order to upgrade your yard you must be a registered user.";

    [Inject]
    public var vo:IUpgradePetRequestVO;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var server:SocketServer;
    [Inject]
    public var account:Account;
    [Inject]
    public var openDialog:OpenDialogSignal;


    override public function execute():void {
        var _local1:PetUpgradeRequest;
        if ((this.vo is UpgradePetYardRequestVO)) {
            if (!this.account.isRegistered()) {
                this.showPromptToRegister(PET_YARD_REGISTER_STRING);
            }
            _local1 = (this.messages.require(GameServerConnection.PETUPGRADEREQUEST) as PetUpgradeRequest);
            _local1.petTransType = 1;
            _local1.objectId = UpgradePetYardRequestVO(this.vo).objectID;
            _local1.paymentTransType = UpgradePetYardRequestVO(this.vo).paymentTransType;
        }
        if ((this.vo is FeedPetRequestVO)) {
            _local1 = (this.messages.require(GameServerConnection.PETUPGRADEREQUEST) as PetUpgradeRequest);
            _local1.petTransType = 2;
            _local1.PIDOne = FeedPetRequestVO(this.vo).petInstanceId;
            _local1.slotObject = FeedPetRequestVO(this.vo).slotObject;
            _local1.paymentTransType = FeedPetRequestVO(this.vo).paymentTransType;
        }
        if ((this.vo is FusePetRequestVO)) {
            _local1 = (this.messages.require(GameServerConnection.PETUPGRADEREQUEST) as PetUpgradeRequest);
            _local1.petTransType = 3;
            _local1.PIDOne = FusePetRequestVO(this.vo).petInstanceIdOne;
            _local1.PIDTwo = FusePetRequestVO(this.vo).petInstanceIdTwo;
            _local1.paymentTransType = FusePetRequestVO(this.vo).paymentTransType;
        }
        if (_local1) {
            this.server.queueMessage(_local1);
        }
    }

    private function showPromptToRegister(_arg1:String):void {
        this.openDialog.dispatch(new RegisterPromptDialog(_arg1));
    }


}
}
