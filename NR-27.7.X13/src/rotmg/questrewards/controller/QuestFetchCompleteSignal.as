package rotmg.questrewards.controller {
import rotmg.messaging.impl.incoming.QuestFetchResponse;

import org.osflash.signals.Signal;

public class QuestFetchCompleteSignal extends Signal {

    public function QuestFetchCompleteSignal() {
        super(QuestFetchResponse);
    }

}
}
