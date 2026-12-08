package rotmg.questrewards.controller {
import rotmg.messaging.impl.incoming.QuestRedeemResponse;

import org.osflash.signals.Signal;

public class QuestRedeemCompleteSignal extends Signal {

    public function QuestRedeemCompleteSignal() {
        super(QuestRedeemResponse);
    }

}
}
