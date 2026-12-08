package rotmg.pets.controller {
import rotmg.messaging.impl.EvolvePetInfo;

import org.osflash.signals.Signal;

public class EvolvePetSignal extends Signal {

    public function EvolvePetSignal() {
        super(EvolvePetInfo);
    }

}
}
