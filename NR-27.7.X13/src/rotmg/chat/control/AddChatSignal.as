package rotmg.chat.control {
import rotmg.lib.signals.DeferredQueueSignal;
import rotmg.chat.model.ChatMessage;

public class AddChatSignal extends DeferredQueueSignal {

    public function AddChatSignal() {
        super(ChatMessage);
    }

}
}
