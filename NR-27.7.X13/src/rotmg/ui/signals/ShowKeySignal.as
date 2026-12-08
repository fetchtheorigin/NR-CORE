package rotmg.ui.signals {
import rotmg.ui.model.Key;

import org.osflash.signals.Signal;

public class ShowKeySignal extends Signal {

    public static var instance:ShowKeySignal;

    public function ShowKeySignal() {
        super(Key);
        instance = this;
    }

}
}
