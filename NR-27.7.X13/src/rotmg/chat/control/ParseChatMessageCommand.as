package rotmg.chat.control {
import com.company.assembleegameclient.parameters.Parameters;

import rotmg.account.core.Account;
import rotmg.appengine.api.AppEngineClient;
import rotmg.build.api.BuildData;
import rotmg.chat.model.ChatMessage;
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.game.signals.AddTextLineSignal;
import rotmg.text.model.TextKey;
import rotmg.ui.model.HUDModel;

public class ParseChatMessageCommand {

    [Inject]
    public var data:String;
    [Inject]
    public var hudModel:HUDModel;
    [Inject]
    public var addTextLine:AddTextLineSignal;
    [Inject]
    public var client:AppEngineClient;
    [Inject]
    public var account:Account;
    [Inject]
    public var buildData:BuildData;
    [Inject]
    public var dailyLoginModel:DailyLoginModel;


    public function execute():void {
        switch (this.data) {
            case "/help":
                this.addTextLine.dispatch(ChatMessage.make(Parameters.HELP_CHAT_NAME, TextKey.HELP_COMMAND));
                return;
            default:
                this.hudModel.gameSprite.gsc_.playerText(this.data);
        }
    }


}
}
