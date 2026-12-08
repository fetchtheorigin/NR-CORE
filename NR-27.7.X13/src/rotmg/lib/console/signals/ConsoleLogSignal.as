package rotmg.lib.console.signals {
import rotmg.lib.signals.DeferredQueueSignal;

public final class ConsoleLogSignal extends DeferredQueueSignal {

    public function ConsoleLogSignal() {
        super(String);
    }

}
}
