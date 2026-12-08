package rotmg.lib.console.signals {
import rotmg.lib.console.vo.ConsoleAction;

import org.osflash.signals.Signal;

public final class RegisterConsoleActionSignal extends Signal {

    public function RegisterConsoleActionSignal() {
        super(ConsoleAction, Signal);
    }

}
}
