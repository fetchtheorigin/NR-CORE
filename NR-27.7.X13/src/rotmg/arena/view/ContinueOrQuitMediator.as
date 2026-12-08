package rotmg.arena.view {
import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.account.core.signals.OpenMoneyWindowSignal;
import rotmg.arena.model.CurrentArenaRunModel;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.external.command.RequestPlayerCreditsCompleteSignal;
import rotmg.game.model.GameModel;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.outgoing.EnterArena;
import rotmg.ui.model.HUDModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ContinueOrQuitMediator extends Mediator {

    [Inject]
    public var view:ContinueOrQuitDialog;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var socketServer:SocketServer;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var currentRunModel:CurrentArenaRunModel;
    [Inject]
    public var gameModel:GameModel;
    [Inject]
    public var requestPlayerCreditsComplete:RequestPlayerCreditsCompleteSignal;
    [Inject]
    public var openMoneyWindow:OpenMoneyWindowSignal;


    override public function initialize():void {
        this.requestPlayerCreditsComplete.add(this.onRequestPlayerCreditsComplete);
        this.view.quit.add(this.onQuit);
        this.view.buyContinue.add(this.onContinue);
        this.view.init(this.currentRunModel.entry.currentWave, this.gameModel.player.credits_);
    }

    private function onRequestPlayerCreditsComplete():void {
        this.view.setProcessing(false);
    }

    override public function destroy():void {
        this.requestPlayerCreditsComplete.remove(this.onRequestPlayerCreditsComplete);
        this.view.quit.remove(this.onQuit);
        this.view.buyContinue.remove(this.onContinue);
        this.view.destroy();
    }

    private function onContinue(_arg1:int, _arg2:int):void {
        var _local3:EnterArena;
        if (this.gameModel.player.credits_ >= _arg2) {
            this.closeDialogs.dispatch();
            _local3 = (this.messages.require(GameServerConnection.ENTER_ARENA) as EnterArena);
            _local3.currency = _arg1;
            this.socketServer.queueMessage(_local3);
        }
        else {
            this.view.setProcessing(true);
            this.openMoneyWindow.dispatch();
        }
    }

    private function onQuit():void {
        this.closeDialogs.dispatch();
        this.hudModel.gameSprite.gsc_.escape();
    }


}
}
