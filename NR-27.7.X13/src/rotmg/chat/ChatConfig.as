package rotmg.chat {
import rotmg.lib.net.api.MessageMap;
import rotmg.chat.control.AddChatSignal;
import rotmg.chat.control.ClearTellModelCommand;
import rotmg.chat.control.ParseAddTextLineCommand;
import rotmg.chat.control.ParseChatMessageCommand;
import rotmg.chat.control.ParseChatMessageSignal;
import rotmg.chat.control.ScrollListSignal;
import rotmg.chat.control.ShowChatInputSignal;
import rotmg.chat.control.TextHandler;
import rotmg.chat.model.ChatModel;
import rotmg.chat.model.TellModel;
import rotmg.chat.view.Chat;
import rotmg.chat.view.ChatInput;
import rotmg.chat.view.ChatInputMediator;
import rotmg.chat.view.ChatInputNotAllowed;
import rotmg.chat.view.ChatInputNotAllowedMediator;
import rotmg.chat.view.ChatList;
import rotmg.chat.view.ChatListItemFactory;
import rotmg.chat.view.ChatListMediator;
import rotmg.chat.view.ChatMediator;
import rotmg.game.signals.AddTextLineSignal;
import rotmg.game.signals.ExitGameSignal;
import rotmg.game.signals.GameClosedSignal;
import rotmg.messaging.impl.GameServerConnection;
import rotmg.messaging.impl.incoming.Text;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.impl.SignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class ChatConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var messageMap:MessageMap;
    [Inject]
    public var commandMap:SignalCommandMap;
    [Inject]
    public var mediatorMap:IMediatorMap;


    public function configure():void {
        this.injector.map(ChatModel).asSingleton();
        this.injector.map(ChatConfig).asSingleton();
        this.injector.map(ChatListItemFactory).asSingleton();
        this.injector.map(TellModel).asSingleton();
        this.injector.map(AddChatSignal).asSingleton();
        this.injector.map(ScrollListSignal).asSingleton();
        this.injector.map(ShowChatInputSignal).asSingleton();
        this.commandMap.map(AddTextLineSignal).toCommand(ParseAddTextLineCommand);
        this.commandMap.map(ExitGameSignal).toCommand(ClearTellModelCommand);
        this.commandMap.map(GameClosedSignal).toCommand(ClearTellModelCommand);
        this.messageMap.map(GameServerConnection.TEXT).toMessage(Text).toHandler(TextHandler);
        this.commandMap.map(ParseChatMessageSignal).toCommand(ParseChatMessageCommand);
        this.mediatorMap.map(ChatInput).toMediator(ChatInputMediator);
        this.mediatorMap.map(ChatList).toMediator(ChatListMediator);
        this.mediatorMap.map(Chat).toMediator(ChatMediator);
        this.mediatorMap.map(ChatInputNotAllowed).toMediator(ChatInputNotAllowedMediator);
    }


}
}
