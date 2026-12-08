package rotmg.dailyLogin.controller {
import com.company.assembleegameclient.map.Map;

import flash.events.MouseEvent;

import rotmg.lib.net.api.MessageProvider;
import rotmg.lib.net.impl.SocketServer;
import rotmg.core.model.MapModel;
import rotmg.dailyLogin.message.ClaimDailyRewardMessage;
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.dailyLogin.view.CalendarDayBox;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.ui.model.HUDModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class CalendarDayBoxMediator extends Mediator {

    [Inject]
    public var view:CalendarDayBox;
    [Inject]
    public var socketServer:SocketServer;
    [Inject]
    public var messages:MessageProvider;
    [Inject]
    public var mapModel:MapModel;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var model:DailyLoginModel;


    override public function initialize():void {
        this.view.addEventListener(MouseEvent.CLICK, this.onClickHandler);
    }

    override public function destroy():void {
        this.view.removeEventListener(MouseEvent.CLICK, this.onClickHandler);
        super.destroy();
    }

    private function onClickHandler(_arg1:MouseEvent):void {
        var _local2:ClaimDailyRewardMessage;
        this.view.removeEventListener(MouseEvent.CLICK, this.onClickHandler);
        if ((((((this.hudModel.gameSprite.map.name_ == Map.DAILY_QUEST_ROOM)) && (!((this.view.day.claimKey == ""))))) && (!(this.view.day.isClaimed)))) {
            _local2 = (this.messages.require(GameServerConnection.CLAIM_LOGIN_REWARD_MSG) as ClaimDailyRewardMessage);
            _local2.claimKey = this.view.day.claimKey;
            _local2.type = this.view.getDay().calendarType;
            this.socketServer.queueMessage(_local2);
            this.view.markAsClaimed();
            this.model.markAsClaimed(this.view.getDay().dayNumber, this.view.getDay().calendarType);
        }
    }


}
}
