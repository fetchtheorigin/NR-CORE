package rotmg.ui.signals {
import rotmg.ui.model.Key;

import org.osflash.signals.Signal;

public class HideKeySignal extends Signal {

    public static var instance:HideKeySignal;

    public function HideKeySignal() {
        super(Key);
        instance = this;
    }

}
}
