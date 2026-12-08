package rotmg.game.signals {
import rotmg.lib.signals.DeferredQueueSignal;
import rotmg.chat.model.ChatMessage;

public class AddTextLineSignal extends DeferredQueueSignal {

    public function AddTextLineSignal() {
        super(ChatMessage);
    }

}
}
