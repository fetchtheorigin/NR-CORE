package rotmg.death.control {
import rotmg.messaging.impl.incoming.Death;

import org.osflash.signals.Signal;

public class ZombifySignal extends Signal {

    public function ZombifySignal() {
        super(Death);
    }

}
}
